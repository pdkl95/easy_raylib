#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [] example - ")

texture = LoadTexture(File.join(RESOURCES_DIR, "space.png"))

shader = LoadShader(0, File.join(SHADER_DIR, "wave.fs"))

secondsLoc = GetShaderLocation(shader, "seconds")
freqXLoc = GetShaderLocation(shader, "freqX")
freqYLoc = GetShaderLocation(shader, "freqY")
ampXLoc = GetShaderLocation(shader, "ampX")
ampYLoc = GetShaderLocation(shader, "ampY")
speedXLoc = GetShaderLocation(shader, "speedX")
speedYLoc = GetShaderLocation(shader, "speedY")

# Shader uniform values that can be updated at any time
freqX = 25.0
freqY = 25.0
ampX = 5.0
ampY = 5.0
speedX = 8.0
speedY = 8.0

screenSize = [ GetScreenWidth(), GetScreenHeight() ]
SetShaderValue(shader, GetShaderLocation(shader, "size"), screenSize, SHADER_UNIFORM_VEC2)
SetShaderValue(shader, freqXLoc, freqX, SHADER_UNIFORM_FLOAT)
SetShaderValue(shader, freqYLoc, freqY, SHADER_UNIFORM_FLOAT)
SetShaderValue(shader, ampXLoc, ampX, SHADER_UNIFORM_FLOAT)
SetShaderValue(shader, ampYLoc, ampY, SHADER_UNIFORM_FLOAT)
SetShaderValue(shader, speedXLoc, speedX, SHADER_UNIFORM_FLOAT)
SetShaderValue(shader, speedYLoc, speedY, SHADER_UNIFORM_FLOAT)

seconds = 0.0

SetTargetFPS(60)

until WindowShouldClose()
  seconds += GetFrameTime()

  SetShaderValue(shader, secondsLoc, seconds, SHADER_UNIFORM_FLOAT)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shader) do

      DrawTexture(texture, 0, 0, WHITE)
      DrawTexture(texture, texture.width, 0, WHITE)
    end
  end
end

UnloadShader(shader)
UnloadTexture(texture)

CloseWindow()
