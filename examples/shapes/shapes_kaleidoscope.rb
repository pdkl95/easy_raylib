#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_DRAW_LINES = 8192

class Line
  attr_reader :lineStart, :lineEnd
  def initialize
    @lineStart = Vector2.new
    @lineEnd   = Vector2.new
  end
  def zero!
    @lineStart.set(0, 0)
    @lineEnd.set(0, 0)
  end
end

lines = Array.new(MAX_DRAW_LINES) { Line.new }

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - kaleidoscope")

# Line drawing properties
symmetry = 6
angle = 360.0/symmetry.to_f
thickness = 3.0
resetButtonRec = Rectangle.new( screenWidth - 55.0, 5.0, 50, 25 )
backButtonRec = Rectangle.new( screenWidth - 55.0, screenHeight - 30.0, 25, 25 )
nextButtonRec = Rectangle.new( screenWidth - 30.0, screenHeight - 30.0, 25, 25 )
mousePos = Vector2.zero
prevMousePos = Vector2.zero
scaleVector = Vector2.new( 1.0, -1.0 )
offset = Vector2.new( screenWidth.to_f/2.0, screenHeight.to_f/2.0 )

camera = Camera2D.new
camera.offset = offset
camera.rotation = 0.0
camera.zoom = 1.0

currentLineCounter = 0
totalLineCounter = 0
resetButtonClicked = false
backButtonClicked = false
nextButtonClicked = false

SetTargetFPS(60)

until WindowShouldClose()
  prevMousePos = mousePos
  mousePos = GetMousePosition()

  lineStart = mousePos - offset
  lineEnd = prevMousePos - offset

  if (
    IsMouseButtonDown(MOUSE_LEFT_BUTTON)
    && (CheckCollisionPointRec(mousePos, resetButtonRec) == false)
    && (CheckCollisionPointRec(mousePos, backButtonRec) == false)
    && (CheckCollisionPointRec(mousePos, nextButtonRec) == false)
  )
    s = 0
    while (s < symmetry) && (totalLineCounter < (MAX_DRAW_LINES - 1))
      lineStart = lineStart.rotate(angle*DEG2RAD)
      lineEnd   = lineEnd.rotate(angle*DEG2RAD)

      # Store mouse line
      lines[totalLineCounter].lineStart.copy(lineStart)
      lines[totalLineCounter].lineEnd.copy(lineEnd)

      # Store reflective line
      lines[totalLineCounter + 1].lineStart.copy(lineStart * scaleVector)
      lines[totalLineCounter + 1].lineEnd.copy(  lineEnd   * scaleVector)

      totalLineCounter += 2
      currentLineCounter = totalLineCounter

      s += 1
    end
  end

  if resetButtonClicked
    lines.each do |line|
      line.zero!
    end
    currentLineCounter = 0
    totalLineCounter = 0
  end

  if backButtonClicked && (currentLineCounter > 0)
    currentLineCounter -= 1
  end

  if nextButtonClicked && (currentLineCounter < MAX_DRAW_LINES) && ((currentLineCounter + 1) <= totalLineCounter)
    currentLineCounter += 1
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode2D(camera) do

      symmetry.times do |s|
        i = 0
        while i < currentLineCounter
          DrawLineEx(lines[i].lineStart, lines[i].lineEnd, thickness, BLACK)
          DrawLineEx(lines[i + 1].lineStart, lines[i + 1].lineEnd, thickness, BLACK)

          i += 2
        end
      end
    end

    GuiDisable() if (currentLineCounter - 1) < 0

    backButtonClicked = GuiButton(backButtonRec, "<")
    GuiEnable()

    GuiDisable() if (currentLineCounter + 1) > totalLineCounter

    nextButtonClicked = GuiButton(nextButtonRec, ">")
    GuiEnable()
    resetButtonClicked = GuiButton(resetButtonRec, "Reset")

    DrawText(TextFormat("LINES: %i/%i", currentLineCounter, MAX_DRAW_LINES), 10, screenHeight - 30, 20, MAROON)
    DrawFPS(10, 10)
  end
end

CloseWindow()
