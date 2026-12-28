#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - image loading")

image = LoadImage(File.join(RESOURCES_DIR, "raylib_logo.png"))     # Loaded in CPU memory (RAM)
texture = LoadTextureFromImage(image)    # Image converted to texture, GPU memory (VRAM)
UnloadImage(image)   # Once image has been converted to texture and uploaded to VRAM, it can be unloaded from RAM

SetTargetFPS(60)

until WindowShouldClose()
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTexture(texture, screenWidth/2 - texture.width/2, screenHeight/2 - texture.height/2, WHITE)

    DrawText("this IS a texture loaded from an image!", 300, 370, 10, GRAY)
  end
end

UnloadTexture(texture)

CloseWindow()
