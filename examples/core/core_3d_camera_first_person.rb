#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

MAX_COLUMNS = 20

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 3d camera first person")

camera = Camera3D.new
camera.position = Vector3.new( 0.0, 2.0, 4.0 )
camera.target   = Vector3.new( 0.0, 2.0, 0.0 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 60.0
camera.projection = CAMERA_PERSPECTIVE

cameraMode = CAMERA_FIRST_PERSON;

heights = Array.new(MAX_COLUMNS) { 0.0 }
positions = Array.new(MAX_COLUMNS) { Vector3.new }
colors = Array.new(MAX_COLUMNS) { Color.new }

MAX_COLUMNS.times do |i|
  heights[i] = GetRandomValue(1, 12).to_f
  positions[i].set(
    GetRandomValue(-15, 15),
    heights[i]/2.0,
    GetRandomValue(-15, 15)
  )
  colors[i].set(
    GetRandomValue(20, 255),
    GetRandomValue(10, 55),
    30,
    255
  )
end

DisableCursor()

SetTargetFPS(60)

plane_position = Vector3.new(   0.0,  0.0,  0.0 )
plane_size     = Vector2.new(  32.0, 32.0 )
cube1_position = Vector3.new( -16.0,  2.5,  0.0 )
cube2_position = Vector3.new(  16.0,  2.5,  0.0 )
cube3_position = Vector3.new(   0.0,  2.5, 16.0 )

until WindowShouldClose()
  if IsKeyPressed(KEY_ONE)
    cameraMode = CAMERA_FREE
    camera.up.set 0.0, 1.0, 0.0
  end

  if IsKeyPressed(KEY_TWO)
    cameraMode = CAMERA_FIRST_PERSON
    camera.up.set 0.0, 1.0, 0.0
  end

  if IsKeyPressed(KEY_THREE)
    cameraMode = CAMERA_THIRD_PERSON
    camera.up.set 0.0, 1.0, 0.0
  end

  if IsKeyPressed(KEY_FOUR)
    cameraMode = CAMERA_ORBITAL
    camera.up.set 0.0, 1.0, 0.0
  end

  if IsKeyPressed(KEY_P)
    if camera.projection == CAMERA_PERSPECTIVE
      cameraMode = CAMERA_THIRD_PERSON
      camera.position.set 0.0, 2.0, -100.0
      camera.target.set   0.0, 2.0, 0.0
      camera.up.set       0.0, 1.0, 0.0
      camera.projection = CAMERA_ORTHOGRAPHIC
      camera.fovy = 20.0
      CameraYaw(camera, -135*DEG2RAD, true)
      CameraPitch(camera, -45*DEG2RAD, true, true, false)

    elsif camera.projection == CAMERA_ORTHOGRAPHIC
      cameraMode = CAMERA_THIRD_PERSON;
      camera.position.set 0.0, 2.0, 10.0
      camera.target.set   0.0, 2.0, 0.0
      camera.up.set       0.0, 1.0, 0.0
      camera.projection = CAMERA_PERSPECTIVE
      camera.fovy = 60.0
    end
  end

  UpdateCamera(camera, cameraMode)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do

      DrawPlane(plane_position, plane_size, LIGHTGRAY)
      DrawCube(cube1_position, 1.0, 5.0, 32.0, BLUE)
      DrawCube(cube2_position, 1.0, 5.0, 32.0, LIME)
      DrawCube(cube3_position, 32.0, 5.0, 1.0, GOLD)

      MAX_COLUMNS.times do |i|
        DrawCube(positions[i], 2.0, heights[i], 2.0, colors[i])
        DrawCubeWires(positions[i], 2.0, heights[i], 2.0, MAROON)
      end

      if cameraMode == CAMERA_THIRD_PERSON
        DrawCube(camera.target, 0.5, 0.5, 0.5, PURPLE)
        DrawCubeWires(camera.target, 0.5, 0.5, 0.5, DARKPURPLE)
      end
    end

    DrawRectangle(5, 5, 330, 100, Fade(SKYBLUE, 0.5))
    DrawRectangleLines(5, 5, 330, 100, BLUE)

    DrawText("Camera controls:", 15, 15, 10, BLACK)
    DrawText("- Move keys: W, A, S, D, Space, Left-Ctrl", 15, 30, 10, BLACK)
    DrawText("- Look around: arrow keys or mouse", 15, 45, 10, BLACK)
    DrawText("- Camera mode keys: 1, 2, 3, 4", 15, 60, 10, BLACK)
    DrawText("- Zoom keys: num-plus, num-minus or mouse scroll", 15, 75, 10, BLACK)
    DrawText("- Camera projection key: P", 15, 90, 10, BLACK)

    DrawRectangle(600, 5, 195, 100, Fade(SKYBLUE, 0.5))
    DrawRectangleLines(600, 5, 195, 100, BLUE)

    DrawText("Camera status:", 610, 15, 10, BLACK)
    DrawText("- Mode: %s" % case cameraMode
                            when CAMERA_FREE then "FREE"
                            when CAMERA_FIRST_PERSON then "FIRST_PERSON"
                            when CAMERA_THIRD_PERSON then "THIRD_PERSON"
                            when CAMERA_ORBITAL then "ORBITAL"
                            else "CUSTOM"
                            end, 610, 30, 10, BLACK)

    DrawText("- Projection: %s" % case camera.projection
                                  when CAMERA_PERSPECTIVE  then "PERSPECTIVE"
                                  when CAMERA_ORTHOGRAPHIC then "ORTHOGRAPHIC"
                                  else "CUSTOM"
                                  end, 610, 45, 10, BLACK)

    DrawText("- Position: (%06.3f, %06.3f, %06.3f)" % [ camera.position.x,
                                                        camera.position.y,
                                                        camera.position.z ],
             610, 60, 10, BLACK)

    DrawText("- Target: (%06.3f, %06.3f, %06.3f)" % [ camera.target.x,
                                                      camera.target.y,
                                                      camera.target.z ],
             610, 75, 10, BLACK)

    DrawText("- Up: (%06.3f, %06.3f, %06.3f)" % [ camera.up.x,
                                                  camera.up.y,
                                                  camera.up.z ],
             610, 90, 10, BLACK)
  end
end

CloseWindow()
