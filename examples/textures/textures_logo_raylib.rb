#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - logo raylib")

# NOTE: Textures MUST be loaded after Window initialization (OpenGL context is required)
texture = LoadTexture(File.join(RESOURCES_DIR, "raylib_logo.png"))   # Texture loading

SetTargetFPS(60)

until WindowShouldClose()
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTexture(texture, screenWidth/2 - texture.width/2, screenHeight/2 - texture.height/2, WHITE)

    DrawText("this IS a texture!", 360, 370, 10, GRAY)
  end
end

UnloadTexture(texture)

CloseWindow()
