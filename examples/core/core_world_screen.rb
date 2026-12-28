#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - world screen")

camera = Camera3D.new
camera.position   = Vector3.new  10.0, 10.0, 10.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

cubePosition = Vector3.zero
cubeScreenPosition = Vector2.zero

DisableCursor()

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_THIRD_PERSON)

  # Calculate cube screen space position (with a little offset to be in top)
  cubeScreenPosition = GetWorldToScreen(Vector3.new( cubePosition.x, cubePosition.y + 2.5, cubePosition.z ), camera);

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawCube(cubePosition, 2.0, 2.0, 2.0, RED)
      DrawCubeWires(cubePosition, 2.0, 2.0, 2.0, MAROON)

      DrawGrid(10, 1.0)
    end

    DrawText("Enemy: 100/100", cubeScreenPosition.x.to_i - MeasureText("Enemy: 100/100", 20)/2, cubeScreenPosition.y, 20, BLACK)

    DrawText("Cube position in screen space coordinates: [%i, %i]" % [cubeScreenPosition.x, cubeScreenPosition.y], 10, 10, 20, LIME)
    DrawText("Text 2d should be always on top of the cube", 10, 40, 20, GRAY)
  end
end

CloseWindow()
