#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - billboard rendering")

camera = Camera3D.new
camera.position   = Vector3.new  5.0, 4.0, 5.0
camera.target     = Vector3.new  0.0, 2.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

bill = LoadTexture(File.join(RESOURCES_DIR, "billboard.png"))    # Our billboard texture
billPositionStatic = Vector3.new( 0.0, 2.0, 0.0 )          # Position of static billboard
billPositionRotating = Vector3.new( 1.0, 2.0, 1.0 )        # Position of rotating billboard

# Entire billboard texture, source is used to take a segment from a larger texture
source = Rectangle.new( 0.0, 0.0, bill.width, bill.height )

# NOTE: Billboard locked on axis-Y
billUp = Vector3.new( 0.0, 1.0, 0.0 )

# Set the height of the rotating billboard to 1.0 with the aspect ratio fixed
size = Vector2.new( source.width/source.height, 1.0 )

# Rotate around origin
# Here we choose to rotate around the image center
origin = Vector2Scale(size, 0.5)

# Distance is needed for the correct billboard draw order
# Larger distance (further away from the camera) should be drawn prior to smaller distance
distanceStatic = 0.0
distanceRotating = 0.0
rotation = 0.0

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  rotation += 0.4
  distanceStatic = Vector3Distance(camera.position, billPositionStatic)
  distanceRotating = Vector3Distance(camera.position, billPositionRotating)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawGrid(10, 1.0)        # Draw a grid

      # Draw order matters!
      if distanceStatic > distanceRotating
        DrawBillboard(camera, bill, billPositionStatic, 2.0, WHITE)
        DrawBillboardPro(camera, bill, source, billPositionRotating, billUp, size, origin, rotation, WHITE)
      else
        DrawBillboardPro(camera, bill, source, billPositionRotating, billUp, size, origin, rotation, WHITE)
        DrawBillboard(camera, bill, billPositionStatic, 2.0, WHITE)
      end
    end

    DrawFPS(10, 10)
  end
end

UnloadTexture(bill)

CloseWindow()
