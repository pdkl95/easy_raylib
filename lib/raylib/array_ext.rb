# frozen_string_literal: true

class Array
  def to_raylib_carray
    if length == 0
      raise 'Cannot convert an empty Array into q Raylib::CArray'
    end

    carray_class = Raylib::CArray.find_carray_class(first.class)
    carray_class.create_from_array(self)
  end
end

module Raylib
  class CArray
    def self.find_carray_class(klass)
      # CLASS_MAP defined in c_array_types.c
      carray_class = CLASS_MAP[klass]
      unless carray_class
        raise "Cannot find #{self} subclass for class #{klass}"
      end

      carray_class
    end
  end
end
