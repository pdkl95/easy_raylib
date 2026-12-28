# frozen_string_literal: true

module Raylib
  class AutomationEvent
    def inspect
      "#<#{self.class} frame=#{frame} type=#{type} params=#{params.inspect}>"
    end

    def to_s
      inspect
    end
  end

  class AutomationEventList
    def inspect
      "#<#{self.class} capacity=#{capacity} count=#{count}>"
    end

    def to_s
      inspect
    end
  end

  class BoneInfo
    def inspect
      "#<#{self.class} name=\"#{name}\" parent=#{parent}>"
    end

    def to_s
      inspect
    end
  end

  class BoundingBox
    def inspect
      "#<#{self.class} min=#{min} max=#{max}>"
    end

    def to_s
      inspect
    end
  end

  class Camera2D
    def inspect
      "#<#{self.class} offset=#{offset} target=#{target} rotation=#{rotation} zoom=#{zoom}>"
    end

    def to_s
      inspect
    end
  end

  class Camera3D
    def projection_name
      case projection 
      when CAMERA_PERSPECTIVE  then 'CAMERA_PERSPECTIVE'
      when CAMERA_ORTHOGRAPHIC then 'CAMERA_ORTHOGRAPHIC'
      else "UNKNOWN_PROJECTION(#{projection})"
      end
    end

    def inspect
      "#<#{self.class} position=#{position} target=#{target} up=#{up} fovy=#{fovy} projection=#{projection_name}>"
    end

    def to_s
      inspect
    end
  end

  class Color
    def rgb
      "rgb(#{rf},#{gf},#{bf})"
    end

    def rgba
      "rgba(#{rf},#{gf},#{bf},#{af})"
    end

    def hex
      '#' + [r, g, b, a].map do |c|
        '%02X' % c
      end.join('')
    end

    def inspect
      "#<#{self.class} r=#{r} g=#{g} b=#{b} a=#{a}>"
    end

    def to_s
      #rgba
      inspect
    end

    def self.from_u8(r = 0, g = 0, b = 0, a = 255)
      Color.new.set(r, g, b, a)
    end

    def self.from_u32(rgba = 255)
      r = (rgba >> 24) & 0xFF
      g = (rgba >> 16) & 0xFF
      b = (rgba >>  8) & 0xFF
      a = (rgba >>  0) & 0xFF
      Color.new.set(r, g, b, a)
    end
  end

  class ColorHSV
    def inspect
      "#<#{self.class} h=%.6f s=%.6f v=%.6f>" % [h, s, v]
    end

    def to_s
      inspect
    end
  end

  class Font
    def inspect
      "#<#{self.class} baseSize=#{baseSize} glyphCount=#{glyphCount}>"
    end

    def to_s
      inspect
    end
  end

  class GlyphInfo
    def inspect
      "#<#{self.class} #{image.width}x#{image.height} advanceX=#{advanceX} value=#{value}>"
    end

    def to_s
      inspect
    end
  end

  class Image
    def inspect
      framestr = if frames > 1
                   "frames=#{frames} "
                 else
                   ''
                 end
      "#<#{self.class} #{width}x#{height} mipmaps=#{mipmaps} #{framestr}format=#{format}=#{format_name}>"
    end

    def to_s
      inspect
    end
  end

  class Material
    def inspect
      mapstr = maps ? "maps=#{maps} " : ''
      "#<#{self.class} params=#{params.to_a.inspect} #{mapstr}shader=#{shader}>"
    end

    def to_s
      inspect
    end    
  end

  class MaterialMap
    def inspect
      "#<#{self.class} value=#{value} color=#{color} texture=#{texture}>"
    end

    def to_s
      inspect
    end
  end

  class Mesh
    STRUCT_SIMPLE_FIELDS = [
      :vertexCount,
      :triangleCount,
      :boneCount,
      :vaoId,
      :vboId
    ].freeze

    STRUCT_BUFFER_FIELDS = [
      :vertices,
      :texcoords,
      :texcoords2,
      :normals,
      :tangents,
      :colors,
      :indices,
      :boneIndices,
      :boneWeights
    ].freeze

    def inspect
      fields = STRUCT_SIMPLE_FIELDS.map do |field|
        " #{field}=#{send(field).inspect}"
      end.join('')

      buffers = STRUCT_BUFFER_FIELDS.map do |field|
        buf = send(field)
        case buf
        when nil
          ''
        when Raylib::CArray
          class_name = buf.class.to_s.sub(/\ARaylib::/, '')
          multstr = if buf.count_multiplier > 1
                      " count=#{buf.count_no_mult} cmul=#{buf.count_multiplier}"
                    else
                      ''
                    end
          " #{field}=#{class_name}<len=#{buf.length}#{multstr} size=#{buf.bytesize}>"
        else
          " #{field}=#{send(field).inspect}"
        end
      end.join('')

      "#<#{self.class}#{fields}#{buffers}>"
    end

    def to_s
      inspect      
    end
  end

  class Model
    def inspect
      "#<#{self.class} transform=#{transform} meshCount=#{meshCount} materialCount=#{materialCount} meshes=#{meshes} materials=#{materials} meshMaterial=#{meshMaterial} skeleton=#{skeleton}>"
    end

    def to_s
      inspect
    end
  end

  class ModelAnimation
    def inspect
      "#<#{self.class} name=\"#{name}\" boneCount=#{boneCount} keyframeCount=#{keyframeCount}>"
    end

    def to_s
      inspect
    end
  end

  class ModelAnimPose
    def inspect
      "#<#{self.class} count=#{count}>"
    end

    def to_s
      inspect
    end
  end

  class ModelAnimPosePtr
    def inspect
      "#<#{self.class} animation=\"#{animation.name}\" keyframeCount=#{animation.keyframeCount} boneCount=#{animation.boneCount}>"
    end

    def to_s
      inspect
    end
  end

  class ModelSkeleton
    def inspect
      "#<#{self.class} boneCount=#{boneCount}>"
    end

    def to_s
      inspect
    end
  end

  class Ray
    def inspect
      "#<#{self.class} position=#{position} direction=#{direction}>"
    end

    def to_s
      inspect
    end
  end

  class RayCollision
    def inspect
      "#<#{self.class} hit=#{hit} distance=#{distance} point=#{point} normal=#{normal}>"
    end

    def to_s
      inspect
    end
  end

  class Rectangle
    def to_a
      [x, y, width, height]
    end

    def inspect
      "#<#{self.class} x=#{x} y=#{y} width=#{width} height=#{height}>"
    end

    def to_s
      inspect
    end
  end

  class RenderTexture2D
    def inspect
      "#<#{self.class} id=#{id} texture=#{texture} depth=#{depth}>"
    end

    def to_s
      inspect
    end
  end

  class Shader
    def inspect
      "#<#{self.class} id=#{id} locs=#{locs.to_a.inspect}>"
    end

    def to_s
      inspect
    end
  end

  class Texture2D
    def inspect
      fstr = if self.format > 0
               "#{format}=#{format_name}"
             else
               self.format.to_s
             end
      "#<#{self.class} id=#{id} width=#{width} height=#{height} mipmaps=#{mipmaps} format=#{fstr}>"
    end

    def to_s
      inspect
    end

    def format_name
      PixelFormat[format]
    end
  end

  class Transform
    def inspect
      "#<#{self.class} translation=#{translation} rotation=#{rotation} scale=#{scale}>"
    end

    def to_s
      inspect
    end
  end

  class VrDeviceInfo
    STRUCT_FIELDS = [
      :hResolution,
      :vResolution,
      :hScreenSize,
      :vScreenSize,
      :eyeToScreenDistance,
      :lensSeparationDistance,
      :interpupillaryDistance,
      :lensDistortionValues,
      :chromaAbCorrection
    ].freeze

    def inspect
      fields = STRUCT_FIELDS.map do |field|
        " #{field}=#{send(field).inspect}"
      end.join('')

      "#<#{self.class}#{fields}>"
    end

    def to_s
      inspect
    end
  end

  class VrStereoConfig
    STRUCT_FIELDS = [
      :projection,
      :viewOffset,
      :leftLensCenter,
      :rightLensCenter,
      :leftScreenCenter,
      :rightScreenCenter,
      :scale,
      :scaleIn
    ].freeze

    def inspect
      fields = STRUCT_FIELDS.map do |field|
        " #{field}=[#{send(field)[0].inspect}, #{send(field)[1].inspect}]"
      end.join('')

      "#<#{self.class}#{fields}>"      
    end

    def to_s
      inspect
    end
  end
end
