#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - directional billboard")

camera = Camera3D.new
camera.position   = Vector3.new  2.0, 1.0, 2.0
camera.target     = Vector3.new  0.0, 0.5, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load billboard texture
skillbot = LoadTexture(File.join(RESOURCES_DIR, "skillbot.png"))

# Timer to update animation
anim_timer = 0.0
# Animation frame
anim = 0

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Update timer with delta time
  anim_timer += GetFrameTime()

  # Update frame index after a certain amount of time (half a second)
  if anim_timer > 0.5
    anim_timer = 0.0
    anim += 1
  end

  # Reset frame index to zero on overflow
  if anim >= 4
    anim = 0
  end

  # Find the current direction frame based on the camera position to the billboard object
  dir = (((Vector2Angle(Vector2.new( 2.0, 0.0 ), Vector2.new( camera.position.x, camera.position.z ))/Math::PI)*4.0) + 0.25).floor.to_f

  # Correct frame index if angle is negative
  if dir < 0.0
    dir = 8.0 - dir.to_i.abs.to_f
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawGrid(10, 1.0)

      # Draw billboard pointing straight up to the sky, rotated relative to the camera and offset from the bottom
      DrawBillboardPro(camera, skillbot, Rectangle.new( 0.0 + (anim*24.0), 0.0 + (dir*24.0), 24.0, 24.0 ), Vector3.zero, Vector3.new( 0.0, 1.0, 0.0 ), Vector2.one, Vector2.new( 0.5, 0.0 ), 0, WHITE)
    end

    # Render various variables for reference
    DrawText("animation: %d" % anim, 10, 10, 20, DARKGRAY)
    DrawText("direction frame: %.0f" % dir, 10, 40, 20, DARKGRAY)
  end
end

UnloadTexture(skillbot)

CloseWindow()
