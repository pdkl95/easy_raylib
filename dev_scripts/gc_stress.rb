#!/usr/bin/env ruby

require 'io/console'

$LOAD_PATH.unshift File.expand_path('../../lib', __FILE__)
require 'raylib'

include Raylib

WORKERS = 20
VECTORS_PER_WORKER = 256

raise "WORKERS must be even!" unless WORKERS.even?

def gc(full_mark = true)
  GC.start full_mark: full_mark, immediate_mark: true, immediate_sweep: true
end

def gc_compact
  GC.verify_compaction_references(double_heap: true, toward: :empty)
end

class Worker
  MIX_TASKS = [
    :add,
    :sub,
    :copy_to_carray,
    :copy_from_carray,
    :copy_from_carray_with_copy,
    :copy_elements
  ].map do |task|
    "mix_#{task}"
  end

  attr_accessor :state, :vectors, :carray

  def initialize
    @state = :init
    rebuild
  end

  def rebuild
    @vectors = build_rand_vectors
    @carray = @vectors.to_raylib_carray
  end

  def build_rand_vectors
    Array.new(VECTORS_PER_WORKER) do
      klass.new(rand_args)
    end
  end

  def rand_args
    Array.new(size) { rand * 16.0 }
  end

  def tick
    if rand < 0.15
      rebuild
    elsif rand < 0.25
      @carray.length.times do |i|
        @carray[i] = @carray[i].invert
      end
    end
  end

  def mix_add(other)
    @carray.length.times do |i|
      @carray[i] += other.carray[i]
    end
  end

  def mix_sub(other)
    @carray.length.times do |i|
      @carray[i] -= other.carray[i]
    end    
  end

  def mix_copy_to_carray(other)
    iter_rand_ranges do |i,j|
      @vectors[i] = other.carray[j]
    end
  end

  def mix_copy_from_carray(other)
    iter_rand_ranges do |i,j|
      @carray[i] = other.vectors[j]
    end
  end

  def mix_copy_from_carray_with_copy(other)
    iter_rand_ranges do |i,j|
      @carray[i].copy other.vectors[j]
    end
  end

  def mix_copy_elements(other)
    len = rand @carray.length
    min = rand(VECTORS_PER_WORKER - len)
    @carray.copy_elements(other.carray, min, len, min)
  end

  def tasks
    MIX_TASKS 
  end

  def mix(other)
    task = tasks.sample
    #puts "#{self.class} #{task}"
    send task, other
  end

  def iter_rand_ranges
    len = rand @carray.length
    min_a = rand(VECTORS_PER_WORKER - len)
    min_b = rand(VECTORS_PER_WORKER - len)
    len.times do |i|
      yield(min_a + i, min_b + i)
    end
  end

  class Vector2 < Worker
    def size
      2
    end

    def klass
      Raylib::Vector2
    end
  end

  class Vector3 < Worker
    VEC3_TASKS = [
      :cross_product,
      :project,
      :reject,
      :ortho_normalize
    ].map do |task|
      "mix_#{task}"
    end

    def tasks
      @tasks ||= super + VEC3_TASKS
    end

    def mix_cross_product(other)
      @carray.length.times do |i|
        @carray[i] = @carray[i].cross(other.carray[i])
      end  
    end

    def mix_project(other)
      @carray.length.times do |i|
        @carray[i] = @carray[i].project(other.carray[i])
      end  
    end

    def mix_reject(other)
      @carray.length.times do |i|
        @carray[i] = @carray[i].reject(other.carray[i])
      end  
    end

    def mix_ortho_normalize(other)
      @carray.length.times do |i|
        @carray[i].ortho_normalize!(other.carray[i])
      end  
    end

    def tick
      super
      if rand < 0.3
        @carray.length.times do |i|
          @carray[i] = @carray[i].perpendicular
        end
      end
    end

    def size
      3
    end

    def klass
      Raylib::Vector3
    end
  end

  class Vector4 < Worker
    def size
      4
    end

    def klass
      Raylib::Vector4
    end
  end
end

class UseMem
  M = 1024 * 1024
  Kstr = 'A' * 1024

  def self.large
    new(size: 4 * M, count: 32)
  end

  def self.small
    new(size: M, count: 16)
  end

  def initialize(size: N, count: 4)
    @size = size
    @count = count
    @mem = Array.new(count) { alloc_mem(@size) }
  end

  def alloc_mem(size)
    Kstr * 1024
  end
end

workers = [
  Array.new(WORKERS) { Worker::Vector2.new },
  Array.new(WORKERS) { Worker::Vector3.new },
  Array.new(WORKERS) { Worker::Vector4.new }
]

tick = 0

while true
  if (tick % 100) == 0
    puts "tick #{tick}   \r"
    UseMem.large
    GC.verify_internal_consistency
  end

  workers.each do |wgroup|
    wgroup.each(&:tick)
    wgroup.shuffle.each_slice(2) do |pair|
      pair.first.mix(pair.last)
    end
  end

  do_gc = rand
  if do_gc < 0.1
    gc
  elsif do_gc < 0.2
    gc_compact
  end

  tick += 1
end

