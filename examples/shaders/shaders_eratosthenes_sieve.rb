#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - eratosthenes sievw")

target = LoadRenderTexture(screenWidth, screenHeight)

shader = LoadShader(0, File.join(SHADER_DIR, "eratosthenes.fs"))

SetTargetFPS(60)

vec2zero = Vector2.new( 0.0, 0.0 )

until WindowShouldClose()

  BeginTextureMode(target) do   # Enable drawing to texture
    ClearBackground(BLACK)      # Clear the render texture

    # Draw a rectangle in shader mode to be used as shader canvas
    # NOTE: Rectangle uses font white character texture coordinates,
    # so shader can not be applied here directly because input vertexTexCoord
    # do not represent full screen coordinates (space where want to apply shader)
    DrawRectangle(0, 0, GetScreenWidth(), GetScreenHeight(), BLACK)
  end               # End drawing to texture (now we have a blank texture available for the shader)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shader) do
      # NOTE: Render texture must be y-flipped due to default OpenGL coordinates (left-bottom)
      DrawTextureRec(target.texture,
                     Rectangle.new( 0, 0, target.texture.width, -target.texture.height ),
                     vec2zero,
                     WHITE)
    end
  end
end

UnloadShader(shader)
UnloadRenderTexture(target)

CloseWindow()
