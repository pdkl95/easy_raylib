#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 3d camera split screen")

# Setup player 1 camera and screen
cameraPlayer1 = Camera3D.new
cameraPlayer1.position   = Vector3.new  0.0,  1.0, -3.0
cameraPlayer1.target     = Vector3.new  0.0,  1.0,  0.0
cameraPlayer1.up         = Vector3.new  0.0,  1.0,  0.0
cameraPlayer1.fovy       = 45.0

screenPlayer1 = LoadRenderTexture(screenWidth/2, screenHeight)

# Setup player 2 camera and screen
cameraPlayer2 = Camera3D.new
cameraPlayer2.position   = Vector3.new -3.0,  3.0,  0.0
cameraPlayer2.target     = Vector3.new  0.0,  3.0,  0.0
cameraPlayer2.up         = Vector3.new  0.0,  1.0,  0.0
cameraPlayer2.fovy       = 45.0

screenPlayer2 = LoadRenderTexture(screenWidth/2, screenHeight)

# Build a flipped rectangle the size of the split view to use for drawing later
splitScreenRect = Rectangle.new(
  0.0,
  0.0,
  screenPlayer1.texture.width.to_f,
  -screenPlayer1.texture.height.to_f
)

# Grid data
count = 5
spacing = 4

SetTargetFPS(60)

tex1_position = Vector2.zero
tex2_position = Vector2.new( screenWidth / 2.0, 0.0 )

plane_position = Vector3.zero
plane_size = Vector2.new( 50, 50 )

cube1_position = Vector3.new( 0.0, 1.5, 0.0 )
cube2_position = Vector3.new( 0.0, 0.5, 0.0 )

until WindowShouldClose()
  # If anyone moves this frame, how far will they move based on the time since the last frame
  # this moves things at 10 world units per second, regardless of the actual FPS
  offsetThisFrame = 10.0 * GetFrameTime()

  # Move Player1 forward and backwards (no turning)
  if IsKeyDown(KEY_W)
    cameraPlayer1.position.z += offsetThisFrame
    cameraPlayer1.target.z += offsetThisFrame
  elsif IsKeyDown(KEY_S)
    cameraPlayer1.position.z -= offsetThisFrame
    cameraPlayer1.target.z -= offsetThisFrame
  end

  # Move Player2 forward and backwards (no turning)
  if IsKeyDown(KEY_UP)
    cameraPlayer2.position.x += offsetThisFrame
    cameraPlayer2.target.x += offsetThisFrame
  elsif IsKeyDown(KEY_DOWN)
    cameraPlayer2.position.x -= offsetThisFrame
    cameraPlayer2.target.x -= offsetThisFrame
  end

  # Draw Player1 view to the render texture
  BeginTextureMode(screenPlayer1) do
    ClearBackground(SKYBLUE)

    BeginMode3D(cameraPlayer1) do
      # Draw scene: grid of cube trees on a plane to make a "world"
      DrawPlane(plane_position, plane_size, BEIGE)  # Simple world plane

      x = -count * spacing
      while x <= count*spacing
        z = -count * spacing
        while z <= count * spacing
          cube1_position.x = x
          cube1_position.z = z
          DrawCube(cube1_position, 1, 1, 1, LIME)
          cube2_position.x = x
          cube2_position.z = z
          DrawCube(cube2_position, 0.25, 1, 0.25, BROWN)
          z += spacing
        end
        x += spacing
      end

      # Draw a cube at each player's position
      DrawCube(cameraPlayer1.position, 1, 1, 1, RED)
      DrawCube(cameraPlayer2.position, 1, 1, 1, BLUE)
    end

    DrawRectangle(0, 0, GetScreenWidth()/2, 40, Fade(RAYWHITE, 0.8))
    DrawText("PLAYER1: W/S to move", 10, 10, 20, MAROON)

  end

  # Draw Player2 view to the render texture
  BeginTextureMode(screenPlayer2) do
    ClearBackground(SKYBLUE)

    BeginMode3D(cameraPlayer2) do

      # Draw scene: grid of cube trees on a plane to make a "world"
      DrawPlane(plane_position, plane_size, BEIGE)  # Simple world plane

      x = -count * spacing
      while x <= count*spacing
        z = -count * spacing
        while z <= count * spacing
          cube1_position.x = x
          cube1_position.z = z
          DrawCube(cube1_position, 1, 1, 1, LIME)
          cube2_position.x = x
          cube2_position.z = z
          DrawCube(cube2_position, 0.25, 1, 0.25, BROWN)
          z += spacing
        end
        x += spacing
      end

      # Draw a cube at each player's position
      DrawCube(cameraPlayer1.position, 1, 1, 1, RED)
      DrawCube(cameraPlayer2.position, 1, 1, 1, BLUE)
    end

    DrawRectangle(0, 0, GetScreenWidth()/2, 40, Fade(RAYWHITE, 0.8))
    DrawText("PLAYER2: UP/DOWN to move", 10, 10, 20, DARKBLUE)
  end
        
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTextureRec(screenPlayer1.texture, splitScreenRect, tex1_position, WHITE)
    DrawTextureRec(screenPlayer2.texture, splitScreenRect, tex2_position, WHITE)

    DrawRectangle(GetScreenWidth()/2 - 2, 0, 4, GetScreenHeight(), LIGHTGRAY)

  end
end

UnloadRenderTexture(screenPlayer1)
UnloadRenderTexture(screenPlayer2)

CloseWindow()
