#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - input mouse wheel")

boxPositionY = screenHeight/2 - 40
scrollSpeed = 4            # Scrolling speed in pixels

SetTargetFPS(60)

until WindowShouldClose()
  boxPositionY -= GetMouseWheelMove() * scrollSpeed

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawRectangle(screenWidth/2 - 40, boxPositionY, 80, 80, MAROON)

    DrawText("Use mouse wheel to move the cube up and down!", 10, 10, 20, GRAY)
    DrawText("Box position Y: %03i" % boxPositionY, 10, 40, 20, LIGHTGRAY)
  end
end

CloseWindow()
