#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_TEXTURE_COLLECTION = 20

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - clipboard image")

class TextureCollection
  attr_reader :texture, :position

  def self.collections
    @collections ||= []
  end

  def self.unload_all!
    while collections.length > 0
      collections.first.unload!
    end
  end

  def self.draw_all
    collections.each do |tc|
      tc.draw
    end
  end

  def self.load_image(image)
    tc = new(LoadTextureFromImage(image), GetMousePosition())
    collections << tc
    tc
  end

  def self.load_from_clipboard
    img = GetClipboardImage()
    if IsImageValid(img)
      load_image(img)
      UnloadImage(img)
    else
      TraceLog(LOG_INFO, "IMAGE: Could not retrieve image from clipboard")
    end
  end

  def initialize(tex, pos)
    @texture = tex
    @position = Vector2.new(pos.x, pos.y)
  end

  def draw
    return if texture.nil?
    DrawTexturePro(texture,
                   Rectangle.new( 0,
                                  0,
                                  texture.width,
                                  texture.height ),
                   Rectangle.new( position.x,
                                  position.y,
                                  texture.width,
                                  texture.height ),
                   Vector2.new( texture.width  * 0.5,
                                texture.height * 0.5 ),
                   0.0,
                   WHITE)
  end

  def unload!
    self.class.collections.delete(self)
    UnloadTexture(texture)
  end
end

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyPressed(KEY_R)    # Reset image collection
    # Unload textures to avoid memory leaks
    TextureCollection.unload_all!
  end

  if IsKeyDown(KEY_LEFT_CONTROL) && IsKeyPressed(KEY_V) && (TextureCollection.collections.length < MAX_TEXTURE_COLLECTION)
    TextureCollection.load_from_clipboard
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    TextureCollection.draw_all

    DrawRectangle(0, 0, screenWidth, 40, BLACK)
    DrawText("Clipboard Image - Ctrl+V to Paste and R to Reset ", 120, 10, 20, LIGHTGRAY)
  end
end

TextureCollection.unload_all!

CloseWindow()
