#!/usr/bin/env ruby

EASY_RAYLIB_DIR = File.expand_path('../..', __FILE__)
EASY_RAYLIB_DOC_DIR = File.join(EASY_RAYLIB_DIR, "doc")
EASY_RAYLIB_EXAMPLES_DIR = File.join(EASY_RAYLIB_DIR, "examples")

REQUIRED_RAYLIB_VERSION = File.read(File.join(EASY_RAYLIB_DIR, "RAYLIB_VERSION")).chomp

RAYLIB_DIR = if ENV.has_key?("RAYLIB_DIR")
               ENV["RAYLIB_DIR"]
             else
               File.join(ENV["HOME"], "raylib-#{REQUIRED_RAYLIB_VERSION}")
             end

unless Dir.exist?(RAYLIB_DIR)
  raise "Set the environment variable RAYLIB_DIR to the full path to raylib #{RAYLIB_VERSION}"
end

RAYLIB_SRC_DIR = File.join(RAYLIB_DIR, "src")
RAYLIB_H = File.join(RAYLIB_SRC_DIR, "raylib.h")
detected_version = verline = File.readlines(RAYLIB_H).select do |line|
  line.include? "RAYLIB_VERSION "
end.first.chomp.sub(/\A.*\"(.*)\".*/, '\1')

if REQUIRED_RAYLIB_VERSION != detected_version
  raise "Require raylib version #{REQUIRED_RAYLIB_VERSION}, but RAYLIB_DIR=\"#{RAYLIB_DIR}\" is version #{detected_version}"
end

UNIMPL_DOC = File.join(EASY_RAYLIB_DOC_DIR, 'unimplemented_demos.md')
unimpl = {}
unimpl_cur_group = nil
File.readlines(UNIMPL_DOC).each do |line|
  case line
  when /\A[#]{2}\s+(\S+)/
    unimpl_cur_group = $1
    unimpl[unimpl_cur_group] ||= []
  when /\A[#]{3}\s+(\S+)/
    unimpl[unimpl_cur_group] << $1
  end
end

RAYLIB_EXAMPLE_DIR = File.join(RAYLIB_DIR, "examples")
C_EXAMPLE_CATEGORIES = Dir["#{RAYLIB_EXAMPLE_DIR}/*/"].map{ |d| File.basename(d) }

C_EXAMPLE_CATEGORIES.each do |cat|
  Dir["#{RAYLIB_EXAMPLE_DIR}/#{cat}/#{cat}_*.c"].each do |cpath|
    cname = File.basename(cpath)
    next if unimpl[cat] && unimpl[cat].include?(cname)

    rbname = cname.sub('.c', '.rb')
    rbpath = File.join(EASY_RAYLIB_EXAMPLES_DIR, cat, rbname)

    unless File.exist?(rbpath)
      puts File.join(cat, rbname)
    end
  end
end
