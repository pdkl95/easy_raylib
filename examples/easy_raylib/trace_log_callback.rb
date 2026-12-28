#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

require_relative 'term_color'

SetTraceLogLevel(LOG_ALL)
SetTraceLogCallback() do |logLevel,text|
  spec = if logLevel >= LOG_ERROR
           'fg:yellow,fg:high,bg:red,bg:high,bold'
         elsif logLevel >= LOG_WARNING
           'yellow-high-bg:yellow-bg:dim'
         else
           :cyan
         end
  if md = /\A(\w+):(.+)\z/.match(text)
    hdr, msg = md.captures
    puts "#{TermColor.wrap(spec, hdr)}: #{msg}"
  else
    puts TermColor.wrap(spec, text)
  end
end

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "easy_raylib ruby extension example - trace log callback")

bad_filename = "missing_file.png"

img = LoadImage(bad_filename)
TraceLog(LOG_ERROR, "Failed to load: %s", bad_filename)

