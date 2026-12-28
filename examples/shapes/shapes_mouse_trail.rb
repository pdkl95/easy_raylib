#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

MAX_TRAIL_LENGTH = 30

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - mouse trail")

trailPositions = Array.new(MAX_TRAIL_LENGTH) { Vector2.new }

SetTargetFPS(60)

vec2zero = Vector2.zero

until WindowShouldClose()
  mousePosition = GetMousePosition()

  # Shift all existing positions backward by one slot in the array
  # The last element (the oldest position) is dropped
  (MAX_TRAIL_LENGTH - 1).downto(1) do |i|
    trailPositions[i].copy trailPositions[i - 1]
  end

  # Store the new, current mouse position at the start of the array (Index 0)
  trailPositions[0].copy mousePosition

  BeginDrawing() do
    ClearBackground(BLACK)

    # Draw the trail by looping through the history array
    trailPositions.each.with_index do |trailPosition,i|
      # Ensure we skip drawing if the array hasn't been fully filled on startup
      if (trailPosition.x != 0.0) || (trailPosition.y != 0.0)
        # Calculate relative trail strength (ratio is near 1.0 for new, near 0.0 for old)
        ratio = (MAX_TRAIL_LENGTH - i).to_f / MAX_TRAIL_LENGTH

        # Fade effect: oldest positions are more transparent
        # Fade (color, alpha) - alpha is 0.5 to 1.0 based on ratio
        trailColor = Fade(SKYBLUE, ratio * 0.5 + 0.5)

        # Size effect: oldest positions are smaller
        trailRadius = 15.0 * ratio

        DrawCircleV(trailPosition, trailRadius, trailColor)
      end
    end

    # Draw a distinct white circle for the current mouse position (Index 0)
    DrawCircleV(mousePosition, 15.0, WHITE)

    DrawText("Move the mouse to see the trail effect!", 10, screenHeight - 30, 20, LIGHTGRAY)
  end
end

CloseWindow()
