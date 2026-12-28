#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

class TrueClass  ; def to_i ; 1 ; end ; end
class FalseClass ; def to_i ; 0 ; end ; end

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - tesseract view")

camera = Camera3D.new
camera.position   = Vector3.new  4.0, 4.0, 4.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 50.0
camera.projection = CAMERA_PERSPECTIVE

# Find the coordinates by setting XYZW to +-1
tesseract = [
  [  1,  1,  1, 1 ], [  1,  1,  1, -1 ],
  [  1,  1, -1, 1 ], [  1,  1, -1, -1 ],
  [  1, -1,  1, 1 ], [  1, -1,  1, -1 ],
  [  1, -1, -1, 1 ], [  1, -1, -1, -1 ],
  [ -1,  1,  1, 1 ], [ -1,  1,  1, -1 ],
  [ -1,  1, -1, 1 ], [ -1,  1, -1, -1 ],
  [ -1, -1,  1, 1 ], [ -1, -1,  1, -1 ],
  [ -1, -1, -1, 1 ], [ -1, -1, -1, -1 ]
].map do |vert|
  Vector4.new(*vert)
end

rotation = 0.0
transformed = Array.new(16) { Vector3.new }
wValues = Array.new(16) { 0.0 }

SetTargetFPS(60)

until WindowShouldClose()
  rotation = DEG2RAD * 45.0 * GetTime()

  16.times do |i|
    p = tesseract[i].dup

    # Rotate the XW part of the vector
    rotXW = Vector2Rotate(Vector2.new( p.x, p.w ), rotation)
    p.x = rotXW.x
    p.w = rotXW.y

    # Projection from XYZW to XYZ from perspective point (0, 0, 0, 3)
    # NOTE: Trace a ray from (0, 0, 0, 3) > p and continue until W = 0
    c = 3.0 / (3.0 - p.w)
    transformed[i].set(
      c*p.x,
      c*p.y,
      c*p.z
    )
    wValues[i] = p.w
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      16.times do |i|
        # Draw spheres to indicate the W value
        DrawSphere(transformed[i], (wValues[i] * 0.1).abs, RED)

        16.times do |j|
          # Two lines are connected if they differ by 1 coordinate
          # This way we dont have to keep an edge list
          v1 = tesseract[i]
          v2 = tesseract[j]
          diff = (v1.x == v2.x).to_i + (v1.y == v2.y).to_i + (v1.z == v2.z).to_i + (v1.w == v2.w).to_i

          # Draw only differing by 1 coordinate and the lower index only (duplicate lines)
          if diff == 3 && i < j
            DrawLine3D(transformed[i], transformed[j], MAROON)
          end
        end
      end
    end
  end
end

CloseWindow()
