#!/usr/bin/env ruby

EASY_RAYLIB_DIR = File.expand_path('../..', __FILE__)

$LOAD_PATH.unshift File.join(EASY_RAYLIB_DIR, 'lib')
require 'raylib'

require 'benchmark'

N = 100000
Benchmark.bmbm do |b|
  b.report("Rectangle.new") do
    N.times do
      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)

      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
    end
  end
  b.report("Rectangle.create_fast") do
    N.times do
      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)

      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)
      Raylib::Rectangle.create_fast(1.0, 2.0, 3.0, 4.0)
    end
  end
  b.report("Rectangle.new (kw)") do
    N.times do
      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)
      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)
      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)
      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)
      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)

      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)
      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)
      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)
      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)
      Raylib::Rectangle.new(x: 1.0, y: 2.0, width: 3.0, height: 4.0)
    end
  end

  b.report("Rectangle.new (getters)") do
    src = Raylib::Rectangle.new(1.0, 2.0, 3.0, 4.0)
    N.times do
      Raylib::Rectangle.new(src)
      Raylib::Rectangle.new(src)
      Raylib::Rectangle.new(src)
      Raylib::Rectangle.new(src)
      Raylib::Rectangle.new(src)

      Raylib::Rectangle.new(src)
      Raylib::Rectangle.new(src)
      Raylib::Rectangle.new(src)
      Raylib::Rectangle.new(src)
      Raylib::Rectangle.new(src)
    end
  end
end
