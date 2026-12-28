#!/usr/bin/env ruby

EASY_RAYLIB_DIR = File.expand_path('../..', __FILE__)

$LOAD_PATH.unshift File.join(EASY_RAYLIB_DIR, 'lib')
require 'raylib'

include Raylib

require 'benchmark'

N = 25000

def test_klass(b, klass, size)
  one = klass.one
  two = one + one
  accum = klass.zero
  accum_scaled = klass.zero
  xaccum = klass.zero

  b.report(klass.to_s) do
    N.times do
      accum += one
      accum_scaled += one * 2.0
      x = one + two
      x = x - two - one
      x = x + two - one
      x = x + two + one
      x = x - two + one
      x = x - two - one
      x = x + two - one
      x = x + two + one
      x = x - two + one
      x = x - two - one
      x = x + two - one
      x = x + two + one
      x = x - two + one
      x = x - two - one
      x = x + two - one
      x = x + two + one
      x = x - two + one
      xaccum += x
    end
  end  
end

Benchmark.bmbm do |b|
  test_klass b, Vector2, 2
  test_klass b, Vector3, 3
  test_klass b, Vector4, 4
end
