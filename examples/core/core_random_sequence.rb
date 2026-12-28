#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - random sequence")

class ColorRect
  attr_reader :color, :rect

  def initialize(*rect_args)
    @color = Color.new(
      GetRandomValue(0, 255),
      GetRandomValue(0, 255),
      GetRandomValue(0, 255),
      255
    )
    @rect = Rectangle.new(*rect_args)
  end

  def self.generateRandomSequence(rectCount, rectWidth, screenWidth, screenHeight)
    rectSeqWidth = rectCount * rectWidth
    startX = (screenWidth - rectSeqWidth) * 0.5

    seq = LoadRandomSequence(rectCount, 0, rectCount - 1)
    # RUBY NOTE: calling UnloadRandomSequence(seq) is a NOOP

    seq.map.with_index do |item,i|
      rectHeight = Remap(item, 0, rectCount - 1, 0, screenHeight)

      new( startX + i*rectWidth,
           screenHeight - rectHeight,
           rectWidth,
           rectHeight )
    end
  end

  def self.shuffle_rectangles(rectangles)
    seq = LoadRandomSequence(rectangles.length, 0, rectangles.length - 1)

    tmp = ColorRect.new

    rectangles.length.times do |i|
      r1 = rectangles[i]
      r2 = rectangles[seq[i]]

      tmp.color.copy(r1.color)
      r1.color.copy(r2.color)
      r2.color.copy(tmp.color)

      tmp.rect.height = r1.rect.height
      r1.rect.height = r2.rect.height
      r2.rect.height = tmp.rect.height

      tmp.rect.y = r1.rect.y
      r1.rect.y = r2.rect.y
      r2.rect.y = tmp.rect.y
    end
  end
end

rectCount = 20
rectSize = screenWidth.to_f / rectCount
rectangles = ColorRect.generateRandomSequence(rectCount.to_f, rectSize, screenWidth.to_f, 0.75*screenHeight)

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyPressed(KEY_SPACE)
    ColorRect.shuffle_rectangles(rectangles)
  end

  if IsKeyPressed(KEY_UP)
    rectCount += 1
    rectSize = screenWidth.to_f / rectCount

    # Re-generate random sequence with new count
    rectangles = ColorRect.generateRandomSequence(rectCount.to_f, rectSize, screenWidth.to_f, 0.75*screenHeight)
  end

  if IsKeyPressed(KEY_DOWN)
    if rectCount >= 4
      rectCount -= 1
      rectSize = screenWidth.to_f / rectCount

      # Re-generate random sequence with new count
      rectangles = ColorRect.generateRandomSequence(rectCount.to_f, rectSize, screenWidth.to_f, 0.75*screenHeight)
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    rectangles.each do |rectangle|
      DrawRectangleRec(rectangle.rect, rectangle.color)

      DrawText("Press SPACE to shuffle the current sequence", 10, screenHeight - 96, 20, BLACK)
      DrawText("Press UP to add a rectangle and generate a new sequence", 10, screenHeight - 64, 20, BLACK)
      DrawText("Press DOWN to remove a rectangle and generate a new sequence", 10, screenHeight - 32, 20, BLACK)
    end

    DrawText("Count: %d rectangles" % rectCount, 10, 10, 20, MAROON)

    DrawFPS(screenWidth - 80, 10)
  end
end

CloseWindow()
