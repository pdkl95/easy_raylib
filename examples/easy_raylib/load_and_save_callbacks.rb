#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

TEXTURES_RESOURCES_DIR = File.expand_path('../../textures/resources', __FILE__)

DATA_SRC_PATH = File.join(TEXTURES_RESOURCES_DIR, "raylib_logo.png")
TEXT_SRC_PATH = __FILE__
DATA_DST_PATH = "test_data#{File.extname(DATA_SRC_PATH)}"
TEXT_DST_PATH = "test_text.txt"

File.delete(DATA_DST_PATH) if File.exist?(DATA_DST_PATH)
File.delete(TEXT_DST_PATH) if File.exist?(TEXT_DST_PATH)

USE_CUSTOM_CALLBACKS = true
#USE_CUSTOM_CALLBACKS = false

if USE_CUSTOM_CALLBACKS
  SetLoadFileDataCallback() do |fileName|
    puts ">>> in LoadFileData callback"
    File.read(fileName, binmode: true)
  end

  SetSaveFileDataCallback() do |fileName,data,dataSize|
    puts ">>> in SaveFileData callback"
    File.write(fileName, data, binmode: true)
  end

  SetLoadFileTextCallback() do |fileName|
    puts ">>> in LoadFileText callback"
    File.read(fileName, textmode: true)
  end

  SetSaveFileTextCallback() do |fileName,text|
    puts ">>> in SaveFileText callback"
    File.write(fileName, text, textmode: true)
  end
end

def compare_files(a, b)
  adata = File.read(a)
  bdata = File.read(b)
  if adata == bdata
    puts "Compare OK: #{File.basename(a)}, #{File.basename(b)}"
  else
    raise "Files are NOT the same: #{a.inspect}, #{b.inspect}"
  end
end

data = LoadFileData(DATA_SRC_PATH, nil)
#puts data.length
#exit
SaveFileData(DATA_DST_PATH, data, data.bytesize)

compare_files DATA_SRC_PATH, DATA_DST_PATH

text = LoadFileText(TEXT_SRC_PATH)
SaveFileText(TEXT_DST_PATH, text)

compare_files TEXT_SRC_PATH, TEXT_DST_PATH
