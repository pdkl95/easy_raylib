#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - blend modes")

bgImage = LoadImage(File.join(RESOURCES_DIR, "cyberpunk_street_background.png"))
bgTexture = LoadTextureFromImage(bgImage)

fgImage = LoadImage(File.join(RESOURCES_DIR, "cyberpunk_street_foreground.png"))
fgTexture = LoadTextureFromImage(fgImage)

UnloadImage(bgImage)
UnloadImage(fgImage)

blendCountMax = 4
blendMode = 0

SetTargetFPS(60)

while (!WindowShouldClose())
  if IsKeyPressed(KEY_SPACE)
    if blendMode >= (blendCountMax - 1)
      blendMode = 0
    else
      blendMode += 1
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTexture(bgTexture, screenWidth/2 - bgTexture.width/2, screenHeight/2 - bgTexture.height/2, WHITE)

    BeginBlendMode(blendMode) do
      DrawTexture(fgTexture, screenWidth/2 - fgTexture.width/2, screenHeight/2 - fgTexture.height/2, WHITE)
    end

    DrawText("Press SPACE to change blend modes.", 310, 350, 10, GRAY)

    case blendMode
    when BLEND_ALPHA      then DrawText("Current: BLEND_ALPHA",      (screenWidth/2) - 60, 370, 10, GRAY)
    when BLEND_ADDITIVE   then DrawText("Current: BLEND_ADDITIVE",   (screenWidth/2) - 60, 370, 10, GRAY)
    when BLEND_MULTIPLIED then DrawText("Current: BLEND_MULTIPLIED", (screenWidth/2) - 60, 370, 10, GRAY)
    when BLEND_ADD_COLORS then DrawText("Current: BLEND_ADD_COLORS", (screenWidth/2) - 60, 370, 10, GRAY)
    end

    DrawText("(c) Cyberpunk Street Environment by Luis Zuno (@ansimuz)",
             screenWidth - 330, screenHeight - 20, 10, GRAY)
  end
end

UnloadTexture(fgTexture)
UnloadTexture(bgTexture)

CloseWindow()

