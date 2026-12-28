#!/usr/bin/env ruby

require 'fileutils'
require 'tempfile'
require 'cgi'
require 'rexml'

EASY_RAYLIB_DIR = File.expand_path('../..', __FILE__)
REQUIRED_RAYLIB_VERSION = File.read(File.join(EASY_RAYLIB_DIR, "RAYLIB_VERSION")).chomp

$LOAD_PATH.unshift File.join(EASY_RAYLIB_DIR, 'lib')

require 'raylib'

EASY_RAYLIB_DOC_DIR = File.join(EASY_RAYLIB_DIR, "doc")
EASY_RAYLIB_DOC_API_DIR = File.join(EASY_RAYLIB_DOC_DIR, "api")

OUTPUT_MD = File.join(EASY_RAYLIB_DOC_DIR, "api_impl_status.md")

def ptr_or_sp(str)
  if str[-1] == '*'
    str
  else
    "#{str} "
  end  
end

def implemented_method(name)
  if Raylib.respond_to?(name)
    Raylib.method(name)
  else
    nil
  end
end

lines = [
  "# API Implementation Status",
  ''
]

Dir["#{EASY_RAYLIB_DOC_API_DIR}/*_api.xml"].each do |filename|
  filebase = File.basename(filename)
  filetext = File.read(filename)
  xmltext = filetext.gsub(/=\"([^"]+)\"/) do |match|
    "=\"#{ REXML::Text.normalize(match[2..-2]) }\""
  end

  lines << "## #{filebase.sub('_api.xml', '')}"
  lines << ''
  lines << "Name | | Status"
  lines << "--- | --- | ---"

  xml = REXML::Document.new(xmltext)
  xml.get_elements('//Function').each do |func|
    name = func['name']
    arity = func['paramCount']

    param_elements = func.get_elements('Param')

    cparams = param_elements.map do |param|
      "#{ptr_or_sp(param['type'])}#{param['name']}"
    end

    rparams = param_elements.map do |param|
      param['name']
    end

    cret = ptr_or_sp(func['retType'])

    out = {}
    out[:cproto] = "#{cret}#{name}(#{cparams.join(', ')})"
    out[:rproto] = "#{name}(#{rparams.join(', ')})"

    impl_meth = implemented_method(name)
    if impl_meth
      # IS impl
      out[:emoji] = ':white_check_mark:'
      out[:status] = "*C*: `#{out[:cproto]}`<br/>*R*: `Raylib.#{out[:rproto]}`"

    else
      # NOT impl
      out[:emoji] = ':x:'
      out[:status] = "_Not Implemented_"
    end

    lines << "#{name} | #{out[:emoji]} | #{out[:status]}"
  end

  lines << ''
end

lines << ''

output_text = lines.join("\n")
File.write(OUTPUT_MD, output_text)
