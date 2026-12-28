#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

def demo_base64(obj)
  # a MutableInteger that will receove the output size
  b64_size = 0.to_mut

  # actually base64 the raylib struct
  # without the ruby wrapper
  b64 = EncodeDataBase64(obj, obj.bytesize, b64_size)

  puts "object: #{obj.inspect}"
  puts "base64: #{b64}"

  # the output size includes the null terminator
  b64_size -= 1

  if b64_size != b64.bytesize
    raise "output b64_size #{b64_size} != b64.bytesize #{b64.bytesize}"
  else
    puts "output b64_size == b64.bytesize == #{b64.bytesize}"
  end

  if obj.is_a? Raylib::CArray
    #restored_size = 0.to_mut
    binstr = DecodeDataBase64(b64, nil) #restored_size)
    obj_copy = obj.class.create_from_binary_string(binstr)
    puts "copy: #{obj_copy.inspect}"
    if obj == obj_copy
      puts "obj == obj_copy"
    else
      raise "original object and copy are *NOT* equal"
    end
  end
end

# demo structs wrapped into a ruby object
structs = [
  Rectangle.new( 0, 0, 0, 0 ),
  Rectangle.new( 1, 2, 3, 4 ),
  BLACK,
  RAYWHITE,
  BoundingBox.new(min: Vector3.new(-11.1, -22.2, -33.3),
                  max: Vector3.new( 11.1,  22.2,  33.3)),
  Matrix.identity,
  Matrix.rotateY(Math::PI / 2.0),
  Transform.new
]

structs.each.with_index do |obj,i|
  puts "\n[struct #{i}]"
  demo_base64(obj)
end

carrays = [
  CArray::Vector2.create_with_length(8) do |vec,i|
    vec.x = i
    vec.y = 7 - i
    vec
  end,

  CArray::Rectangle.create_with_length(8) do |rec,i|
    rec.x = i
    rec.y = 7 - i
    rec.width  = GetRandomValue(5, 15)
    rec.height = GetRandomValue(5, 15)
    rec
  end,

  CArray::Color.create_with_length(16) do |c,i|
    c.r = GetRandomValue(0, 255)
    c.g = GetRandomValue(0, 255)
    c.b = GetRandomValue(0, 255)
    c.a = (i + 1) * 16
    c
  end,

  CArray::Matrix.create_from_array([ Matrix.identity,
                                     Matrix.rotateY(Math::PI / 2.0),
                                     Matrix.scale(1.0, 2.0, 3.0)
                                   ]),

  CArray::Quaternion.create_from_array([ Quaternion.identity,
                                         Quaternion.from_matrix(
                                           Matrix.rotateY(Math::PI / 2.0) ),
                                         Quaternion.from_euler(rand, rand, rand)
                                       ])
]

carrays.each.with_index do |arr,i|
  puts "\n[CArray #{i}]"
  demo_base64(arr)
end

puts "\n[END: no errors]"
