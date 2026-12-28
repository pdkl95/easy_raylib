#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

unless Raylib::BUILD_PHYSAC
  raise "This demo requires the easy_raylib gem to be built with physaci support. (rebuild WITHOUT '--disable-physac')"
end

include Raylib

VELOCITY = 0.5

screenWidth = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [physac] example - physics movement")

# Physac logo drawing position
logoX = screenWidth - MeasureText("Physac", 30) - 10
logoY = 15

# Initialize physics and default physics bodies
InitPhysics()

# Create floor and walls rectangle physics body
floor = CreatePhysicsBodyRectangle(Vector2.new( screenWidth/2.0, screenHeight ), screenWidth, 100, 10)
platformLeft = CreatePhysicsBodyRectangle(Vector2.new( screenWidth*0.25, screenHeight*0.6 ), screenWidth*0.25, 10, 10)
platformRight = CreatePhysicsBodyRectangle(Vector2.new( screenWidth*0.75, screenHeight*0.6 ), screenWidth*0.25, 10, 10)
wallLeft = CreatePhysicsBodyRectangle(Vector2.new( -5, screenHeight/2.0 ), 10, screenHeight, 10)
wallRight = CreatePhysicsBodyRectangle(Vector2.new( screenWidth + 5, screenHeight/2.0 ), 10, screenHeight, 10)

# Disable dynamics to floor and walls physics bodies
floor.enabled = false
platformLeft.enabled = false
platformRight.enabled = false
wallLeft.enabled = false
wallRight.enabled = false

# Create movement physics body
body = CreatePhysicsBodyRectangle(Vector2.new( screenWidth/2.0, screenHeight/2.0 ), 50, 50, 1)
body.freezeOrient = true      # Constrain body rotation to avoid little collision torque amounts

SetTargetFPS(60)              # Set our game to run at 60 frames-per-second

vec2zero = Vector2.zero

until WindowShouldClose()
  UpdatePhysics()             # Update physics system

  if IsKeyPressed(KEY_R)      # Reset physics input
    # Reset movement physics body position, velocity and rotation
    body.position = Vector2.new( screenWidth/2.0, screenHeight/2.0 )
    body.velocity = vec2zero
    SetPhysicsBodyRotation(body, 0)
  end

  # Horizontal movement input
  if IsKeyDown(KEY_RIGHT)
    body.velocity.x = VELOCITY
  elsif IsKeyDown(KEY_LEFT)
    body.velocity.x = -VELOCITY
  end

  # Vertical movement input checking if player physics body is grounded
  if IsKeyDown(KEY_UP) && body.isGrounded
    body.velocity.y = -VELOCITY*4
  end

  BeginDrawing() do
     ClearBackground(BLACK)

     DrawFPS(screenWidth - 90, screenHeight - 30)

     # Draw created physics bodies
     bodiesCount = GetPhysicsBodiesCount()
     bodiesCount.times do |i|
       body = GetPhysicsBody(i)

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

     DrawText("Use 'ARROWS' to move player", 10, 10, 10, WHITE)
     DrawText("Press 'R' to reset example", 10, 30, 10, WHITE)


     DrawText("Physac", logoX, logoY, 30, WHITE)
     DrawText("Powered by", logoX + 50, logoY - 7, 10, WHITE)
  end
end

ClosePhysics()
CloseWindow()
