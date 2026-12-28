#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - texture outline")

texture = LoadTexture(File.join(RESOURCES_DIR, "fudesumi.png"))

shdrOutline = LoadShader(0, File.join(SHADER_DIR, "outline.fs"))

outlineSize = 2.0
outlineColor = [ 1.0, 0.0, 0.0, 1.0 ]     # Normalized RED color
textureSize = [ texture.width, texture.height ]

# Get shader locations
outlineSizeLoc = GetShaderLocation(shdrOutline, "outlineSize")
outlineColorLoc = GetShaderLocation(shdrOutline, "outlineColor")
textureSizeLoc = GetShaderLocation(shdrOutline, "textureSize")

# Set shader values (they can be changed later)
SetShaderValue(shdrOutline, outlineSizeLoc, outlineSize, SHADER_UNIFORM_FLOAT)
SetShaderValue(shdrOutline, outlineColorLoc, outlineColor, SHADER_UNIFORM_VEC4)
SetShaderValue(shdrOutline, textureSizeLoc, textureSize, SHADER_UNIFORM_VEC2)

SetTargetFPS(60)

until WindowShouldClose()
  outlineSize += GetMouseWheelMove()
  outlineSize = 1.0 if outlineSize < 1.0

  SetShaderValue(shdrOutline, outlineSizeLoc, outlineSize, SHADER_UNIFORM_FLOAT)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shdrOutline) do
      DrawTexture(texture, GetScreenWidth()/2 - texture.width/2, -30, WHITE)
    end

    DrawText("Shader-based\ntexture\noutline", 10, 10, 20, GRAY)
    DrawText("Scroll mouse wheel to\nchange outline size", 10, 72, 20, GRAY)
    DrawText("Outline size: %i px" % outlineSize, 10, 120, 20, MAROON)

    DrawFPS(710, 10)
  end
end

UnloadTexture(texture)
UnloadShader(shdrOutline)

CloseWindow()
