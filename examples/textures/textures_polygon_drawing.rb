#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

NAX_POINTS = 11

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - polygon drawing")

# Define texture coordinates to map our texture to poly
texcoords = [
  Vector2.new( 0.75,  0.0   ),
  Vector2.new( 0.25,  0.0   ),
  Vector2.new( 0.0,   0.5   ),
  Vector2.new( 0.0,   0.75  ),
  Vector2.new( 0.25,  1.0   ),
  Vector2.new( 0.375, 0.875 ),
  Vector2.new( 0.625, 0.875 ),
  Vector2.new( 0.75,  1.0   ),
  Vector2.new( 1.0,   0.75  ),
  Vector2.new( 1.0,   0.5   ),
  Vector2.new( 0.75,  0.0   )  # Close the poly
]

# Define the base poly vertices from the UV's
# NOTE: They can be specified in any other way
points = Array.new(texcoords.length) do |i|
  Vector2.new(
    (texcoords[i].x - 0.5) * 256.0,
    (texcoords[i].y - 0.5) * 256.0,
  )
end

# Define the vertices drawing position
# NOTE: Initially same as points but updated every frame
positions = Array.new(texcoords.length) do |i|
  points[i].dup
end

# Load texture to be mapped to poly
texture = LoadTexture(File.join(RESOURCES_DIR, "cat.png"))

angle = 0.0   # Rotation angle (in degrees)

SetTargetFPS(60)

vec2_screen_size = Vector2.new( GetScreenWidth() / 2.0, GetScreenHeight() / 2.0 )

# Draw textured polygon, defined by vertex and texture coordinates
# NOTE: Polygon center must have straight line path to all points
# without crossing perimeter, points must be in anticlockwise order
def drawTexturePoly(texture, center, points, texcoords, pointCount, tint)
  rlSetTexture(texture.id)
  rlBegin(RL_TRIANGLES) do
    rlColor4ub(tint.r, tint.g, tint.b, tint.a)

    (pointCount - 1).times do |i|
      rlTexCoord2f(0.5, 0.5)
      rlVertex2f(center.x, center.y)

      rlTexCoord2f(texcoords[i].x, texcoords[i].y)
      rlVertex2f(points[i].x + center.x, points[i].y + center.y)

      rlTexCoord2f(texcoords[i + 1].x, texcoords[i + 1].y)
      rlVertex2f(points[i + 1].x + center.x, points[i + 1].y + center.y)
    end
  end

  rlSetTexture(0)
end


until WindowShouldClose()
  # Update points rotation with an angle transform
  # NOTE: Base points position are not modified
  angle += 1
  points.each.with_index do |point,i|
    positions[i].copy point.rotate(angle * DEG2RAD)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("textured polygon", 20, 20, 20, DARKGRAY)

    drawTexturePoly(texture, vec2_screen_size, positions, texcoords, texcoords.length, WHITE)
  end
end

UnloadTexture(texture)
CloseWindow()
