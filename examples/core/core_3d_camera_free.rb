#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 3d camera free")

camera = Camera3D.new
camera.position   = Vector3.new 10.0, 10.0, 10.0
camera.target     = Vector3.new  0.0,  0.0,  0.0
camera.up         = Vector3.new  0.0,  1.0,  0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

cubePosition = Vector3.zero

DisableCursor()

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FREE)

  if IsKeyPressed(KEY_Z)
    camera.target.set( 0.0, 0.0, 0.0 )
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawCube(cubePosition, 2.0, 2.0, 2.0, RED)
      DrawCubeWires(cubePosition, 2.0, 2.0, 2.0, MAROON)

      DrawGrid(10, 1.0)
    end

    DrawRectangle( 10, 10, 320, 93, Fade(SKYBLUE, 0.5))
    DrawRectangleLines( 10, 10, 320, 93, BLUE)

    DrawText("Free camera default controls:", 20, 20, 10, BLACK)
    DrawText("- Mouse Wheel to Zoom in-out", 40, 40, 10, DARKGRAY)
    DrawText("- Mouse Wheel Pressed to Pan", 40, 60, 10, DARKGRAY)
    DrawText("- Z to zoom to (0, 0, 0)", 40, 80, 10, DARKGRAY)
  end
end

CloseWindow()
