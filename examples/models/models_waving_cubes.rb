#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - waving cubes");

camera = Camera3D.new
camera.position   = Vector3.new 30.0, 20.0, 30.0
camera.target     = Vector3.new  0.0,  0.0,  0.0
camera.up         = Vector3.new  0.0,  1.0,  0.0
camera.fovy       = 70.0
camera.projection = CAMERA_PERSPECTIVE

numBlocks = 15

SetTargetFPS(60)

position = Vector3.zero
rotationAxis = Vector3.new( 0.5, 1.0, 0.9 )
scale = Vector3.one

blockRange = 0..numBlocks

cubePos = Vector3.new

until WindowShouldClose()
  time = GetTime()

  scale = (2.0 + Math.sin(time)) * 0.7

  cameraTime = time * 0.3
  camera.position.x = Math.cos(cameraTime) * 40.0
  camera.position.z = Math.sin(cameraTime) * 40.0

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      blockRange.each do |x|
        DrawGrid(10, 5.0)

        blockRange.each do |y|
          blockRange.each do |z|
            blockScale = (x + y + z) / 30.0
            scatter = Math.sin((blockScale * 20.0) + (time * 4.0))

            cubePos.x = (x - numBlocks.to_f/2.0) * (scale * 3.0) + scatter
            cubePos.y = (y - numBlocks.to_f/2.0) * (scale * 2.0) + scatter
            cubePos.z = (z - numBlocks.to_f/2.0) * (scale * 3.0) + scatter

            cubeColor = ColorFromHSV((((x + y + z)*18)%360), 0.75, 0.9)

            cubeSize = (2.4 - scale) * blockScale

            DrawCube(cubePos, cubeSize, cubeSize, cubeSize, cubeColor)
          end
        end
      end
    end

    DrawFPS(10, 10)
  end
end

CloseWindow()

