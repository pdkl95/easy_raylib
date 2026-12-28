#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - font loading")

# Define characters to draw
# NOTE: raylib supports UTF-8 encoding, following list is actually codified as UTF8 internally
msg = "!#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHI\nJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmn\nopqrstuvwxyz{|}~¿ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏÐÑÒÓ\nÔÕÖ×ØÙÚÛÜÝÞßàáâãäåæçèéêëìíîïðñòóôõö÷\nøùúûüýþÿ";

# NOTE: Textures/Fonts MUST be loaded after Window initialization (OpenGL context is required)

# BMFont (AngelCode) : Font data and image atlas have been generated using external program
fontBm = LoadFont(File.join(RESOURCES_DIR, "pixantiqua.fnt")) # Requires "resources/pixantiqua.png"

# TTF font : Font data and atlas are generated directly from TTF
# NOTE: We define a font base size of 32 pixels tall and up-to 250 characters
fontTtf = LoadFontEx(File.join(RESOURCES_DIR, "pixantiqua.ttf"), 32, 0, 250)

SetTargetFPS(60)

position = Vector2.new( 20.0, 100.0 )

until WindowShouldClose()
  useTtf = IsKeyDown(KEY_SPACE)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Hold SPACE to use TTF generated font", 20, 20, 20, LIGHTGRAY)

    if useTtf
      DrawTextEx(fontTtf, msg, position, fontTtf.baseSize, 2, LIME)
      DrawText("Using TTF font generated", 20, GetScreenHeight() - 30, 20, GRAY)
    else
      DrawTextEx(fontBm, msg, position, fontBm.baseSize, 2, MAROON)
      DrawText("Using BMFont (Angelcode) imported", 20, GetScreenHeight() - 30, 20, GRAY)
    end
  end
end

UnloadFont(fontBm)
UnloadFont(fontTtf)

CloseWindow()
