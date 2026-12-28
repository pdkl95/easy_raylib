#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - image text")

parrots = LoadImage(File.join(RESOURCES_DIR, "parrots.png"))  # Load image in CPU memory (RAM)

# TTF Font loading with custom generation parameters
font = LoadFontEx(File.join(RESOURCES_DIR, "KAISG.ttf"), 64, [], 0)

# Draw over image using custom font
ImageDrawTextEx(parrots, font, "[Parrots font drawing]", Vector2.new( 20.0, 20.0 ), font.baseSize, 0.0, RED)

texture = LoadTextureFromImage(parrots)  # Image converted to texture, uploaded to GPU memory (VRAM)
UnloadImage(parrots)   # Once image has been converted to texture and uploaded to VRAM, it can be unloaded from RAM

position = Vector2.new( screenWidth.to_f/2 - texture.width.to_f/2,
                        screenHeight.to_f/2 - texture.height.to_f/2 - 20 )

showFont = false

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyDown(KEY_SPACE)
    showFont = true
  else
    showFont = false
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    unless showFont
      # Draw texture with text already drawn inside
      DrawTextureV(texture, position, WHITE)

      # Draw text directly using sprite font
      DrawTextEx(font,
                 "[Parrots font drawing]",
                 Vector2.new( position.x + 20, position.y + 20 + 280 ),
                 font.baseSize,
                 0.0,
                 WHITE)
    else
      DrawTexture(font.texture, screenWidth/2 - font.texture.width/2, 50, BLACK)
    end

    DrawText("PRESS SPACE to SHOW FONT ATLAS USED", 290, 420, 10, DARKGRAY)
  end
end

UnloadTexture(texture)

UnloadFont(font)

CloseWindow()
