# frozen_string_literal: true

module Raylib
  module CommonRaymathMethods
    def to_s
      "#{self.class.to_s.sub(/.*::/, '')}#{to_a}"
    end

    def self.copy(other)
      new.copy(other)
    end

    def to_raylib_carray
      CArray::Float.create_from_array(to_a)
    end
  end

  class Vector2
    include CommonRaymathMethods

    def inspect
      "#<#{self.class} x=#{x} y=#{y}>"
    end
  end

  class Vector3
    include CommonRaymathMethods

    def inspect
      "#<#{self.class} x=#{x} y=#{y} z=#{z}>"
    end
  end

  class Vector4
    include CommonRaymathMethods

    def inspect
      "#<#{self.class} x=#{x} y=#{y} z=#{z} w=#{w}>"
    end
  end

  class Matrix
    def rows
      [ [ m0,  m4,  m8,  m12 ],
        [ m1,  m5,  m9,  m13 ],
        [ m2,  m6,  m10, m14 ],
        [ m3,  m7,  m11, m15 ] ]
    end

    def cols
      [ [ m0,  m1,  m2,  m3  ],
        [ m4,  m5,  m6,  m7  ],
        [ m8,  m9,  m10, m11 ],
        [ m12, m13, m14, m15 ] ]
    end

    def to_raylib_carray
      CArray::Float.create_from_array(to_a)
    end

    def to_s
      rows.map(&:inspect).join("\n")
    end

    def inspect
      "#<#{self.class} m0=#{m0} m1=#{m1} m2=#{m2} m3=#{m3} m4=#{m4} m5=#{m5} m6=#{m6} m7=#{m7} m8=#{m8} m9=#{m9} m10=#{m10} m11=#{m11} m12=#{m12} m13=#{m13} m14=#{m14} m15=#{m15}>"
    end
  end

  def MatrixToFloatV(vec)
    vec.to_raylib_carray
  end
  alias_method :MatrixToFloat, :MatrixToFloatV

  class Quaternion
    def to_raylib_carray
      CArray::Float.create_from_array(to_a)
    end

    def to_s
      "#{self.class.to_s.sub(/.*::/, '')}#{to_a}"
    end

    def inspect
      "#<#{self.class} x=#{x} y=#{y} z=#{z} w=#{w}>"
    end
  end
end
