# frozen_string_literal: true

module Raylib
  module PixelFormat
    def self.names
      @names ||= Raylib.constants.select do |name|
        name.start_with?('PIXELFORMAT')
      end
    end

    def self.uncompressed
      @uncompressed ||= names.select do |name|
        name.start_with?('PIXELFORMAT_UNCOMPRESSED_')
      end
    end

    def self.compressed
      @compressed ||= names.select do |name|
        name.start_with?('PIXELFORMAT_COMPRESSED_')
      end      
    end

    def self.name_to_id
      @name_to_id ||= names.map do |name|
        [name, Raylib.const_get(name)]
      end.to_h
    end

    def self.id_to_name
      @id_to_name ||= name_to_id.invert
    end

    def self.[](index)
      case index
      when Integer
        id_to_name[index]
      when Symbol, String
        name_to_id[index]
      else
        raise TypeError, 'expected an Symbol or String for name_to_id or Integer for id_to_name'
      end
    end
  end
end
