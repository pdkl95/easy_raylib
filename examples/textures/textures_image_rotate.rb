#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - image rotate")

image45    = LoadImage(File.join(RESOURCES_DIR, "raylib_logo.png"))
image90    = LoadImage(File.join(RESOURCES_DIR, "raylib_logo.png"))
imageNeg90 = LoadImage(File.join(RESOURCES_DIR, "raylib_logo.png"))

ImageRotate(image45, 45)
ImageRotate(image90, 90)
ImageRotate(imageNeg90, -90)

textures = [
  LoadTextureFromImage(image45),
  LoadTextureFromImage(image90),
  LoadTextureFromImage(imageNeg90)
]

currentTexture = 0

SetTargetFPS(60)

until WindowShouldClose()
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT) || IsKeyPressed(KEY_RIGHT)
    currentTexture = (currentTexture + 1) % textures.length  # Cycle between the textures
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTexture(textures[currentTexture], screenWidth/2 - textures[currentTexture].width/2, screenHeight/2 - textures[currentTexture].height/2, WHITE)

    DrawText("Press LEFT MOUSE BUTTON to rotate the image clockwise", 250, 420, 10, DARKGRAY)
  end
end

CloseWindow()
