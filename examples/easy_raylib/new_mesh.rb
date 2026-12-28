#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

def check_counts(vertcount, tricount, mesh)
  print "Checking #{mesh} ... "
  if mesh.vertexCount != vertcount
    raise "vertexCount is wrong (value: #{mesh.vertexCount}, expected #{vertcount}"
  end
  if mesh.triangleCount != tricount
    raise "triangleCount is wrong (value: #{mesh.triangleCount}, expected #{tricount}"
  end
  puts "OK!"
end

check_counts 33, 11, Mesh.new( 44, 22, vertexCount: 33, triangleCount: 11 )
check_counts 33, 11, Mesh.new( [44, 22], vertexCount: 33, triangleCount: 11 )
check_counts 44, 22, Mesh.new( [44, 22] )
check_counts 11, 22, Mesh.new( [44, 22], { vertexCount: 11 })
check_counts 33, 11, Mesh.new( vertexCount: 33, triangleCount: 11 )

VertTriCount = Struct.new('VertTriCount', :vertexCount, :triangleCount )
obj = VertTriCount.new(77, 88)
check_counts 77, 88, Mesh.new(obj)
