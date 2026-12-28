#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_TOUCH_POINTS = 10

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - input multitouch")

touchPositions = Array.new(MAX_TOUCH_POINTS) { Vector2.new }

SetTargetFPS(60)

until WindowShouldClose()
  tCount = GetTouchPointCount()
  # Clamp touch points available ( set the maximum touch points allowed )
  tCount = MAX_TOUCH_POINTS if tCount > MAX_TOUCH_POINTS
  # Get touch points positions
  tCount.times do |i|
    touchPositions[i] = GetTouchPosition(i)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    tCount.times do |i|
      # Make sure point is not (0, 0) as this means there is no touch for it
      if (touchPositions[i].x > 0) && (touchPositions[i].y > 0)
        # Draw circle and touch index number
        DrawCircleV(touchPositions[i], 34, ORANGE)
        DrawText(i.to_s, touchPositions[i].x - 10, touchPositions[i].y - 70, 40, BLACK)
      end
    end

    DrawText("touch the screen at multiple locations to get multiple balls", 10, 10, 20, DARKGRAY)
  end
end

CloseWindow()
