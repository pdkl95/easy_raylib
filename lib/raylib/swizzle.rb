# frozen_string_literal: true

module Raylib
  module SwizzleClassMethods
    def swizzle_method_re
      @swizzle_method_re ||= Regexp.new(['\A[', swizzle_characters.join(''), ']{2,4}\z'].join(''))
    end
  end

  module SwizzleInstanceMethods
    def respond_to_missing?(name, include_private = false)
      name.to_s =~ self.class.swizzle_method_re || super
    end

    def method_missing(name)
      if name.to_s =~ self.class.swizzle_method_re
        splitname = name.to_s.split('')
        swizzle_methods = splitname.map do |sc|
          method(sc)
        end
        klass = case splitname.length
                when 2 then Raylib::Vector2
                when 3 then Raylib::Vector3
                when 4 then Raylib::Vector4
                else
                  raise "Raylib::Swizzle internal error: bad name length for #{name.inspect}"
                end
        self.class.define_method(name) do
          klass.new( *swizzle_methods.map(&:call) )
        end
        send(name)
      else
        super
      end
    end
  end

  class Vector2
    extend SwizzleClassMethods
    include SwizzleInstanceMethods

    def self.swizzle_characters
      @swizzle_characters ||= [ 'x', 'y' ]
    end
  end
  
  class Vector3
    extend SwizzleClassMethods
    include SwizzleInstanceMethods

    def self.swizzle_characters
      @swizzle_characters ||= [ 'x', 'y', 'z' ]
    end
  end
  
  class Vector4
    extend SwizzleClassMethods
    include SwizzleInstanceMethods

    def self.swizzle_characters
      @swizzle_characters ||= [ 'x', 'y', 'z', 'w' ]
    end
  end
end
