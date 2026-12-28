#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - multi sample2d")

imRed = GenImageColor(800, 450, Color.new( 255, 0, 0, 255 ))
texRed = LoadTextureFromImage(imRed)
UnloadImage(imRed)

imBlue = GenImageColor(800, 450, Color.new( 0, 0, 255, 255 ))
texBlue = LoadTextureFromImage(imBlue)
UnloadImage(imBlue)

shader = LoadShader(0, File.join(SHADER_DIR, "color_mix.fs"))

# Get an additional sampler2D location to be enabled on drawing
texBlueLoc = GetShaderLocation(shader, "texture1")

# Get shader uniform for divider
dividerLoc = GetShaderLocation(shader, "divider")
dividerValue = 0.5

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyDown(KEY_RIGHT)
    dividerValue += 0.01
  elsif IsKeyDown(KEY_LEFT)
    dividerValue -= 0.01
  end

  if dividerValue < 0.0
    dividerValue = 0.0
  elsif dividerValue > 1.0
    dividerValue = 1.0
  end

  SetShaderValue(shader, dividerLoc, dividerValue, SHADER_UNIFORM_FLOAT)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shader) do
      # WARNING: Additional textures (sampler2D) are enabled for ALL draw calls in the batch,
      # but EndShaderMode() forces batch drawing and resets active textures, this way
      # other textures (sampler2D) can be activated on consequent drawings (if required)
      # The downside of this approach is that SetShaderValue() must be called inside the loop,
      # to be set again after every EndShaderMode() reset
      SetShaderValueTexture(shader, texBlueLoc, texBlue)

      # We are drawing texRed using default [sampler2D texture0] but
      # an additional texture units is enabled for texBlue [sampler2D texture1]
      DrawTexture(texRed, 0, 0, WHITE)

    end  # Texture sampler2D is reseted, needs to be set again for next frame

    DrawText("Use KEY_LEFT/KEY_RIGHT to move texture mixing in shader!", 80, GetScreenHeight() - 40, 20, RAYWHITE)
  end
end

UnloadShader(shader)
UnloadTexture(texRed)
UnloadTexture(texBlue)

CloseWindow()
