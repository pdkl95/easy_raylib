#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - logo raylib")


SetTargetFPS(60)

until WindowShouldClose()
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawRectangle(screenWidth/2 - 128, screenHeight/2 - 128, 256, 256, BLACK)
    DrawRectangle(screenWidth/2 - 112, screenHeight/2 - 112, 224, 224, RAYWHITE)
    DrawText("raylib", screenWidth/2 - 44, screenHeight/2 + 48, 50, BLACK)

    DrawText("this is NOT a texture!", 350, 370, 10, GRAY)
  end
end

CloseWindow()
