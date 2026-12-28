# frozen_string_literal: true

module EasyRaylib
  class StyleLoader
    class << self
      attr_accessor :currentStyle
    end
    def self.default_style
      @default_style ||= StyleLoader::DefaultStyle.new
    end

    def self.load_rgs(path, name)
      StyleLoader::RGSStyle.new(path, name)
    end

    def self.unloadCurrentStyle
      if @currentstyle
        @currentStyle.unload!
        @currentStyle = nil
      end
    end

    attr_reader :name

    def load!
      if StyleLoader.currentStyle && (StyleLoader.currentStyle != self)
        StyleLoader.unloadCurrentStyle
      end
      _load!
      StyleLoader.currentStyle = self
    end

    def _unload!
    end

    def unload!
      if self == StyleLoader.currentStyle
        _unload!
        StyleLoader.default_style.load!
      end
    end

    def inspect
      "#<#{self.class} name=#{name.inspect}>"
    end

    class DefaultStyle < StyleLoader
      def initialize
        @name = '(default_style)'
        @font = Raylib.GuiGetFont()
      end

      def _load!
        GuiLoadStyleDefault()
      end
    end    

    class RGSStyle < StyleLoader
      def initialize(path, name)
        @name = name
        @path = path
      end

      def _load!
        GuiLoadStyle(@path)
      end
    end    
  end
end
