#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - dashed line")

# Line Properties
lineStartPosition = Vector2.new( 20.0, 50.0 )
lineEndPosition = Vector2.new( 780.0, 400.0 )
dashLength = 25.0
blankLength = 15.0

# Color selection
lineColors = [ RED, ORANGE, GOLD, GREEN, BLUE, VIOLET, PINK, BLACK ]
colorIndex = 0

SetTargetFPS(60)

until WindowShouldClose()
  lineEndPosition = GetMousePosition()  # Line endpoint follows the mouse

  # Change Dash Length (UP/DOWN arrows)
  dashLength += 1.0 if IsKeyDown(KEY_UP)
  dashLength -= 1.0 if IsKeyDown(KEY_DOWN) && dashLength > 1.0

  # Change Space Length (LEFT/RIGHT arrows)
  blankLength += 1.0 if IsKeyDown(KEY_RIGHT)
  blankLength -= 1.0 if IsKeyDown(KEY_LEFT) && blankLength > 1.0

  # Cycle through colors ('C' key)
  if IsKeyPressed(KEY_C)
    colorIndex = (colorIndex + 1) % lineColors.length
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw the dashed line with the current properties
    DrawLineDashed(lineStartPosition, lineEndPosition, dashLength.to_i, blankLength.to_i, lineColors[colorIndex])

    # Draw UI and Instructions
    DrawRectangle(5, 5, 265, 95, Fade(SKYBLUE, 0.5))
    DrawRectangleLines(5, 5, 265, 95, BLUE)

    DrawText("CONTROLS:", 15, 15, 10, BLACK)
    DrawText("UP/DOWN: Change Dash Length", 15, 35, 10, BLACK)
    DrawText("LEFT/RIGHT: Change Space Length", 15, 55, 10, BLACK)
    DrawText("C: Cycle Color", 15, 75, 10, BLACK)

    DrawText("Dash: %.0f | Space: %.0f" % [dashLength, blankLength], 15, 115, 10, DARKGRAY)

    DrawFPS(screenWidth - 80, 10)
  end
end

CloseWindow()
