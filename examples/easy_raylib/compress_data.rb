#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

def compress_obj(obj)
  uncompressed_size = obj.bytesize
  compdata = CompressData(obj, uncompressed_size, nil)
  compressed_size = compdata.bytesize

  puts "orig size: #{uncompressed_size}"
  puts "comp size: #{compressed_size}"

  ratio = uncompressed_size.to_f / compressed_size.to_f
  puts "compRatio: #{ratio}"

  obj_copy = DecompressData(compdata, compressed_size, nil)

  if obj == obj_copy
    puts "DecompressData(CompressData(obj)) == obj_copy"
  else
    p obj
    p obj_copy
    raise "decompressed copy does not match the original"
  end
end


{
  extremely_compressibe: 'A' * 4096,
  highly_compressible: 'ABCDEFGH' * 512,
  uncompressable_random_colors: CArray::Color.create_from_array(Array.new(1024) {|x| Color.randomRGBA } ).binary_string
}.each_pair do |label,obj|
  puts "\n[\"#{label}\"]"
  compress_obj(obj)
end
