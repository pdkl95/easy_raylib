#!/usr/bin/env ruby
$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 3d camera mode")

camera = Camera3D.new
camera.position   = Vector3.new  0.0, 10.0, 10.0
camera.target     = Vector3.new  0.0,  0.0,  0.0
camera.up         = Vector3.new  0.0,  1.0,  0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

cubePosition = Vector3.zero

SetTargetFPS(60)

until WindowShouldClose()
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawCube(cubePosition, 2.0, 2.0, 2.0, RED)
      DrawCubeWires(cubePosition, 2.0, 2.0, 2.0, MAROON)

      DrawGrid(10, 1.0)
    end

    DrawText("Welcome to the third dimension!", 10, 40, 20, DARKGRAY)

    DrawFPS(10, 10)
  end
end

CloseWindow()
