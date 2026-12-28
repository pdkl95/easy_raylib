#!/usr/bin/env ruby

require 'rexml'

unless Object.const_defined? :Raylib
  require_relative '../lib/raylib'
end

EASY_RAYLIB_DIR = File.expand_path('../..', __FILE__)
EASY_RAYLIB_DOC_DIR = File.join(EASY_RAYLIB_DIR, "doc")
EASY_RAYLIB_DOC_API_DIR = File.join(EASY_RAYLIB_DOC_DIR, "api")
EASY_RAYLIB_EXT_SRC_DIR = File.join(EASY_RAYLIB_DIR, 'ext', 'easy_raylib')
RAYLIB_SRC_DIR = File.join(EASY_RAYLIB_EXT_SRC_DIR, 'raylib')

RAYMATH_H_PATH = File.join(RAYLIB_SRC_DIR, 'raymath.h')
RAYMATH_API_XML_PATH = File.join(EASY_RAYLIB_DOC_API_DIR, 'raymath_api.xml')
FIXED_RAYMATH_API_XML_PATH = "#{RAYMATH_API_XML_PATH}.fixed"

class ParseRaymath
  attr_reader :xml, :raymath_lines

  def initialize
    @raymath_lines = read_raymath_h_lines
    @xml = read_xml
  end

  def read_raymath_h_lines
    File.read(RAYMATH_H_PATH).lines
  end

  def read_xml
    filetext = File.read(RAYMATH_API_XML_PATH)
    xmltext = filetext.gsub(/=\"([^"]+)\"/) do |match|
      "=\"#{ REXML::Text.normalize(match[2..-2]) }\""
    end

    REXML::Document.new(xmltext)
  end

  def each_rmapi_line
    raymath_lines.each.with_index do |line,index|
      yield line, index if line.match? /\ARMAPI /
    end
  end

  def find_func_node(name)
    REXML::XPath.first(xml, "//Function[@name='#{name}']")
  end

  def is_comment_line?(index)
    return false if index < 0
    raymath_lines[index].start_with?('//')
  end

  EXTRACT_FUNC_NAME_RE = /\ARMAPI\s+\w+\s+(\w+)\(/

  def each_described_function
    each_rmapi_line do |line,index|
      md = line.match EXTRACT_FUNC_NAME_RE
      raise "error parsing RMAPI function name from line #{index}: \"#{line}\"" unless md
      func_name = md.captures[0]
      prev = index - 1
      comment_lines = []
      while is_comment_line?(prev)
        comment_lines.unshift(raymath_lines[prev].delete_prefix('//').lstrip)
        prev -= 1
      end

      yield func_name, comment_lines.join('')
    end
  end

  def fix_function_nodes!
    each_described_function do |name, description|
      node = find_func_node(name)
      node.attributes['desc'] = description
    end
  end

  def save!
    File.open(FIXED_RAYMATH_API_XML_PATH, "w") do |f|
      xml.write(f, -1, true, true, nil)
    end
    puts "Fixed raymath API XML saved to #{FIXED_RAYMATH_API_XML_PATH}"
  end
end


parser = ParseRaymath.new
parser.fix_function_nodes!
parser.save!  
