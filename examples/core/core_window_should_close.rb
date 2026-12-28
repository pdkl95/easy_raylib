#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - window should close")

SetExitKey(KEY_NULL)

exitWindowRequested = false
exitWindow = false

SetTargetFPS(60)

until exitWindow
  if WindowShouldClose() || IsKeyPressed(KEY_ESCAPE)
    exitWindowRequested = true
  end

  if exitWindowRequested
    # A request for close window has been issued, we can save data before closing
    # or just show a message asking for confirmation

    if IsKeyPressed(KEY_Y)
      exitWindow = true
    elsif IsKeyPressed(KEY_N)
      exitWindowRequested = false
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)
    if exitWindowRequested
      DrawRectangle(0, 100, screenWidth, 200, BLACK)
      DrawText("Are you sure you want to exit program? [Y/N]", 40, 180, 30, WHITE)
    else
      DrawText("Try to close the window to get confirmation message!", 120, 200, 20, LIGHTGRAY)
    end
  end
end

CloseWindow()
