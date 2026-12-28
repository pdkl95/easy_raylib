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
floor = CreatePhysicsBodyRectangle(Vector2.new( screenWidth/2.0, screenHeight ), screenWidth, 100, 10)
floor.enabled = false  # Disable body state to convert it to static (no dynamics, but collisions)
floor.restitution = 1

r = 0.3
f = 0.5
sf = f
df = f
damp_thresh = 120.0

# Create circles physics body
#circleA = CreatePhysicsBodyCircle(Vector2.new( screenWidth*0.25, screenHeight/2.0 ), 30, 10)
circleA = CreatePhysicsBodyPolygon(Vector2.new( screenWidth*0.25, screenHeight/2.0 ), 30, 6, 10)
circleA.restitution = r
circleA.staticFriction = sf
circleA.dynamicFriction = df

#circleB = CreatePhysicsBodyCircle(Vector2.new( screenWidth*0.5, screenHeight/2.0 ), 30, 10)
circleB = CreatePhysicsBodyPolygon(Vector2.new( screenWidth*0.5, screenHeight/2.0 ), 30, 6, 10)
circleB.restitution = r
circleB.staticFriction = sf
circleB.dynamicFriction = df
circleB.position.y += screenHeight/25.0

#circleC = CreatePhysicsBodyCircle(Vector2.new( screenWidth*0.75, screenHeight/2.0 ), 30, 10)
circleC = CreatePhysicsBodyPolygon(Vector2.new( screenWidth*0.75, screenHeight/2.0 ), 30, 6, 10)
circleC.restitution = r
circleC.staticFriction = sf
circleC.dynamicFriction = df

SetPhysicsGravity(0.0, 0.0)

attractor = Vector2.new(
  0.5 * screenWidth,
  0.5 * screenHeight
)

# Restitution demo needs a very tiny physics time step for a proper simulation
SetPhysicsTimeStep(1.0/60.0/100*1000)

SetTargetFPS(60)              # Set our game to run at 60 frames-per-second

until WindowShouldClose()
  UpdatePhysics()             # Update physics system

  if IsKeyPressed(KEY_R)      # Reset physics input
    # Reset circles physics bodies position and velocity
    circleA.position = Vector2.new( screenWidth*0.25, screenHeight/2.0 )
    circleA.velocity = Vector2.zero
    circleB.position = Vector2.new( screenWidth*0.5, screenHeight/2.0 )
    circleB.velocity = Vector2.zero
    circleC.position = Vector2.new( screenWidth*0.75, screenHeight/2.0 )
    circleC.velocity = Vector2.zero

    circleB.position.y += screenHeight/25.0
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

       if body.enabled
         dir = attractor - body.position
         dist = Vector2Distance(attractor, body.position)
         damp = 1.0
         if dist < damp_thresh
           damp = dist / damp_thresh
         end
         dir.normalize!
         idist = 1.0 / dist
         fmag = Math.sqrt(idist * 800000.0)
         fmag *= damp
         #printf("[%d] dist = %f\tidist = %f\tfmag = %f\n", i,  dist, idist, fmag)
         force = Vector2Scale(dir, fmag)
         PhysicsAddForce(body, force)
         DrawLineV(body.position, body.position + Vector2Scale(dir, fmag), RED)
       end
     end

     DrawText("Restitution amount", (screenWidth - MeasureText("Restitution amount", 30))/2, 75, 30, WHITE)
     str = (circleA.restitution * 10.0).to_i.to_s
     DrawText(str, circleA.position.x.to_i - MeasureText("0", 20)/2, circleA.position.y - 7, 20, WHITE)
     str = (circleB.restitution * 10.0).to_i.to_s
     DrawText(str, circleB.position.x.to_i - MeasureText("0.5", 20)/2, circleB.position.y - 7, 20, WHITE)
     str = (circleC.restitution * 10.0).to_i.to_s
     DrawText(str, circleC.position.x.to_i - MeasureText("1", 20)/2, circleC.position.y - 7, 20, WHITE)

     DrawText("Press 'R' to reset example", 10, 10, 10, WHITE)


     DrawText("Physac", logoX, logoY, 30, WHITE)
     DrawText("Powered by", logoX + 50, logoY - 7, 10, WHITE)
  end
end

ClosePhysics()
CloseWindow()
