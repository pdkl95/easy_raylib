#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

require_relative '../lib/reasings'

MAX_TEXT_LENGTH = 64
TEXT_SPACING    = 4

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - animations")

class AnimatedText
  attr_reader :position
  attr_accessor :str, :delta, :offset, :duration

  def initialize
    @position = Vector2.new
  end
end

font = GetFontDefault()
font_base_size = font.baseSize

animations = [ "Waving", "Flashing", "Shaking" ]
animationsSize = animations.length
currentAnimation = 0

text = AnimatedText.new
text.str = "This is an animated text!"
text.position.set( 200, 250 )
text.delta = 24.0
text.offset = 6
text.duration = 60

frameCount = 0

glyphPosition = Array.new(MAX_TEXT_LENGTH) { Vector2.new }
glyphAlpha = Array.new(MAX_TEXT_LENGTH) { 0 }

SetTargetFPS(60)

glyph_color = Color.new( 200, 122, 255, 0 )

until WindowShouldClose()
  frameCount += 1

  if IsKeyPressed(KEY_S)
    text.delta = Clamp(text.delta - 2.0, 10.0, 60.0)
  elsif IsKeyPressed(KEY_W)
    text.delta = Clamp(text.delta + 2.0, 10.0, 60.0)
  end

  if IsKeyPressed(KEY_A)
    text.duration = Clamp(text.duration - 5.0, 20.0, 120.0).to_i
  elsif IsKeyPressed(KEY_D)
    text.duration = Clamp(text.duration + 5.0, 20.0, 120.0).to_i
  end

  if IsKeyPressed(KEY_Z)
    text.offset = Clamp(text.offset - 1.0, 0.0, 15.0)
  elsif IsKeyPressed(KEY_X)
    text.offset = Clamp(text.offset + 1.0, 0.0, 15.0)
  end

  if IsKeyPressed(KEY_Q)
    currentAnimation = if currentAnimation
                         currentAnimation - 1
                       else
                         animationsSize - 1
                       end
  elsif IsKeyPressed(KEY_E)
    currentAnimation = (currentAnimation + 1) % animationsSize
  end

  offsetX = 0
  TextLength(text.str).times do |i|
    # NOTE: Calculating every glyph position by its width
    glyphPosition[i] = Vector2.new( text.position.x + offsetX, text.position.y )
    glyphAlpha[i] = 255

    offsetX += MeasureText(TextSubtext(text.str, i, 1), 30) + TEXT_SPACING
  end

  case currentAnimation
  when 0   # Waving animation
    TextLength(text.str).times do |i|
      time = (frameCount + i*text.offset).to_i % text.duration.to_i

      if time < text.duration/2
        glyphPosition[i].y = EaseSineIn(time, text.position.y, text.delta, text.duration)
      else
        glyphPosition[i].y = EaseSineOut(time, text.position.y + text.delta, -text.delta, text.duration)
      end
    end

  when 1   # Flashing animation
    TextLength(text.str).times do |i|
      time = (frameCount + i*text.offset).to_i % text.duration.to_i
      glyphAlpha[i] = EaseSineInOut(time, 255.0, -255.0, text.duration)
    end

  when 2   # Shaking animation
    TextLength(text.str).times do |i|
      time = (frameCount + i*text.offset).to_i % text.duration.to_i
      deltaX = GetRandomValue(-text.delta/10, text.delta/10).to_f
      deltaY = GetRandomValue(-text.delta/10, text.delta/10).to_f

      if time < (text.duration/2)
        glyphPosition[i].x = EaseLinearNone(time, glyphPosition[i].x, deltaX, text.duration/2)
        glyphPosition[i].y = EaseLinearNone(time, text.position.y, deltaY, text.duration/2)
      else
        glyphPosition[i].x = EaseLinearNone(time - text.duration/2, glyphPosition[i].x + deltaX, -deltaX, text.duration/2)
        glyphPosition[i].y = EaseLinearNone(time - text.duration/2, text.position.y + deltaY, -deltaY, text.duration/2)
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Duration (A | D): %d" % text.duration.to_i, 20, 20, 20, GRAY)
    DrawText("Delta (W | S): %.1f" % text.delta, 20, 50, 20, GRAY)
    DrawText("Offset (Z | X): %.1f" % text.offset, 20, 80, 20, GRAY)
    DrawText("Curent Animation (Q | E): %s" % animations[currentAnimation], 20, 110, 20, GRAY)

    TextLength(text.str).times do |i|
      # NOTE: Drawing text glyph by glyph, so, spacing is actually not used
      glyph_color.a = glyphAlpha[i]
      DrawTextEx(font,
                 TextSubtext(text.str, i, 1),
                 glyphPosition[i],
                 font_base_size * 3.0,
                 0,
                 glyph_color)
    end
  end
end

CloseWindow()
