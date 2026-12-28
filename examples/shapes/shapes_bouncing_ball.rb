#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - bouncing ball")

ballPosition = Vector2.new( GetScreenWidth()/2.0, GetScreenHeight()/2.0 )
ballSpeed = Vector2.new( 5.0, 4.0 )
ballRadius = 20
gravity = 0.2

useGravity = true
pause = 0
framesCounter = 0

SetTargetFPS(60)

until WindowShouldClose()
  useGravity = !useGravity if IsKeyPressed(KEY_G)
  pause = !pause if IsKeyPressed(KEY_SPACE)

  unless pause
    #ballPosition.x += ballSpeed.x
    #ballPosition.y += ballSpeed.y
    ballPosition += ballSpeed

    ballSpeed.y += gravity if useGravity

    # Check walls collision for bouncing
    if (ballPosition.x >= (GetScreenWidth() - ballRadius)) || (ballPosition.x <= ballRadius)
      ballSpeed.x *= -1.0
    end

    if (ballPosition.y >= (GetScreenHeight() - ballRadius)) || (ballPosition.y <= ballRadius)
      ballSpeed.y *= -0.95
    end

  else
    framesCounter += 1
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawCircleV(ballPosition, ballRadius, MAROON)
    DrawText("PRESS SPACE to PAUSE BALL MOVEMENT", 10, GetScreenHeight() - 25, 20, LIGHTGRAY)

    if useGravity
      DrawText("GRAVITY: ON (Press G to disable)", 10, GetScreenHeight() - 50, 20, DARKGREEN)
    else
      DrawText("GRAVITY: OFF (Press G to enable)", 10, GetScreenHeight() - 50, 20, RED)
    end

    # On pause, we draw a blinking message
    if pause && ((framesCounter/30) % 2)
      DrawText("PAUSED", 350, 200, 30, GRAY)
    end

    DrawFPS(10, 10)
  end
end

CloseWindow()
