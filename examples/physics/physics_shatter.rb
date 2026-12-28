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
InitWindow(screenWidth, screenHeight, "raylib [physac] example - physics shatter")

# Physac logo drawing position
logoX = screenWidth - MeasureText("Physac", 30) - 10
logoY = 15

# Initialize physics and default physics bodies
InitPhysics()
SetPhysicsGravity(0, 0)

# Create random polygon physics body to shatter
CreatePhysicsBodyPolygon(Vector2.new( screenWidth/2.0, screenHeight/2.0 ), GetRandomValue(80, 200), GetRandomValue(3, 8), 10)

SetTargetFPS(60)              # Set our game to run at 60 frames-per-second

until WindowShouldClose()
  UpdatePhysics()             # Update physics system

  if IsKeyPressed(KEY_R)    # Reset physics input
    ResetPhysics()

CreatePhysicsBodyPolygon(Vector2.new( screenWidth/2.0, screenHeight/2.0 ), GetRandomValue(80, 200), GetRandomValue(3, 8), 10)
  end

  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)    # Physics shatter input
    count = GetPhysicsBodiesCount()
    (count - 1).downto(0) do |i|
      currentBody = GetPhysicsBody(i)

      if currentBody != nil
        PhysicsShatter(currentBody, GetMousePosition(), 10/currentBody.inverseMass)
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

     DrawText("Left mouse button in polygon area to shatter body\nPress 'R' to reset example", 10, 10, 10, WHITE)

     DrawText("Physac", logoX, logoY, 30, WHITE)
     DrawText("Powered by", logoX + 50, logoY - 7, 10, WHITE)
  end
end

ClosePhysics()
CloseWindow()
