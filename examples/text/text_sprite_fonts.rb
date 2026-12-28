#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - sprite fonts")

# NOTE: Textures MUST be loaded after Window initialization (OpenGL context is required)
fonts = [
  LoadFont(File.join(RESOURCES_DIR, "sprite_fonts/alagard.png")),
  LoadFont(File.join(RESOURCES_DIR, "sprite_fonts/pixelplay.png")),
  LoadFont(File.join(RESOURCES_DIR, "sprite_fonts/mecha.png")),
  LoadFont(File.join(RESOURCES_DIR, "sprite_fonts/setback.png")),
  LoadFont(File.join(RESOURCES_DIR, "sprite_fonts/romulus.png")),
  LoadFont(File.join(RESOURCES_DIR, "sprite_fonts/pixantiqua.png")),
  LoadFont(File.join(RESOURCES_DIR, "sprite_fonts/alpha_beta.png")),
  LoadFont(File.join(RESOURCES_DIR, "sprite_fonts/jupiter_crash.png"))
]

messages = [
  "ALAGARD FONT designed by Hewett Tsoi",
  "PIXELPLAY FONT designed by Aleksander Shevchuk",
  "MECHA FONT designed by Captain Falcon",
  "SETBACK FONT designed by Brian Kent (AEnigma)",
  "ROMULUS FONT designed by Hewett Tsoi",
  "PIXANTIQUA FONT designed by Gerhard Grossmann",
  "ALPHA_BETA FONT designed by Brian Kent (AEnigma)",
  "JUPITER_CRASH FONT designed by Brian Kent (AEnigma)"
]

spacings = [ 2, 4, 8, 4, 3, 4, 4, 1 ]

positions = Array.new(fonts.length) do |i|
  Vector2.new(
    screenWidth/2.0 - MeasureTextEx(fonts[i], messages[i], fonts[i].baseSize*2.0, spacings[i]).x/2.0,
    60.0 + fonts[i].baseSize + 45.0*i
  )
end

# Small Y position corrections
positions[3].y += 8
positions[4].y += 2
positions[7].y -= 8

colors = [ MAROON, ORANGE, DARKGREEN, DARKBLUE, DARKPURPLE, LIME, GOLD, RED ]

SetTargetFPS(60)

until WindowShouldClose()


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("free sprite fonts included with raylib", 220, 20, 20, DARKGRAY)
    DrawLine(220, 50, 600, 50, DARKGRAY)

    fonts.each.with_index do |font,i|
      DrawTextEx(font, messages[i], positions[i], fonts[i].baseSize*2.0, spacings[i], colors[i])
    end
  end
end

fonts.each do |font|
  UnloadFont(font)
end

CloseWindow()
