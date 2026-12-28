#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - box collisions")

camera = Camera3D.new
camera.position   = Vector3.new  0.0, 10.0, 10.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

playerPosition = Vector3.new( 0.0, 1.0, 2.0 )
playerSize = Vector3.new( 1.0, 2.0, 1.0 )
playerColor = GREEN

enemyBoxPos = Vector3.new( -4.0, 1.0, 0.0 )
enemyBoxSize = Vector3.new( 2.0, 2.0, 2.0 )

enemySpherePos = Vector3.new( 4.0, 0.0, 0.0 )
enemySphereSize = 1.5

collision = false

SetTargetFPS(60)

until WindowShouldClose()
  # Move player
  if IsKeyDown(KEY_RIGHT)
    playerPosition.x += 0.2
  elsif IsKeyDown(KEY_LEFT)
    playerPosition.x -= 0.2
  elsif IsKeyDown(KEY_DOWN)
    playerPosition.z += 0.2
  elsif IsKeyDown(KEY_UP)
    playerPosition.z -= 0.2
  end

  collision = false

  # Check collisions player vs enemy-box
  if CheckCollisionBoxes(
       BoundingBox.new(Vector3.new( playerPosition.x - playerSize.x/2,
                                    playerPosition.y - playerSize.y/2,
                                    playerPosition.z - playerSize.z/2 ),
                       Vector3.new( playerPosition.x + playerSize.x/2,
                                    playerPosition.y + playerSize.y/2,
                                    playerPosition.z + playerSize.z/2 )),
       BoundingBox.new(Vector3.new( enemyBoxPos.x - enemyBoxSize.x/2,
                                    enemyBoxPos.y - enemyBoxSize.y/2,
                                    enemyBoxPos.z - enemyBoxSize.z/2 ),
                       Vector3.new( enemyBoxPos.x + enemyBoxSize.x/2,
                                    enemyBoxPos.y + enemyBoxSize.y/2,
                                    enemyBoxPos.z + enemyBoxSize.z/2 )))
    collision = true
  end

  # Check collisions player vs enemy-sphere
  if CheckCollisionBoxSphere(
       BoundingBox.new(Vector3.new( playerPosition.x - playerSize.x/2,
                                    playerPosition.y - playerSize.y/2,
                                    playerPosition.z - playerSize.z/2 ),
                       Vector3.new( playerPosition.x + playerSize.x/2,
                                    playerPosition.y + playerSize.y/2,
                                    playerPosition.z + playerSize.z/2 )),
       enemySpherePos, enemySphereSize)
    collision = true
  end

  playerColor = if collision
                  RED
                else
                  GREEN
                end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      # Draw enemy-box
      DrawCube(enemyBoxPos, enemyBoxSize.x, enemyBoxSize.y, enemyBoxSize.z, GRAY)
      DrawCubeWires(enemyBoxPos, enemyBoxSize.x, enemyBoxSize.y, enemyBoxSize.z, DARKGRAY)

      # Draw enemy-sphere
      DrawSphere(enemySpherePos, enemySphereSize, GRAY)
      DrawSphereWires(enemySpherePos, enemySphereSize, 16, 16, DARKGRAY)

      # Draw player
      DrawCubeV(playerPosition, playerSize, playerColor)

      DrawGrid(10, 1.0)        # Draw a grid
    end

    DrawText("Move player with arrow keys to collide", 220, 40, 20, GRAY)

    DrawFPS(10, 10)
  end
end

CloseWindow()
