#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 3d picking")

camera = Camera3D.new
camera.position   = Vector3.new 10.0, 10.0, 10.0
camera.target     = Vector3.new  0.0,  0.0,  0.0
camera.up         = Vector3.new  0.0,  1.0,  0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

cubePosition = Vector3.new( 0.0, 1.0, 0.0 )
cubeSize = Vector3.new( 2.0, 2.0, 2.0 )

ray = Ray.new
collision = RayCollision.new

SetTargetFPS(60)

bb = BoundingBox.new

until WindowShouldClose()
  
  if IsCursorHidden()
    UpdateCamera(camera, CAMERA_FIRST_PERSON)
  end

  # Toggle camera controls
  if IsMouseButtonPressed(MOUSE_BUTTON_RIGHT)
    if IsCursorHidden()
      EnableCursor()
    else
      DisableCursor()
    end
  end

  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    if !collision.hit
      ray.copy GetScreenToWorldRay(GetMousePosition(), camera)

      # Check collision between ray and box
      bb.min.set(
        cubePosition.x - cubeSize.x/2,
        cubePosition.y - cubeSize.y/2,
        cubePosition.z - cubeSize.z/2
      )
      bb.max.set(
        cubePosition.x + cubeSize.x/2,
        cubePosition.y + cubeSize.y/2,
        cubePosition.z + cubeSize.z/2
      )
      collision.copy GetRayCollisionBox(ray, bb)
    else
      collision.hit = false
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      if collision.hit
        DrawCube(cubePosition, cubeSize.x, cubeSize.y, cubeSize.z, RED)
        DrawCubeWires(cubePosition, cubeSize.x, cubeSize.y, cubeSize.z, MAROON)

        DrawCubeWires(cubePosition, cubeSize.x + 0.2, cubeSize.y + 0.2, cubeSize.z + 0.2, GREEN)
      else
        DrawCube(cubePosition, cubeSize.x, cubeSize.y, cubeSize.z, GRAY)
        DrawCubeWires(cubePosition, cubeSize.x, cubeSize.y, cubeSize.z, DARKGRAY)
      end

      DrawRay(ray, MAROON)
      DrawGrid(10, 1.0)      
    end

    DrawText("Try clicking on the box with your mouse!", 240, 10, 20, DARKGRAY)

    if collision.hit
      DrawText("BOX SELECTED", (screenWidth - MeasureText("BOX SELECTED", 30))/2, (screenHeight*0.1).to_i, 30, GREEN)
    end

    DrawText("Right click mouse to toggle camera controls", 10, 430, 10, GRAY)

    DrawFPS(10, 10)
  end
end

CloseWindow()
