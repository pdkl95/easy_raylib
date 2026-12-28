#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - background scrolling")

# NOTE: Be careful, background width must be equal or bigger than screen width
# if not, texture should be draw more than two times for scrolling effect
background = LoadTexture(File.join(RESOURCES_DIR, "cyberpunk_street_background.png"))
midground  = LoadTexture(File.join(RESOURCES_DIR, "cyberpunk_street_midground.png"))
foreground = LoadTexture(File.join(RESOURCES_DIR, "cyberpunk_street_foreground.png"))

scrollingBack = 0.0
scrollingMid  = 0.0
scrollingFore = 0.0

SetTargetFPS(60)

bgcolor = GetColor(0x052c46ff)

until WindowShouldClose()
  scrollingBack -= 0.1
  scrollingMid  -= 0.5
  scrollingFore -= 1.0

  # NOTE: Texture is scaled twice its size, so it sould be considered on scrolling
  scrollingBack = 0 if scrollingBack <= -background.width * 2
  scrollingMid  = 0 if scrollingMid  <=  -midground.width * 2
  scrollingFore = 0 if scrollingFore <= -foreground.width * 2

  BeginDrawing() do
    ClearBackground(bgcolor)

    # Draw background image twice
    # NOTE: Texture is scaled twice its size
    DrawTextureEx(background, Vector2.new( scrollingBack, 20 ), 0.0, 2.0, WHITE)
    DrawTextureEx(background, Vector2.new( background.width * 2 + scrollingBack, 20 ), 0.0, 2.0, WHITE)

    # Draw midground image twice
    DrawTextureEx(midground, Vector2.new( scrollingMid, 20 ), 0.0, 2.0, WHITE)
    DrawTextureEx(midground, Vector2.new( midground.width * 2 + scrollingMid, 20 ), 0.0, 2.0, WHITE)

    # Draw foreground image twice
    DrawTextureEx(foreground, Vector2.new( scrollingFore, 70 ), 0.0, 2.0, WHITE)
    DrawTextureEx(foreground, Vector2.new( foreground.width * 2 + scrollingFore, 70 ), 0.0, 2.0, WHITE)

    DrawText("BACKGROUND SCROLLING & PARALLAX", 10, 10, 20, RED)
    DrawText("(c) Cyberpunk Street Environment by Luis Zuno (@ansimuz)", screenWidth - 330, screenHeight - 20, 10, RAYWHITE)
  end
end

UnloadTexture(background)
UnloadTexture(midground)
UnloadTexture(foreground)

CloseWindow()
