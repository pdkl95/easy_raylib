#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")


screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - font sdf")

# NOTE: Textures/Fonts MUST be loaded after Window initialization (OpenGL context is required)

msg = "Signed Distance Fields"

# Loading file to memory
fileSize = 0.to_mut
fileData = LoadFileData(File.join(RESOURCES_DIR, "anonymous_pro_bold.ttf"), fileSize)

# Default font generation from TTF font
fontDefault = Font.new
fontDefault.baseSize = 16
fontDefault.glyphCount = 95

# Loading font data from memory data
# Parameters > font size: 16, no glyphs array provided (0), glyphs count: 95 (autogenerate chars array)
count_tmp = fontDefault.glyphCount.to_mut
fontDefault.glyphs = LoadFontData(fileData, 16, 0, 95, FONT_DEFAULT, count_tmp)
fontDefault.glyphCount = count_tmp
# Parameters > glyphs count: 95, font size: 16, glyphs padding in image: 4 px, pack method: 0 (default)
atlas = GenImageFontAtlas(fontDefault, 95, 16, 4, 0)
fontDefault.texture = LoadTextureFromImage(atlas)
UnloadImage(atlas)

# SDF font generation from TTF font
fontSDF = Font.new
fontSDF.baseSize = 16
fontSDF.glyphCount = 95
# Parameters > font size: 16, no glyphs array provided (0), glyphs count: 0 (defaults to 95)
count_tmp = fontSDF.glyphCount.to_mut
fontSDF.glyphs = LoadFontData(fileData, 16, 0, 0, FONT_SDF, count_tmp)
fontSDF.glyphCount = count_tmp
# Parameters > glyphs count: 95, font size: 16, glyphs padding in image: 0 px, pack method: 1 (Skyline algorythm)
atlas = GenImageFontAtlas(fontSDF, 95, 16, 0, 1)
fontSDF.texture = LoadTextureFromImage(atlas)
UnloadImage(atlas)

# easy_raylib NOTE: this is a MOOP
# UnloadFileData wad slready called in LoadFileData after
# the data was wrapped into a ruby Strimg
# (probably better to use File.read and skip this)
UnloadFileData(fileData)

# Load SDF required shader (we use default vertex shader)
shader = LoadShader(0, File.join(SHADER_DIR, "sdf.fs"))
SetTextureFilter(fontSDF.texture, TEXTURE_FILTER_BILINEAR)    # Required for SDF font

fontPosition = Vector2.new( 40, screenHeight/2.0 - 50 )
textSize = Vector2.new( 0.0, 0.0 )
fontSize = 16.0
currentFont = 0            # 0 - fontDefault, 1 - fontSDF

SetTargetFPS(60)

until WindowShouldClose()  
  fontSize += GetMouseWheelMove() * 8.0

  fontSize = 6 if fontSize < 6

  if IsKeyDown(KEY_SPACE)
    currentFont = 1
  else
    currentFont = 0
  end

  if currentFont == 0
    textSize = MeasureTextEx(fontDefault, msg, fontSize, 0)
  else
    textSize = MeasureTextEx(fontSDF, msg, fontSize, 0)
  end

  fontPosition.x = GetScreenWidth().to_f/2.0  - textSize.x / 2.0
  fontPosition.y = GetScreenHeight().to_f/2.0 - textSize.y / 2.0 + 80.0

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if currentFont == 1
      # NOTE: SDF fonts require a custom SDf shader to compute fragment color
      BeginShaderMode(shader);    # Activate SDF font shader
      DrawTextEx(fontSDF, msg, fontPosition, fontSize, 0, BLACK)
      EndShaderMode();            # Activate our default shader for next drawings

      DrawTexture(fontSDF.texture, 10, 10, BLACK)
    else
      DrawTextEx(fontDefault, msg, fontPosition, fontSize, 0, BLACK)
      DrawTexture(fontDefault.texture, 10, 10, BLACK)
    end

    if currentFont == 1
      DrawText("SDF!", 320, 20, 80, RED)
    else
      DrawText("default font", 315, 40, 30, GRAY)
    end

    DrawText("FONT SIZE: 16.0", GetScreenWidth() - 240, 20, 20, DARKGRAY)
    DrawText("RENDER SIZE: %02.02f" % fontSize, GetScreenWidth() - 240, 50, 20, DARKGRAY)
    DrawText("Use MOUSE WHEEL to SCALE TEXT!", GetScreenWidth() - 240, 90, 10, DARKGRAY)

    DrawText("HOLD SPACE to USE SDF FONT VERSION!", 340, GetScreenHeight() - 30, 20, MAROON)
  end
end

UnloadFont(fontDefault)    # Default font unloading
UnloadFont(fontSDF)        # SDF font unloading

UnloadShader(shader)       # Unload SDF shader

CloseWindow()
