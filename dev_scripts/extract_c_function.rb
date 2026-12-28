#!/usr/bin/env ruby

require_relative 'raylib_api'

class ExtractCFunction
  FUNC_RE = /^[A-Za-z_][A-Za-z0-9_* ]+\s+[A-Za-z_][A-Za-z0-9_]*\s*\([^)]*\)\s*\{/

  def self.file(filename)
    new File.read(filename)
  end

  attr_reader :text, :functions

  def initialize(text)
    @text = text

    decls  = text.scan(FUNC_RE)
    bodies = text.split(FUNC_RE)
    bodies.shift
    @functions = decls.zip(bodies).map do |pair|
      decl, body = pair
      md = decl.match(/ erl_(\w+)\(/)
      if md.nil?
        nil
      else
        name = md.captures[0]
        body = body.rstrip

        api_calls = {}
        RaylibAPI.each_func_name do |name,api|
          if body.match(/(?<!\w)#{name}\(/)
            api_calls[name] = api
          end
        end

        mutable_params = body.scan(/GET_Mutable(Bool|Integer|Float)\(\s*(\w+)\s*\)/).map do |pair|
          pair.reverse
        end

        gathered_param = body.match(/erl_gather_\w+_array2?\(\s*(\w+)\s*,/)
        if gathered_param
          gathered_param = gathered_param.captures[0]
        end

        int_or_false = body.match?(/INT_OR_FALSE\(/)

        {
          decl: decl,
          body: body,
          name: name,
          int_or_false: int_or_false,
          gathered_param: gathered_param,
          mutable_params: mutable_params,
          api_calls: api_calls
        }
      end
    end.reject do |func|
      func.nil?
    end

    @functions.each do |func|
      if func[:name].end_with?('_bang')
        base_name = func[:name].delete_suffix('_bang')
        base_func = @functions.find do |f|
          f[:name] == base_name
        end
        if base_func
          func[:bang_func] = true
        else
          func[:bang_func] = false
        end
      else
        func[:bang_func] = false
      end
    end
  end

  def find(func_name)
    functions.find do |x|
      x[:name] == func_name
    end
  end
end



if __FILE__ == $0
  def process(arg)
    extract = ExtractCFunction.file(arg)

    extract.functions.each.with_index do |func,i|
      puts <<EOF
#######################################
### BEG #{i} - #{func[:name]}

#{func[:api_calls].inspect}

#{func[:decl]}
#{func[:body]}

### END #{i}

EOF
    end
  end


  ARGV.each do |arg|
    process arg
  end
end

