# frozen_string_literal: true

require 'delegate'

module Raylib
  class MutableType < SimpleDelegator
    def self.[](obj)
      new(obj)
    end
  end

  class MutableBool < MutableType
    def self.[](obj)
      case obj
      when Numeric, MutableNumeric
        obj = if obj.to_i == 0
                false
              else
                true
              end
      end
      new(obj)
    end

    def __setobj__(obj)
      super(!!obj)
    end

    def to_b
      __getobj__
    end

    def to_bool
      __getobj__
    end

    def true?
      __getobj__
    end

    def false?
      !__getobj__
    end

    def !@
      if __getobj__
        false.to_mut
      else
        true.to_mut
      end
    end

    def to_i
      if __getobj__
        1
      else
        0
      end
    end

    def true!
      __setobj__(true)
    end

    def false!
      __setobj__(false)
    end

    def invert
      if __getobj__
        false!
      else
        true!
      end      
    end
  end

  class MutableNumeric < MutableType
    def +(other)
      super.to_mut
    end

    def -(other)
      super.to_mut
    end

    def *(other)
      super.to_mut
    end

    def /(other)
      super.to_mut
    end

    def %(other)
      super.to_mut
    end

    def **(other)
      super.to_mut
    end
  end

  class MutableInteger < MutableNumeric
    def __setobj__(obj)
      super(obj.to_i)
    end
  end

  class MutableFloat < MutableNumeric
    def __setobj__(obj)
      super(obj.to_f)
    end
  end
end

class TrueClass
  def to_mut
    Raylib::MutableBool[self]
  end  
end

class FalseClass
  def to_mut
    Raylib::MutableBool[self]
  end  
end

class Integer
  def to_mut
    Raylib::MutableInteger[self]
  end
end

class Float
  def to_mut
    Raylib::MutableFloat[self]
  end
end
