#!/usr/bin/env ruby

###  FIXME: Thie needs a complete re-design..
###         This scrip has exploded far beyond the initial
###         intent of simply templating some basic markdown
###         for the struct classes. Now the script attempts
###         to probe the C source, the API data generated 
###         by rlparser, and apply a bunch of regex/etc,
###         and automagically generate a lot of the docs.

require 'fileutils'
require 'psych'
require 'base64'

require_relative '../lib/easy_raylib/style_loader'

def find_prog(name)
  ENV['PATH'].split(':').each do |dir|
    path = File.join(dir, name)
    return path if File.exist?(path) && File.executable?(path)
  end
  nil
end

# Set these in your ENV if needed
IMAGEMAGICK_CONVERT = ENV['IMAGEMAGICK_CONVERT'] || find_prog("convert")
IMAGEMAGICK_MONTAGE = ENV['IMAGEMAGICK_MONTAGE'] || find_prog("montage")
PNGCRUSH            = ENV['PNGCRUSH']            || find_prog("pngcrush")

HAVE_IMAGEMAGICK_TOOLS = IMAGEMAGICK_CONVERT && IMAGEMAGICK_MONTAGE && File.executable?(IMAGEMAGICK_CONVERT) && File.executable?(IMAGEMAGICK_MONTAGE)
unless HAVE_IMAGEMAGICK_TOOLS
  puts "!!! Missing ImageMagick \"convert\"" unless IMAGEMAGICK_CONVERT
  puts "!!! Missing ImageMagick \"montage\"" unless IMAGEMAGICK_MONTAGE
  puts "!!! Icon generation disabled!"
end
unless PNGCRUSH && File.executable?(PNGCRUSH)
  puts "!!! Missing \"pngcrush\""
  puts "!!! Icon png optimization disabled!"
end

EASY_RAYLIB_DIR = File.expand_path('../..', __FILE__)

$LOAD_PATH.unshift File.join(EASY_RAYLIB_DIR, 'lib')
require 'raylib'

EXT_C_SRC_DIR = File.join(EASY_RAYLIB_DIR, "ext", "easy_raylib")

EASY_RAYLIB_DOC_DIR = File.join(EASY_RAYLIB_DIR, "doc")
EASY_RAYLIB_DOC_HTML_DIR = File.join(EASY_RAYLIB_DOC_DIR, "html")

INDEX_DOC = File.join(EASY_RAYLIB_DOC_DIR, "index.md")
CLASS_DOC_DIR = File.join(EASY_RAYLIB_DOC_DIR, "class")
FUNCTION_DOC_DIR = File.join(EASY_RAYLIB_DOC_DIR, "functions")
CONST_DOC_DIR = File.join(EASY_RAYLIB_DOC_DIR, "constants")
CONST_ICON_DIR = File.join(CONST_DOC_DIR, "icons")
DESCRIPTIONS_FILE = File.join(EASY_RAYLIB_DOC_DIR, "descriptions.yaml")

require_relative 'extract_c_function'

DESCRIPTION = Psych.load_file(DESCRIPTIONS_FILE, symbolize_names: true)
DESCRIPTION_CLASS = DESCRIPTION[:class]
DESCRIPTION_CONST = DESCRIPTION[:constant]

class_docs = {}
function_docs = {}
constant_docs = []

File.readlines(INDEX_DOC).each do |line|
  case line
  when /[(]class\/(\w+)\/(\w+)\.md[)]/
    class_docs[$1] ||= []
    class_docs[$1] << $2
  when /[(]functions\/(\w+)\/(\w+)\.md[)]/
    function_docs[$1] ||= []
    function_docs[$1] << $2
  when /[(]constants\/(\w+)\.md[)]/, /[(]constants\/(\w+-\w+)\.md[)]/
    constant_docs << $1
  end
end

KLASS_NEW_SUPPORTS_KWARGS = [
  Raylib::Mesh,
  Raylib::PhysicsBodyData,
  Raylib::RLVertexBuffer
]

KLASS_NEW_KWARGS_EXEMPT = [
  EasyRaylib::StyleLoader,
  Raylib::Matrix,
  Raylib::MutableInteger,
  Raylib::MutableFloat,
  Raylib::MutableBool
]

KLASS_NEW_EXTRA_KWARGS = {
  Raylib::Rectangle => {
    position: 'Vector2',
    size: 'Vector2'
  }
}

$missing_kwargs = []

module CFuncNotes
  def self.mutable_param_desc(c_func)
    params = c_func[:mutable_params]
    return nil if params.length < 1

    params.map do |mp|
      name, type = mp
      "- `#{name}` should be a [Mutable#{type}](/the_pass_by_reference_problem.md#mutable#{type.downcase})"
    end.join("\n")
  end

  def self.gathered_param_desc(c_func)
    param = c_func[:gathered_param]
    return nil unless param
    [ "- `#{param}` should be a [CArray](/c_array.md)",
      "- `#{param}` will create a [CArray](/c_array.md) when given an Array"
    ].join("\n")
  end

  def self.int_or_false_desc(c_func)
    return nil unless c_func[:int_or_false]
    "- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)"
  end

  def self.bang_func_desc(c_func)
    return nil unless c_func[:bang_func]
    "- Modifies self"
  end

  def self.extracted_c_func_notes(m)
    return '' unless m
    c_func = case m
             when Method, UnboundMethod
               if m.respond_to?(:extracted_c_func)
                 m.extracted_c_func
               else
                 return ''
               end
             when (Hash)
               if m.has_key?(:body)
                 m
               else
                 raise "Hash is not c_func data: #{m.inspect}"
               end
             else
               raise "cannot find c_func data in #{m.inspect}"
             end

    [ mutable_param_desc(c_func),
      gathered_param_desc(c_func),
      int_or_false_desc(c_func),
      bang_func_desc(c_func)
    ].compact.join("\n")
  end
end

def find_klass_obj(name)
  if Raylib.const_defined?(name)
    Raylib.const_get(name)
  elsif EasyRaylib.const_defined?(name)
    EasyRaylib.const_get(name)
  else
    raise "Class not found in Raylib:: or EasyRaylib::"
  end
end

def mktemplate(cat, klass_name, filename, path)
  klass = find_klass_obj(klass_name)

  class_methods = klass.methods - klass.superclass.methods
  methods = klass.instance_methods - klass.superclass.instance_methods
  aliases = {}

  class_methods.sort!
  methods.sort!

  class_methods.map! do |name|
    klass.method(name)
  end

  methods.map! do |name|
    klass.instance_method(name)
  end

  methods.delete_if do |m|
    is_alias = (m.original_name != m.name) && methods.any? do |other|
      other.name == m.original_name
    end
    if is_alias
      if aliases[m.original_name]
        raise "Duplicate aliases for #{m.original_name} (#{aliases[m.original_name].name}, #{m.name})"
      end
      aliases[m.original_name] = m
    end
    is_alias
  end

  methods.delete_if do |m|
    m.owner != klass
  end

  klass_sym = klass.to_s.to_sym
  descclass = if DESCRIPTION_CLASS.has_key?(klass_sym)
                DESCRIPTION_CLASS[klass_sym]
              else
                nil
              end

  def short_class_name(klass)
     klass.to_s.sub(/.*::/, '')
  end

  def alloc_is_undef(klass)
    pattern = "rb_undef_alloc_func(mRaylib_c#{short_class_name(klass)})"
    cmd = "grep --quiet '#{pattern}' #{EXT_C_SRC_DIR}/*.c"
    system cmd
  end

  def struct_api_name(klass)
    shortname = short_class_name(klass)
    case shortname
    when 'RenderTexture2D' then 'RenderTexture'
    when 'Texture2D'       then 'Texture'
    else shortname
    end
  end

  def is_struct_field?(m, klass)
    fieldname = m.name.to_s.delete_suffix('=')
    shortklass = struct_api_name(klass)
    s = RaylibAPI.find_struct(shortklass)
    return false unless s
    s[:fields].each do |field|
      if field[:name] == fieldname
        return true
      end
    end
    false
  end

  def struct_field_desc(m, klass)
    fieldname = m.name.to_s.delete_suffix('=')
    shortklass = struct_api_name(klass)
    s = RaylibAPI.find_struct(shortklass)
    return nil unless s
    s[:fields].each do |field|
      if field[:name] == fieldname
        return field[:desc]
      end
    end
    raise "Struct #{s[:name]} does not have field \"#{m.name}\""
  end

  unless alloc_is_undef(klass)
    class_methods << klass.method(:new)
  end

  if descclass && descclass.has_key?(:hide_class)
    class_methods.delete_if do |m|
      descclass[:hide_class].include?(m.name)
    end
  end

  if descclass && descclass.has_key?(:hide_instance)
    methods.delete_if do |m|
      descclass[:hide_instance].include?(m.name)
    end
  end

  methods.each do |m|
    desc = nil
    basename = m.name
    orig_basename = m.name
    case basename.to_s
    when 'copy'     then desc = :copy
    when 'set'      then desc = :set
    when 'bytesize' then desc = :bytesize
    else
      if cat == 'raymath'
        case basename.to_s
        when '+' then desc = :raymath_op_plus
        when '-' then desc = :raymath_op_minus
        when '*' then desc = :raymath_op_star
        when '/' then desc = :raymath_op_slash
        when '[]' then desc = :raymath_op_bracket
        when '[]=' then desc = :raymath_op_bracket_equals
        end
      end
      if basename.end_with?('=')
        basename = basename.slice(0, basename.size - 1)
      end
      #if klass.respond_to?(:initialize_params) && klass.initialize_params.include?(basename.to_sym)
      if is_struct_field?(m, klass)
        desc = if orig_basename.end_with?('=')
                 :writer
               else
                 :reader
               end
      end
    end
    m.define_singleton_method(:standard_desc) do
      desc
    end
  end

  class_methods.each do |m|
    desc = nil
    basename = m.name
    case basename.to_s
    when 'new'               then desc = :new
    when 'initialize_params' then desc = :initialize_params
    end
    m.define_singleton_method(:standard_desc) do
      desc
    end
  end

  def class_c_file(klass)
    pattern = "\\(CLASS_TMPL_BASIC_DEFS\\|CLASS_TMPL_def_class\\)(#{short_class_name(klass)})"
    filename = `grep --files-with-matches '#{pattern}' #{EXT_C_SRC_DIR}/*.c`.chomp
    case filename
    when nil, '', /\A\s*\z/
      nil
    else
      if File.exist?(filename)
        filename
      else
        raise "bad filename: \"#{filename}\""
      end
    end
  end

  def c_func_name(klass, m, is_class_method)
    func_name = m.name.to_s

    return nil if [ 'new', 'copy', 'set', 'create', 'initialize_params' ].include?(func_name)

    func_name.sub! '!', '_bang'
    func_name.sub! '?', '_qmark'

    class_extra = is_class_method ? '_class' : ''
    "#{short_class_name(klass)}#{class_extra}_#{func_name}"
  end

  methods.each do |m|
    m.define_singleton_method(:alt_for) do
      nil
    end
  end

  class_methods.each do |m|
    m.define_singleton_method(:alt_for) do
      nil
    end
  end

  c_filename = class_c_file(klass)
  if c_filename
    c_funcs = ExtractCFunction.file(c_filename)
    methods.each do |m|
      func_name = c_func_name(klass, m, false)
      c_func = c_funcs.find(func_name)
      if c_func
        m.define_singleton_method(:extracted_c_func) do
          c_func
        end
        if c_func[:api_calls].length == 1
          api_call = c_func[:api_calls].first
          if api_call != m.name
            m.define_singleton_method(:alt_for) do
              api_call
            end
          end
        end
      end
    end

    class_methods.each do |m|
      func_name = c_func_name(klass, m, true)
      next if func_name.nil?
      c_func = c_funcs.find(func_name)
      if c_func
        m.define_singleton_method(:extracted_c_func) do
          c_func
        end
        if c_func[:api_calls].length == 1
          api_call = c_func[:api_calls].first
          if api_call != m.name
            m.define_singleton_method(:alt_for) do
              api_call
            end
          end
        # else
        #   puts
        #   puts "m.name=#{m.name.inspect} func_name=#{func_name.inspect}"
        #   p c_func
        end
      # else
      #   puts "Cannot find C func \"#{func_name}\" (for #{m.name})"
      end
    end
  end

  # puts "\n*** CLASS METHODS ***\n"
  # class_methods.each do |m|
  #   puts m
  # end
  # puts "\n*** INSTANCE METHODS ***\n"
  # methods.each do |m|
  #   puts m
  # end

  have_class_methods = class_methods.length > 0
  have_instance_methods = methods.length > 0

  def rel_link_class_method(m, klass_name)
    link = klass_name.to_s.downcase + m.name.to_s.downcase
    "##{link}"
  end

  def rel_link_method(m)
    link = RaylibAPI.find_id_hash(m.name)
    "##{link}"
  end

  def find_c_params(klass, m, is_class_method)
    func_name = m.name.to_s

    return [] if [ 'new', 'copy', 'set' ].include?(func_name)

    func_name.sub! '!', '_bang'
    func_name.sub! '?', '_qmark'

    func_name = case func_name
                when '[]'  then 'bracket_\(operator_\)\?get'
                when '[]=' then 'bracket_\(operator_\)\?set'
                else
                  func_name
                end

    class_extra = is_class_method ? '_class' : ''
    full_func_name = "erl_#{short_class_name(klass)}#{class_extra}_#{func_name}"
    search_str = "VALUE #{full_func_name}"

    #puts "grep -i --no-filename '#{search_str}' #{EXT_C_SRC_DIR}/*.c"
    grepstr = `grep -i --no-filename '#{search_str}' #{EXT_C_SRC_DIR}/*.c`.chomp

    param_beg = grepstr.index('(')
    param_end = grepstr.index(')')
    if param_beg.nil? || param_end.nil?
      raise "Error finding c params for '#{m.name}' in #{klass} (search_str = #{search_str.inspect}, grepstr = #{grepstr.inspect})\nMissing parens"
    end
    argstr = grepstr[(param_beg + 1)..(param_end - 1)]
    if argstr.start_with?('int argc')
      return m.parameters
    end
    args = argstr.split(/[,]\s*/).map do |pstr|
      pstr.sub /VALUE\s*/, ''
    end.to_a
    unless ['self', 'klass'].include?(args.shift)
      raise "Error finding c params for '#{m.name}' in #{klass} (search_str = #{search_str.inspect}, grepstr = #{grepstr.inspect})\nFirst param is not 'self'"
    end
    args.map do |arg|
      [:req, arg]
    end
  end

  def param_list(klass, m, is_class_method)
    return '' if m.arity == 0

    params = m.parameters
    if params[0].length == 1
      params = find_c_params(klass, m, is_class_method)
    end

    argstr = params.map do |p|
      type, name = *p
      name = "_" if name.nil?
      case type
      when :req
        name.to_s
      when :opt
        "#{name} = ..."
      when :rest
        "*#{name}"
      when :block
        "&#{name}"
      else
        raise "unknown param type #{type.inspect} for #{p.inspect} in #{m.owner}"
      end
    end.join(', ')

    "(#{argstr})"
  end

  def c_type_to_ruby_type(ctype)
    case ctype
    when 'char **'
      return 'Array[String]'
    when 'char[32]'
      return 'String'
    when 'void *'
      return 'DataPointer_or_CArray'
    end

    array_suffix = if md = ctype.match(/\A(.*?)(\[.*?\])\Z/)
                     ctype = md.captures[0]
                     md.captures[1]
                   else
                     nil
                   end
    pointer_suffix = if md = ctype.match(/\A(.*?)(\s*\*)\Z/)
                       ctype = md.captures[0]
                       md.captures[1]
                     else
                       nil
                     end

    rtype = case ctype
            when 'bool'
              'bool'
            when 'float'
              'Float'
            when 'int'
              'Integer'
            when 'unsigned char'
              'Integer0to255'
            when 'unsigned int', 'unsigned short'
              'UnsignedInteger'
            when 'AudioStream', 'AutomationEvent', 'BoneInfo', 'Color', 'GlyphInfo', 'Image', /Material(|Map)/, 'Matrix', 'Matrix2x2', 'Mesh', /Model(AnimPose|Skeleton)/, /Physics(Body|Shape|ShapeType|VertexData)/, 'Quaternion', 'Rectangle', /(rl|RL)(DrawCall|RenderBatch|VertexBuffer)/, 'Shader', /Texture(|2D)/, /Vector\d/
              ctype
            else
              raise "unknown C type #{ctype.inspect}"
            end

    if array_suffix
      rtype = "#{rtype}#{array_suffix}"
    end

    if pointer_suffix
      rtype = "#{rtype}[]"
    end

    rtype
  end

  def new_param_lists(klass)
    plists = ['']

    shortklass = short_class_name(klass)
    c_class_name = shortklass.sub(/\ARL/, 'rl')

    params = nil
    init_func_name = "erl_#{c_class_name}_initialize"
    srcfilename = `grep --files-with-matches #{init_func_name} #{EXT_C_SRC_DIR}/*.c`.chomp
    srctext = if srcfilename && (srcfilename.length > 0)
                File.read(srcfilename)
              else
                nil
              end

    if klass.respond_to?(:initialize_params)
      params = klass.initialize_params
    elsif srctext
      md = srctext.match(/class_writer_func erl_#{c_class_name}_writer_func\[\d*\]\s*=\s*\{(.*?)\}/m)
      if md
        params = md.captures[0].split(',').map(&:strip).map do |name|
          name.delete_prefix("erl_#{c_class_name}_set_")
        end
      else
        raise "cannot find erl_#{c_class_name}_writer_func in file #{srcfilename}"
      end
    end

    if params
      joined_params = params.join(', ')
      plists << joined_params
      plists << "[#{joined_params}]"
    end

    has_kwargs = false
    has_kwargs = true if srctext && srctext.match(/rb_scan_args\(argc, argv, "0\d:"/)
    has_kwargs = true if KLASS_NEW_SUPPORTS_KWARGS.include?(klass)

    if has_kwargs
      struct = RaylibAPI.find_struct(shortklass)
      plist = params.map do |p|
        type = if struct
                 field = struct[:fields].find do |f|
                   f[:name].to_s == p.to_s
                 end
                 if field
                   c_type_to_ruby_type(field[:type])
                 else
                   '...'
                 end
               else
                 "..."
               end
        "#{p}: #{type}"
      end
      if KLASS_NEW_EXTRA_KWARGS.has_key?(klass)
        KLASS_NEW_EXTRA_KWARGS[klass].each_pair do |p,type|
          plist << "#{p}: #{type}"
        end
      end
      plists << plist.join(', ')
    else
      #puts "\nsrcfilename=#{srcfilename.inspect}\nc_class_name=#{c_class_name.inspect}\ninit_func_name=#{init_func_name.inspect}"
      $missing_kwargs << klass unless KLASS_NEW_KWARGS_EXEMPT.include?(klass)
    end

    plists.map do |plist|
      "(#{plist})"
    end
  end

  def method_header(prefix, klass, m, is_class_method)
    case m.name.to_s
    when 'new'
      plists = new_param_lists(klass)
      plists.map do |plist|
        "#{prefix}.#{m.name}#{plist}"
      end.join("\n")
    when 'copy'
      "#{prefix}.copy( other_object_with_#{short_class_name(klass)}_getters )"
    when '+', '-', '*', '/'
      "result = #{prefix} #{m.name} other"
    when '+@', '-@'
      "-#{prefix}"
    when '[]'
      "#{prefix}[index]"
    when '[]='
      "#{prefix}[index] = new_value"
    when /=\z/
      writer_name = m.name[0..-2]
      "#{prefix}.#{writer_name} = new_value"
    else
      "#{prefix}.#{m.name}#{param_list(klass, m, is_class_method)}"
    end
  end

  def class_method_header(klass, m)
    method_header short_class_name(klass), klass, m, true
  end

  def instance_method_header(klass, m)
    method_header short_class_name(klass).downcase, klass, m, false
  end

  def alt_for_func_desc(func, alt_api)
    desc_text_lines = [
      if func[:href]
        "Alternative to [`#{func[:name]}(#{func[:ruby_param_text]})`](#{func[:href]})"
      else
        "Alternative to `#{func[:name]}(#{func[:ruby_param_text]})`"
      end
    ]
    case func[:desc]
    when nil, ''
      # do nothing
    else
      desc_text_lines << ''
      desc_text_lines << func[:desc]
    end
    desc_text_lines.join("\n")
  end

  def duck_readers(klass)
      params = klass.initialize_params.map do |param|
        "`##{param}`"
      end
      params.join(', ')    
  end

  def func_desc(m, klass, func_type)
    desc_text = nil
    klass_sym = klass.to_s.to_sym
    if DESCRIPTION_CLASS.has_key?(klass_sym)
      if DESCRIPTION_CLASS[klass_sym].has_key?(func_type)
        name_sym = m.name.to_sym
        if DESCRIPTION_CLASS[klass_sym][func_type].has_key?(name_sym)
          return DESCRIPTION_CLASS[klass_sym][func_type][name_sym]
        end
      end
    end

    unless m.respond_to? :standard_desc
      raise "missing #standard_desc - #{m.inspect}"
    end
    if m.standard_desc
      desc_text = case m.standard_desc
                  when :reader
                    [ "Get field `#{m.name.to_s.delete_suffix('=')}` of `struct #{short_class_name(klass)}`",
                      struct_field_desc(m, klass)
                    ].compact.join("\n\n")
                  when :writer
                    [ "Set field `#{m.name.to_s.delete_suffix('=')}` of `struct #{short_class_name(klass)}` to `new_value`",
                      struct_field_desc(m, klass)
                    ].compact.join("\n\n")
                  when :copy
                    params = klass.initialize_params.map do |param|
                      "`##{param}`"
                    end
                    "Calls #{params.join(', ')} on the given object and writes the returned values to the corresponding attribute on self."
                  when :set
                    "Writes the given args to self, similar to `.new`"
                  when :bytesize
                    "Returns the size (in bytes) of the struct contained in this object."
                  when :new
                    "Create a new `#{short_class_name(klass)}`"
                  when :initialize_params
                    "Returns `#{klass.initialize_params.inspect}`"
                  when :raymath_op_plus
                    "Calls [`#add`](#add) when called with an object that `respond_to?` the methods #{duck_readers(klass)}.\n\nCalls [`#add_value`](#add_value) when called with a `Float`."
                  when :raymath_op_minus
                    "Calls [`#subtract`](#subtract) when called with an object that `respond_to?` the methods #{duck_readers(klass)}.\n\nCalls [`#subtract_value`](#subtract_value) when called with a `Float`."
                  when :raymath_op_star
                    "Calls [`#multiply`](#multiply) when called with an object that `respond_to?` the methods #{duck_readers(klass)}.\n\nCalls [`#scale`](#scale) when called with a `Float`."
                  when :raymath_op_slash
                    "Calls [`#divide`](#divide) when called with an object that `respond_to?` the methods #{duck_readers(klass)}.\n\nCalls [`#scale`](#scale) with the value `1.0 / other` when called with a `Float`."
                  when :raymath_op_bracket
                    "Get the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_)."
                  when :raymath_op_bracket_equals
                    "Set the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_) to `new_value`."
                  end

    else
      alt_name, alt_api = m.alt_for
      func = RaylibAPI.find_function(alt_name)
      if func
        if alt_name
          desc_text = alt_for_func_desc(func, alt_api)
        else
          case func[:name].to_s
          when 'new'
            desc_text = "Create a new instance."
            if KLASS_NEW_KWARGS_EXEMPT.include?(klass)
              desc_text = [
                desc_text,
                '',
                "> [!NOTE]",
                "> Keyword args are _not_ supported."
              ].join("\n")
            end
          end
        end
      end
    end

    if desc_text
      desc_text
    else
      '_FIXME: add description_'
    end
  end

  def class_methods_markdown(klass, class_methods)
    class_methods.map do |m|
      desc_text = func_desc(m, klass, :class)
      <<END_OF_MARKDOWM
### `#{short_class_name klass}.#{m.name}`

```ruby
#{class_method_header(klass, m)}
```

#{CFuncNotes.extracted_c_func_notes(m)}

#{desc_text}

END_OF_MARKDOWM
    end.join("\n")
  end

  def instance_methods_markdown(klass, methods, aliases)
    methods.map do |m|
      desc_text = func_desc(m, klass, :instance)
      id_extra = RaylibAPI.find_id_extra(m.name)
      text = <<END_OF_MARKDOWM
### `##{m.name}`#{id_extra}

```ruby
#{instance_method_header(klass, m)}
```

#{CFuncNotes.extracted_c_func_notes(m)}

#{desc_text}

END_OF_MARKDOWM
      if aliases.has_key?(m.name)
        a = aliases[m.name]
        a_id_extra = RaylibAPI.find_id_extra(a.name)
        m_hash = RaylibAPI.find_id_hash(m.name)
        text += <<END_OF_MARKDOWM
### `##{a.name}`#{a_id_extra}

```ruby
#{instance_method_header(klass, a)}
```

#{CFuncNotes.extracted_c_func_notes(m)}

Alias for [`#{m.name}`](##{m_hash})
END_OF_MARKDOWM
      end
      text
    end.join("\n")
  end

  def class_methods_list(class_methods, klass_name)
    class_methods.map do |m|
      "[`#{m.name}`](#{rel_link_class_method(m, klass_name)})"
    end.join(", ")    
  end

  def instance_methods_list(methods)
    methods.map do |m|
      "[`#{m.name}`](#{rel_link_method(m)})"
    end.join(", ")    
  end

  lines = []

  lines << "# #{klass_name} (#{cat})"

  klass_sym = klass.to_s.to_sym
  if DESCRIPTION_CLASS.has_key?(klass_sym)
    if DESCRIPTION_CLASS[klass_sym].has_key?(:desc)
      lines << ''
      lines << DESCRIPTION_CLASS[klass_sym][:desc]
    end
  end

  if have_class_methods
    lines << ''
    lines << '### Class Method List'
    lines << ''
    lines << class_methods_list(class_methods, klass_name)
  end

  if have_instance_methods
    lines << ''
    lines << '### Instance Method List'
    lines << ''
    lines << instance_methods_list(methods)
  end

  if have_class_methods
    lines << ''
    lines << '## Class Methods'
    lines << ''
    lines << class_methods_markdown(klass, class_methods)
  end

  if have_instance_methods
    lines << ''
    lines << '## Instance Methods'
    lines << ''
    lines << instance_methods_markdown(klass, methods, aliases)
  end

  lines.join("\n")
end

def function_template(cat, name, filename, path)
  srcfilename = case cat
                when 'raylib'
                  "raylib_module_#{name.downcase.delete_prefix('r')}.c"
                when 'raymath'
                  "raymath_struct_#{name.downcase}.c"
                else
                  "#{cat}_#{name}.c"
                end
  srcfilepath = File.join(EXT_C_SRC_DIR, srcfilename)
  srctext = File.read(srcfilepath)

  c_funcs = ExtractCFunction.new(srctext)

  srclines = srctext.lines

  lines = []

  lines << "# #{cat} Functions"
  lines << ''

  lines << "## #{name}"
  lines << ''

  funcs = []
  srclines.each do |line|
    case line
    when /\A\s*W\((\w+),\s*\d*\);/
      funcs << $1
    end
  end

  funcs.each do |func|
    next unless Raylib.respond_to?(func)
    info = RaylibAPI.find_function(func)
    if info.nil?
      lines << <<END_OF_MARKDOWM
### `#{func}`

_FIXME: add description_

END_OF_MARKDOWM
      #next
      raise "No API info for \"#{func}\""
    end

    c_func = c_funcs.find(info[:name])
    c_func_notes = if c_func
                     CFuncNotes.extracted_c_func_notes(c_func)
                   else
                     ''
                   end

    lines << <<END_OF_MARKDOWM
### `#{func}`

<div class="lang_hdr">

```ruby
Raylib.#{func}(#{info[:ruby_param_text]})
```

```c
#{info[:c_proto]};
```

</div>

#{c_func_notes}

#{info[:desc]}

END_OF_MARKDOWM
  end

  lines.join("\n")
end

def write_pbm(filename, map)
  File.open(filename, "w") do |f|
    f.puts "P1"
    f.puts "#{map.first.length} #{map.length}"
    rows = map.map do |row|
      row.map do |bit|
        if bit
          '0'
        else
          '1'
        end
      end.join(' ')
    end.join("\n")
    f.puts(rows)
  end
end

def optimize_png(png_filename)
  return unless PNGCRUSH
  
  dir  = File.dirname(png_filename)
  base = File.basename(png_filename)
  opti_filename = "#{dir}/opti-#{base}"
  system("#{PNGCRUSH} -s -brute #{png_filename} #{opti_filename}")
  if File.size(opti_filename) < File.size(png_filename)
    File.unlink(png_filename)
    File.rename(opti_filename, png_filename)
  else
    File.unlink(opti_filename)
  end
end

def create_png_from_bitmap(png_filename, map)
  pbm_filename = png_filename.sub('.png', '.pbm')
  write_pbm(pbm_filename, map)
  system("#{IMAGEMAGICK_CONVERT} #{pbm_filename} #{png_filename}")
  File.unlink(pbm_filename)
  optimize_png(png_filename)
end

class IconGrid
  class Icon
    ICON_SCALE = 2

    attr_reader :id, :name, :path #, :grid_x, :grid_y, :px_x, :px_y
    def initialize(_id, _name, _path)
      @id = _id
      @name = _name
      @path = _path

      @grid_y, @grid_x = (@id - 1).divmod(16)
      @px_x = @grid_x * Raylib::RAYGUI_ICON_SIZE
      @px_y = @grid_y * Raylib::RAYGUI_ICON_SIZE
    end

    def coords
      [ @px_x,
        @px_y,
        @px_x + Raylib::RAYGUI_ICON_SIZE - 1,
        @px_y + Raylib::RAYGUI_ICON_SIZE - 1 ]
    end

    def coords_str
      coords.join(',')
    end

    def css_attributes
      bgpos_x = -@px_x * ICON_SCALE
      bgpos_y = -@px_y * ICON_SCALE
      ".icon2x style=\"background-position: #{bgpos_x}px #{bgpos_y}px;\""
    end

    def area_tag
      "<area shape=\"rect\" coords=\"#{coords_str}\" alt=\"#{name}\" href=\"##{name.downcase}\" title=\"#{name}\" />"
    end

    def cleanup!
      File.unlink(path)
    end
  end

  class << self
    def icons
      @icons ||= []
    end

    def add(id, name, path)
      icon = IconGrid::Icon.new(id, name, path)
      IconGrid.icons << icon
      icon
    end

    def default_filename
      File.join(EASY_RAYLIB_DOC_HTML_DIR, 'icon_sheet.png')
    end

    def icon_sheet_href
      "../#{File.basename(@icon_sheet)}"
    end

    def write_png(filename)
      @icon_sheet = filename
      system("#{IMAGEMAGICK_MONTAGE} #{CONST_ICON_DIR}/* -tile 16x -geometry 16x16+0+0 #{filename}")
      optimize_png(filename)
    end

    def write_icon_sheet!(filename = default_filename)
      write_png(filename)
    end

    def icon_areas
      icons.map(&:area_tag).join('')
    end

    def imagemap
      "<map name=\"iconmap\">#{icon_areas}</map>"
    end

    def cleanup!
      icons.each(&:cleanup!)
    end
  end
end

def create_icon_from_bitmap(png_filename, map, iconId, name)
  create_png_from_bitmap(png_filename, map)

  IconGrid.add(iconId, name, png_filename)
end

def const_template(section, filename, path)
  full_section = section
  subsection = if section.match?('-')
                 section.sub(/.+-/,'')
               else
                 nil
               end
  section = section.sub(/-.+/,'')

  srcfilename = "#{section}_constants.c"
  srcfilepath = File.join(EXT_C_SRC_DIR, srcfilename)
  srclines = File.read(srcfilepath).lines

  $enums_to_show = {}

  header_lines = []
  enum_lines = []
  const_lines = []

  header_lines << "# #{section}"

  enum_lines << ''
  enum_lines << "## Enumerations"
  enum_lines << ''

  const_lines << ''
  const_lines << "## Constants"
  const_lines << ''

  def const_desc(desc_text, section, name)
    desc_text = case desc_text
                when nil, ''
                  '<span class="fixme">_FIXME: add description_</span>'
                else
                  desc_text
                end

    namesym = name.to_sym

    if DESCRIPTION_CONST[section]
      if DESCRIPTION_CONST[section].has_key?(:nodesc)
        if DESCRIPTION_CONST[section][:nodesc].include?(name)
         desc_text = ''
        end
      end

      if DESCRIPTION_CONST[section].has_key?(:desc)
        if DESCRIPTION_CONST[section][:desc].has_key?(namesym)
          desc_text = DESCRIPTION_CONST[section][:desc][namesym]
        end
      end
    end

    desc_text    
  end

  def show_enum_const(enum, name, exttype, section)
    $enums_to_show[enum[:enum][:name]] ||= enum[:enum]
    desc_text = const_desc(enum[:desc], section, name)
    if HAVE_IMAGEMAGICK_TOOLS
      if enum[:enum][:name] == 'GuiIconName'
        iconId = enum[:value].to_i
        if iconId > 0
          map = Raylib::GuiGetIconBitmap(iconId)
          if map
            png_filename = File.join(CONST_ICON_DIR, "%04d.png" % iconId)
            icon = create_icon_from_bitmap(png_filename, map, iconId, name)
            desc_text = [
              desc_text,
              '',
              "[]{#{icon.css_attributes}}"
            ].join("\n")
          end
        end
      end
    end
    <<END_OF_MARKDOWM
### `#{name}`

```ruby
Raylib::#{name}
# ->  #{enum[:value]}
```

Member of `enum #{enum[:enum][:name]}`, "#{enum[:enum][:desc]}".

#{desc_text}

END_OF_MARKDOWM
  end

  def show_define_const(defn, name, exttype, section)
    desc_text = const_desc(defn[:desc], section, name)
    if defn[:type] == :build_config
      <<END_OF_MARKDOWM
### `#{name}`

```ruby
Raylib::#{name}
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `#{defn[:enable]}`
**Disable** | `#{defn[:disable]}`

Default build state: **#{defn[:default]}**

END_OF_MARKDOWM
    else
      <<END_OF_MARKDOWM
### `#{name}`

<div class="lang_hdr">

```ruby
Raylib::#{name}
```

```c
#define #{name} #{defn[:value]}
```


</div>

#{desc_text}

END_OF_MARKDOWM
    end
  end

  def show_const(name, exttype, section, subsection)
    enum = RaylibAPI.find_enum_value(name)
    if section == "raygui" && !enum.nil?
      if enum[:enum][:name] == 'GuiIconName'
        return nil unless subsection == "icons"
      else
        return nil if subsection == "icons"
      end
    end
    return show_enum_const(enum, name, exttype, section.to_sym)  unless enum.nil?

    return nil if subsection == "icons"

    defn = RaylibAPI.find_define(name)
    return show_define_const(defn, name, exttype, section.to_sym)  unless defn.nil?

    raise "Unknown constant: \"#{name}\" (#{exttype})"
  end

  srclines.each do |line|
    case line
    when /\A\s*Ci\((\w+)\);/
      const_lines << show_const($1, :Integer, section, subsection)
    when /\A\s*Cf\((\w+)\);/
      const_lines << show_const($1, :Float, section, subsection)
    when /\A\s*Cb\((\w+)\);/
      const_lines << show_const($1, :Boolean, section, subsection)
    when /\A\s*Cs\((\w+)\);/
      const_lines << show_const($1, :String, section, subsection)
    end
  end
  const_lines.compact!

  const_lines << ''

  # $enums_to_show.each_pair do |name,enum|
  #   enum_lines << "\n<div class=\"enum\">\n"

  #   enum_lines << "```c"
  #   enum_lines << "enum #{name} {"

  #   enum_lines << enum[:values].map do |val|
  #     "    <a href=\"##{val[:name].to_s.downcase}\">#{val[:name]}</a> = #{val['integer']}"
  #   end.join(",\n")

  #   enum_lines << "}"
  #   enum_lines << "```"
  #   enum_lines << "\n</div>\n"
  # end

  if subsection == "icons" && HAVE_IMAGEMAGICK_TOOLS
    IconGrid.write_icon_sheet!
    header_lines << ''
    header_lines << '<div id="icon_sheet_container">'
    header_lines << ''
    header_lines << IconGrid.imagemap
    header_lines << "![icon sheet](#{IconGrid.icon_sheet_href}){usemap=\"#iconmap\"}"
    header_lines << ''
    header_lines << '</div>'
    header_lines << ''
    IconGrid.cleanup!
  end

  [ header_lines.join("\n"),
    # enum_lines.join("\n"),
    const_lines.join("\n")
  ].join("\n")
end

FileUtils.mkdir_p(CLASS_DOC_DIR)
class_docs.each_pair do |cat,class_list|
  cat_dir = File.join(CLASS_DOC_DIR, cat)
  FileUtils.mkdir_p(cat_dir)

  class_list.each do |klass|
    filename = "#{klass}.md"
    path = File.join(cat_dir, filename)
    if File.exist?(path)
      puts "#{cat}/#{filename} already exists"
    else
      print "creating #{cat}/#{filename} ..."

      begin
        template = mktemplate(cat, klass, filename, path)
        File.write path, template
        puts "OK"
      rescue => e
        puts "ERROR"
        raise e
      end
    end
  end
end

FileUtils.mkdir_p(FUNCTION_DOC_DIR)
function_docs.each_pair do |cat,name_list|
  cat_dir = File.join(FUNCTION_DOC_DIR, cat)
  short_cat_dir = File.join(File.basename(FUNCTION_DOC_DIR), cat)
  FileUtils.mkdir_p(cat_dir)

  name_list.each do |name|
    filename = "#{name}.md"
    path = File.join(cat_dir, filename)
    shortpath = File.join(short_cat_dir, filename)
    if File.exist?(path)
      puts "#{shortpath} already exists"
    else
      print "creating #{shortpath} ..."

      begin
        template = function_template(cat, name, filename, path)
        File.write path, template
        puts "OK"
      rescue => e
        puts "ERROR"
        raise e
      end
    end
  end
end

FileUtils.mkdir_p(CONST_DOC_DIR)
FileUtils.mkdir_p(CONST_ICON_DIR)
constant_docs.each do |section|
  filename = "#{section}.md"
  path = File.join(CONST_DOC_DIR, filename)
  shortpath = File.join(File.basename(CONST_DOC_DIR), filename)
  if File.exist?(path)
    puts "#{shortpath} already exists"
  else
    print "creating #{shortpath} ..."

    begin
      template = const_template(section, filename, path)
      File.write path, template
      puts "OK"
    rescue => e
      puts "ERROR"
      raise e
    end
  end
end

unless $missing_kwargs.empty?
  puts "Missing kwargs:"
  puts $missing_kwargs.join("\n")
end
