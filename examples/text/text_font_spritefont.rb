#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - font spritefont")

msg1 = "THIS IS A custom SPRITE FONT..."
msg2 = "...and this is ANOTHER CUSTOM font..."
msg3 = "...and a THIRD one! GREAT! :D"

# NOTE: Textures/Fonts MUST be loaded after Window initialization (OpenGL context is required)
font1 = LoadFont(File.join(RESOURCES_DIR, "custom_mecha.png"))          # Font loading
font2 = LoadFont(File.join(RESOURCES_DIR, "custom_alagard.png"))        # Font loading
font3 = LoadFont(File.join(RESOURCES_DIR, "custom_jupiter_crash.png"))  # Font loading


fontPosition1 = Vector2.new(
  screenWidth /2.0 - MeasureTextEx(font1, msg1, font1.baseSize.to_f, -3).x/2.0,
  screenHeight/2.0 - font1.baseSize/2.0 - 80.0
)

fontPosition2 = Vector2.new(
  screenWidth /2.0 - MeasureTextEx(font2, msg2, font2.baseSize.to_f, -2.0).x/2.0,
  screenHeight/2.0 - font2.baseSize/2.0 - 10.0
)

fontPosition3 = Vector2.new(
  screenWidth /2.0 - MeasureTextEx(font3, msg3, font3.baseSize.to_f, 2.0).x/2.0,
  screenHeight/2.0 - font3.baseSize/2.0 + 50.0
)

SetTargetFPS(60)

until WindowShouldClose()
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTextEx(font1, msg1, fontPosition1, font1.baseSize, -3, WHITE)
    DrawTextEx(font2, msg2, fontPosition2, font2.baseSize, -2, WHITE)
    DrawTextEx(font3, msg3, fontPosition3, font3.baseSize,  2, WHITE)
  end
end

CloseWindow()
