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


fudesumi = LoadTexture(File.join(RESOURCES_DIR, "fudesumi.png"))

# Load shader to be used on some parts drawing
# NOTE 1: Using GLSL 330 shader version, on OpenGL ES 2.0 use GLSL 100 shader version
# NOTE 2: Defining 0 (NULL) for vertex shader forces usage of internal default vertex shader
shader = LoadShader(0, File.join(SHADER_DIR, "grayscale.fs"))

SetTargetFPS(60)

until WindowShouldClose()


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Start drawing with default shader

    DrawText("USING DEFAULT SHADER", 20, 40, 10, RED)

    DrawCircle(80, 120, 35, DARKBLUE)
    DrawCircleGradient(Vector2.new( 80.0, 220.0 ), 60, GREEN, SKYBLUE)
    DrawCircleLines(80, 340, 80, DARKBLUE)

    # Activate our custom shader to be applied on next shapes/textures drawings
    BeginShaderMode(shader) do
      DrawText("USING CUSTOM SHADER", 190, 40, 10, RED)

      DrawRectangle(250 - 60, 90, 120, 60, RED)
      DrawRectangleGradientH(250 - 90, 170, 180, 130, MAROON, GOLD)
      DrawRectangleLines(250 - 40, 320, 80, 60, ORANGE)

      # Activate our default shader for next drawings
    end

    DrawText("USING DEFAULT SHADER", 370, 40, 10, RED)

    DrawTriangle(Vector2.new(430, 80),
                 Vector2.new(430 - 60, 150),
                 Vector2.new(430 + 60, 150), VIOLET)

    DrawTriangleLines(Vector2.new(430, 160),
                      Vector2.new(430 - 20, 230),
                      Vector2.new(430 + 20, 230), DARKBLUE)

    DrawPoly(Vector2.new(430, 320), 6, 80, 0, BROWN)

    # Activate our custom shader to be applied on next shapes/textures drawings
    BeginShaderMode(shader) do
      DrawTexture(fudesumi, 500, -30, WHITE)    # Using custom shader

      # Activate our default shader for next drawings
    end

    DrawText("(c) Fudesumi sprite by Eiden Marsal", 380, screenHeight - 20, 10, GRAY)
  end
end

UnloadShader(shader)
UnloadTexture(fudesumi)

CloseWindow()
