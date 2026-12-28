#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

unless Raylib::BUILD_PHYSAC
  raise "This demo requires the easy_raylib gem to be built with physaci support. (rebuild WITHOUT '--disable-physac')"
end

include Raylib

screenWidth = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [physac] example - physics demo")

# Physac logo drawing position
logoX = screenWidth - MeasureText("Physac", 30) - 10
logoY = 15

# Initialize physics and default physics bodies
InitPhysics()

# Create floor rectangle physics body
floor = CreatePhysicsBodyRectangle(Vector2.new( screenWidth/2.0, screenHeight ), 500, 100, 10)
floor.enabled = false         # Disable body state to convert it to static (no dynamics, but collisions)

# Create obstacle circle physics body
circle = CreatePhysicsBodyCircle(Vector2.new( screenWidth/2.0, screenHeight/2.0 ), 45, 10)
circle.enabled = false       # Disable body state to convert it to static (no dynamics, but collisions)

SetTargetFPS(60)              # Set our game to run at 60 frames-per-second

until WindowShouldClose()
  UpdatePhysics()             # Update physics system

  if IsKeyPressed(KEY_R)      # Reset physics system
    ResetPhysics()

    floor = CreatePhysicsBodyRectangle(Vector2.new( screenWidth/2.0, screenHeight ), 500, 100, 10)
    floor.enabled = false

    circle = CreatePhysicsBodyCircle(Vector2.new( screenWidth/2.0, screenHeight/2.0 ), 45, 10)
    circle.enabled = false
  end

  # Physics body creation inputs
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    CreatePhysicsBodyPolygon(GetMousePosition(), GetRandomValue(20, 80), GetRandomValue(3, 8), 10)
  elsif IsMouseButtonPressed(MOUSE_BUTTON_RIGHT)
    CreatePhysicsBodyCircle(GetMousePosition(), GetRandomValue(10, 45), 10)
  end

  # Destroy falling physics bodies
  bodiesCount = GetPhysicsBodiesCount()
  (bodiesCount - 1).downto(0) do |i|
    body = GetPhysicsBody(i)
    if body != nil
      if body.position.y > (screenHeight*2)
        DestroyPhysicsBody(body)
      end
    end
  end

  BeginDrawing() do
     ClearBackground(BLACK)

     DrawFPS(screenWidth - 90, screenHeight - 30)

     # Draw created physics bodies
     bodiesCount = GetPhysicsBodiesCount()
     bodiesCount.times do |i|
       body = GetPhysicsBody(i)

       if body != nil
         vertexCount = GetPhysicsShapeVerticesCount(i)
         vertexCount.times do |j|
           # Get physics bodies shape vertices to draw lines
           # Note: GetPhysicsShapeVertex() already calculates rotation transformations
           vertexA = GetPhysicsShapeVertex(body, j)

           jj = (((j + 1) < vertexCount) ? (j + 1) : 0)   # Get next vertex or first to close the shape
           vertexB = GetPhysicsShapeVertex(body, jj)

           DrawLineV(vertexA, vertexB, GREEN)     # Draw a line between two vertex positions
         end
       end
     end

     DrawText("Left mouse button to create a polygon", 10, 10, 10, WHITE)
     DrawText("Right mouse button to create a circle", 10, 25, 10, WHITE)
     DrawText("Press 'R' to reset example", 10, 40, 10, WHITE)

     DrawText("Physac", logoX, logoY, 30, WHITE)
     DrawText("Powered by", logoX + 50, logoY - 7, 10, WHITE)
  end
end

ClosePhysics()
CloseWindow()
