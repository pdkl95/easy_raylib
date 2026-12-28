#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

class Integer
  def to_uchar
    self & 0xff
  end
end

MAX_COLORS   = 256
SCALE_FACTOR = 2

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - screen buffer")

imageWidth = screenWidth/SCALE_FACTOR;
imageHeight = screenHeight/SCALE_FACTOR;
flameWidth = screenWidth/SCALE_FACTOR;

palette = Array.new(MAX_COLORS) { Color.new }
indexBuffer = Array.new(imageWidth * imageWidth) { 0 }
flameRootBuffer = Array.new(flameWidth) { 0 }

screenImage = GenImageColor(imageWidth, imageHeight, BLACK)
screenTexture = LoadTextureFromImage(screenImage)

# Generate flame color palette
MAX_COLORS.times do |i|
  t = i.to_f / (MAX_COLORS - 1).to_f
  hue = t * t
  saturation = t
  value = t

  palette[i].copy ColorFromHSV(250.0 + 150.0*hue, saturation, value)
end

SetTargetFPS(60)

vec2zero = Vector2.zero 

until WindowShouldClose()
  # Grow flameRoot
  (2..flameWidth).each do |x|
    flame = flameRootBuffer[x].to_i
    flame += GetRandomValue(0, 2)
    flameRootBuffer[x] = (flame > 255) ? 255 : flame.to_uchar
  end

  # Transfer flameRoot to indexBuffer
  flameWidth.times do |x|
    i = x + (imageHeight - 1) * imageWidth
    indexBuffer[i] = flameRootBuffer[x]
  end

  # Clear top row, because it can't move any higher
  imageWidth.times do |x|
    if indexBuffer[x] != 0
      indexBuffer[x] = 0
    end
  end

  # Skip top row, it is already cleared
  (1..imageHeight).each do |y|
    imageWidth.times do |x|
      i = x + y * imageWidth
      colorIndex = indexBuffer[i]

      if colorIndex != 0
        # Move pixel a row above
        indexBuffer[i] = 0
        moveX = GetRandomValue(0, 2) - 1
        newX = x + moveX

        if (newX > 0) && (newX < imageWidth)
          iabove = i - imageWidth + moveX
          decay = GetRandomValue(0, 3)
          colorIndex -= (decay < colorIndex) ? decay : colorIndex
          indexBuffer[iabove] = colorIndex
        end
      end
    end
  end

  # Update screenImage with palette colors
  (1..imageHeight).each do |y|
    imageWidth.times do |x|
      i = x + y*imageWidth
      colorIndex = indexBuffer[i]
      col = palette[colorIndex]

      ImageDrawPixel(screenImage, x, y, col)
    end
  end

  UpdateTexture(screenTexture, screenImage.data)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTextureEx(screenTexture, vec2zero, 0.0, 2.0, WHITE)
  end
end

UnloadTexture(screenTexture)
UnloadImage(screenImage)

CloseWindow()
