#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end


RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

MAX_PALETTES       = 3
COLORS_PER_PALETTE = 8
VALUES_PER_COLOR   = 3

palettes = [
  [ # 3-BIT RGB
    0, 0, 0,
    255, 0, 0,
    0, 255, 0,
    0, 0, 255,
    0, 255, 255,
    255, 0, 255,
    255, 255, 0,
    255, 255, 255 ],
  [ # AMMO-8 (GameBoy-like)
    4, 12, 6,
    17, 35, 24,
    30, 58, 41,
    48, 93, 66,
    77, 128, 97,
    137, 162, 87,
    190, 220, 127,
    238, 255, 204 ],
  [ # RKBV (2-strip film) 
    21, 25, 26,
    138, 76, 88,
    217, 98, 117,
    230, 184, 193,
    69, 107, 115,
    75, 151, 166,
    165, 189, 194,
    255, 245, 247 ]
]

paletteText = [
  "3-BIT RGB",
  "AMMO-8 (GameBoy-like)",
  "RKBV (2-strip film)"
]

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_WINDOW_RESIZABLE)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - palette switch");

shader = LoadShader(nil, File.join(SHADER_DIR, "palette_switch.fs"))
raise "error loading shader" unless IsShaderValid(shader)

paletteLoc = GetShaderLocation(shader, "palette")

currentPalette = 0
lineHeight = screenHeight / COLORS_PER_PALETTE

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyPressed(KEY_RIGHT)
    currentPalette += 1
  elsif IsKeyPressed(KEY_LEFT)
    currentPalette -= 1
  end

  if currentPalette >= MAX_PALETTES
    currentPalette = 0
  elsif currentPalette < 0
    currentPalette = MAX_PALETTES - 1
  end

  SetShaderValueV(shader,
                  paletteLoc,
                  palettes[currentPalette],
                  SHADER_UNIFORM_IVEC3,
                  COLORS_PER_PALETTE)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shader) do
      COLORS_PER_PALETTE.times do |i|
        DrawRectangle(0,
                      lineHeight * i,
                      GetScreenWidth(),
                      lineHeight,
                      Color.new( i, i, i, 255 ))
      end
    end

    DrawText("< >", 10, 10, 30, DARKBLUE)
    DrawText("CURRENT PALETTE:", 60, 15, 20, RAYWHITE)
    DrawText(paletteText[currentPalette], 300, 15, 20, RED)

    DrawFPS(700, 15)
  end
end

UnloadShader(shader)
CloseWindow()

