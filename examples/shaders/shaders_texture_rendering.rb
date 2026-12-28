#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - texture rendering")

shader = LoadShader(0, File.join(SHADER_DIR, ".fs"))

imBlank = GenImageColor(1024, 1024, BLANK)
texture = LoadTextureFromImage(imBlank);  # Load blank texture to fill on shader
UnloadImage(imBlank)

# NOTE: Using GLSL 330 shader version, on OpenGL ES 2.0 use GLSL 100 shader version
shader = LoadShader(0, File.join(SHADER_DIR, "cubes_panning.fs"))

time = 0.0
timeLoc = GetShaderLocation(shader, "uTime")
SetShaderValue(shader, timeLoc, time, SHADER_UNIFORM_FLOAT)

SetTargetFPS(60)

until WindowShouldClose()
  time = GetTime().to_f
  SetShaderValue(shader, timeLoc, time, SHADER_UNIFORM_FLOAT)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shader) do   # Enable our custom shader for next shapes/textures drawings
      DrawTexture(texture, 0, 0, WHITE)  # Drawing BLANK texture, all rendering magic happens on shader
    end   # Disable our custom shader, return to default shader

    DrawText("BACKGROUND is PAINTED and ANIMATED on SHADER!", 10, 10, 20, MAROON)
  end
end

UnloadShader(shader)
UnloadTexture(texture);

CloseWindow()
