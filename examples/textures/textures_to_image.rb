#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - to image")

image = LoadImage(File.join(RESOURCES_DIR, "raylib_logo.png"))  # Load image data into CPU memory (RAM)
texture = LoadTextureFromImage(image)          # Image converted to texture, GPU memory (RAM -> VRAM)
UnloadImage(image)                             # Unload image data from CPU memory (RAM)

image = LoadImageFromTexture(texture)          # Load image from GPU texture (VRAM -> RAM)
UnloadTexture(texture)                         # Unload texture from GPU memory (VRAM)

texture = LoadTextureFromImage(image)          # Recreate texture from retrieved image data (RAM -> VRAM)
UnloadImage(image)                             # Unload retrieved image data from CPU memory (RAM)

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
