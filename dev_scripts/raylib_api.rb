#!/usr/bin/env ruby

require 'rexml'

unless Object.const_defined? :Raylib
  require_relative '../lib/raylib'
end

class RaylibAPI
  EASY_RAYLIB_DIR = File.expand_path('../..', __FILE__)
  EASY_RAYLIB_DOC_DIR = File.join(EASY_RAYLIB_DIR, "doc")
  EASY_RAYLIB_DOC_API_DIR = File.join(EASY_RAYLIB_DOC_DIR, "api")
  EASY_RAYLIB_EXT_SRC_DIR = File.join(EASY_RAYLIB_DIR, 'ext', 'easy_raylib')

  EXTRACT_COLOR_CHANNELS_RE = /Color.*\{\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+)\s*\}/

  EXTRACT_WRAPPED_FUNC_NAME_RE = /W\((\w+),\s*\d+\)/

  MODULE_MAP_FILE_PREFIX = {
    raylib: 'raylib_module_',
    raymath: 'raymath_struct_',
    rlgl: 'rlgl_functions_',
    raygui: 'raygui_'
  }

  MODULE_MAP_FILES = {
    raylib: [
      ['audio',    'raudio'   ],
      ['camera',   'rcamera'  ],
      ['core',     'rcore'    ],
      ['models',   'rmodels'  ],
      ['shapes',   'rshapes'  ],
      ['text',     'rtext'    ],
      ['textures', 'rtextures']
    ],
    raymath: [
      ['vector2',    'Vector2'   ],
      ['vector3',    'Vector3'   ],
      ['vector4',    'Vector4'   ],
      ['matrix',     'Matrix'    ],
      ['quaternion', 'Quaternion']
    ],
    rlgl: [
      ['opengl', 'functions_opengl'],
      ['rlgl',   'functions_rlgl'  ]
    ],
    raygui: [
      ['controls',  'controls' ],
      ['functions', 'functions']
    ]
  }

  TYPE_ALIASES = {
    ['raymath', 'Vector4']     => ['raymath', 'Quaternion'],
    ['rlgl', 'rlDrawCall']     => ['rlgl', 'RLDrawCall'],
    ['rlgl', 'rlRenderBatch']  => ['rlgl', 'RLRenderBatch'],
    ['rlgl', 'rlVertexBuffer'] => ['rlgl', 'RLVertexBuffer']
  }

  SPECIAL_FUNC_ID = {
    '+' => 'op_plus',
    '-' => 'op_minus',
    '*' => 'op_star',
    '/' => 'op_slash',
    '[]' => 'op_bracket',
    '[]=' => 'op_bracket_equals'
  }

  def self.functions
    @functions ||= Hash.new
  end

  def self.find_function(funcname, apiname = nil)
    if apiname.nil?
      RaylibAPI.functions.each_key do |apiname|
        if RaylibAPI.functions[apiname].has_key?(funcname)
          return RaylibAPI.functions[apiname][funcname]
        end
      end
      nil
    else
      if RaylibAPI.functions.has_key?(apiname)
        RaylibAPI.functions[apiname][funcname]
      else
        nil
      end
    end
  end

  def self.each_func_name
    RaylibAPI.functions.keys.sort.each do |k|
      RaylibAPI.functions[k].each_value do |func|
        yield func[:name], k
      end
    end
  end

  def self.structs
    @structs ||= Hash.new
  end

  def self.find_struct(structname, apiname = nil)
    if apiname.nil?
      RaylibAPI.structs.each_key do |apiname|
        if RaylibAPI.structs[apiname].has_key?(structname)
          return RaylibAPI.structs[apiname][structname]
        end
      end
      nil
    else
      if RaylibAPI.structs.has_key?(apiname)
        RaylibAPI.structs[apiname][structname]
      else
        nil
      end
    end
  end

  def self.each_struct
    RaylibAPI.structs.keys.sort.each do |k|
      RaylibAPI.structs[k].each_value do |struct|
        yield struct, k
      end
    end
  end

  def self.defines
    @defines ||= Hash.new
  end

  def self.find_define(defname, apiname = nil)
    if apiname.nil?
      RaylibAPI.defines.each_key do |apiname|
        if RaylibAPI.defines[apiname].has_key?(defname)
          return RaylibAPI.defines[apiname][defname]
        end
      end
      nil
    else
      if RaylibAPI.defines.has_key?(apiname)
        RaylibAPI.defines[apiname][defname]
      else
        nil
      end
    end
  end

  def self.enums
    @enums ||= Hash.new
  end

  def self.find_enum(enumname, apiname = nil)
    if apiname.nil?
      RaylibAPI.enums.each_key do |apiname|
        if RaylibAPI.enums[apiname].has_key?(enumname)
          return RaylibAPI.enums[apiname][enumname]
        end
      end
      nil
    else
      if RaylibAPI.enums.has_key?(apiname)
        RaylibAPI.enums[apiname][defname]
      else
        nil
      end
    end
  end

  def self.enum_values
    @enum_values ||= Hash.new
  end

  def self.find_enum_value(valuename, apiname = nil)
    if apiname.nil?
      RaylibAPI.enum_values.each_key do |apiname|
        if RaylibAPI.enum_values[apiname].has_key?(valuename)
          return RaylibAPI.enum_values[apiname][valuename]
        end
      end
      nil
    else
      if RaylibAPI.enum_values.has_key?(apiname)
        RaylibAPI.enum_values[apiname][valuename]
      else
        nil
      end
    end
  end

  def self.module_functions
    @module_functions ||= {}
  end

  def self.function_module
    @function_module ||= {}
  end

  def self.function_href
    @function_href ||= {}
  end

  def self.function_hash
    @function_hash ||= {}
  end

  def self.find_id_extra(name)
    name = name.to_s.downcase
    if SPECIAL_FUNC_ID.has_key?(name)
      " {##{SPECIAL_FUNC_ID[name]}}"
    elsif name.end_with?('=')
      fixed = name.gsub('=', '_equals')
      " {##{fixed}}"
    elsif name.end_with?('!')
      fixed = name.gsub('!', '_bang')
      " {##{fixed}}"
    elsif name.end_with?('?')
      fixed = name.gsub('?', '_qmark')
      " {##{fixed}}"
    else
      ''
    end    
  end

  def self.find_id_hash(name)
    name = name.to_s
    if SPECIAL_FUNC_ID.has_key?(name)
      SPECIAL_FUNC_ID[name]
    elsif name.end_with?('=')
      name.downcase.gsub('=', '_equals')
    elsif name.end_with?('!')
      name.downcase.gsub('!', '_bang')
    elsif name.end_with?('?')
      name.downcase.gsub('?', '_qmark')
    else
      name.downcase
    end
  end

  def self._load_raylib_module_map(path, module_href, modname_c)
    module_functions[modname_c] = []

    File.read(path).scan(EXTRACT_WRAPPED_FUNC_NAME_RE) do |funcs|
      func = funcs.first
      module_functions[modname_c] << func
      function_module[func] = modname_c
      hash = find_id_hash(func)
      function_hash[func] = hash
      function_href[func] = "#{module_href}##{hash}"
   end
  end

  def self.load_raylib_module_map!
    MODULE_MAP_FILES.each_pair do |apiname,mods|
      prefix = MODULE_MAP_FILE_PREFIX[apiname]
      mods.each do |moddesc|
        modname_c, modname_html = moddesc
        filename_c    = "#{prefix}#{modname_c}.c"
        filename_html = "#{modname_html}.html"
        path_c = File.join(EASY_RAYLIB_EXT_SRC_DIR, filename_c)
        href = "/functions/#{apiname}/#{filename_html}"
        _load_raylib_module_map(path_c, href, modname_c)
      end
    end
  end

  def self._load!
    load_raylib_module_map!
    #p function_href
    #exit

    Dir["#{EASY_RAYLIB_DOC_API_DIR}/*_api.xml"].each do |filename|
      filebase = File.basename(filename)
      apiname = filebase.sub('_api.xml', '')
      filetext = File.read(filename)
      puts "Reading #{filename} ..."
      xmltext = filetext.gsub(/=\"([^"]+)\"/) do |match|
        "=\"#{ REXML::Text.normalize(match[2..-2]) }\""
      end

      xml = REXML::Document.new(xmltext)
      xml.get_elements('//Function').each do |func|
        name = func['name']
        desc = func['desc']
        rettype = func['retType']
        params = func.get_elements('Param')
        ruby_param_text = params.map do |param|
          param['name']
        end.join(', ')
        c_param_text = params.map do |param|
          "#{param['type']} #{param['name']}"
        end.join(', ')
        c_proto = "#{rettype} #{name}(#{c_param_text})"

        RaylibAPI.functions[apiname] ||= {}
        RaylibAPI.functions[apiname][name] = {
          name: name,
          desc: desc,
          c_param_text: c_param_text,
          ruby_param_text: ruby_param_text,
          params: params,
          rettype: rettype,
          c_proto: c_proto,
          module: function_module[name],
          hash: function_hash[name],
          href: function_href[name],
          id_extra: find_id_extra(name)
        }
      end

      xml.get_elements('//Structs/Struct').each do |struct|
        name = struct['name']
        desc = struct['desc']
        fields = struct.get_elements('Field').map do |f|
          {
            name: f['name'],
            type: f['type'],
            desc: f['desc']
          }
        end

        RaylibAPI.structs[apiname] ||= {}
        RaylibAPI.structs[apiname][name] = {
          name: name,
          desc: desc,
          fields: fields
        }
      end

      xml.get_elements('//Defines/Define').each do |defn|
        name = defn['name']
        value = defn['value']
        d = {
          name: name,
          desc: defn['desc']
        }
        d[:type] = case defn['type']
                   when 'MACRO', 'GUARD'
                     next
                   when 'INT', 'LONG', 'FLOAT', 'DOUBLE', 'INT_MATH', 'FLOAT_MATH', 'STRING'
                     defn['type'].downcase.to_sym
                   when 'COLOR'
                     md = value.match(EXTRACT_COLOR_CHANNELS_RE)
                     if md
                       value = Raylib::Color.new(md.captures.map(&:to_i))
                     end
                     :color
                   when 'UNKNOWN'
                     :alias
                   when 'BUILD_CONFIG'
                     d[:enable]  = defn['enable']
                     d[:disable] = defn['disable']
                     d[:default] = case value
                                   when '0' then 'Disabled'
                                   when '1' then 'Enabled'
                                   else
                                     raise "Unknown BUILD_CONFIG value: #{value.inspect}"
                                   end
                     :build_config
                   else
                     raise "Unknown define type \"#{defn['type']}\" for \"#{name}\""
                   end
        d[:value] = value
        RaylibAPI.defines[apiname] ||= {}
        RaylibAPI.defines[apiname][name] = d
      end

      xml.get_elements('//Enums/Enum').each do |enum|
        name = enum['name']
        values = enum.get_elements('Value')
        e = {
          name: name,
          desc: enum['desc'],
          values: values
        }
        values.each do |val|
          valname = val['name']
          RaylibAPI.enum_values[apiname] ||= {}
          RaylibAPI.enum_values[apiname][valname] = {
            name: valname,
            desc: val['desc'],
            value: val['integer'],
            enum: e
          }          
        end
        RaylibAPI.enums[apiname] ||= {}
        RaylibAPI.enums[apiname][name] = e
      end
    end

    TYPE_ALIASES.each_pair do |existing_type,alias_type|
      RaylibAPI.structs[alias_type[0]][alias_type[1]] =
        RaylibAPI.structs[existing_type[0]][existing_type[1]]
    end

    @loaded = true
  end

  def self.load!
    return if @loaded

    puts "Loading raylib API dats..."

    begin
      _load!

      puts ">>> Successfully loaded API data"
    rescue => e
      puts "!!! ERROR - API data load failed !!!"

      raise e
    end
  end
end

RaylibAPI.load!

if __FILE__ == $0
  def show_set(set, name)
    total = set.values.map(&:size).sum
    puts "\n#{name} (total: #{total})"
    maxsize = set.keys.map(&:length).max
    set.each_key do |apiname|
      puts "  #{apiname.rjust(maxsize)}: #{set[apiname].size}"
    end
  end

  show_set RaylibAPI.functions,   "Functions"
  show_set RaylibAPI.structs,     "Structs"
  show_set RaylibAPI.defines,     "Defines"
  show_set RaylibAPI.enums,       "Enums"
  show_set RaylibAPI.enum_values, "EnumValues"
end
