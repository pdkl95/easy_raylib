#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

require_relative '../lib/reasings'

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - easings ball")

# Ball variable value to be animated with easings
ballPositionX = -100
ballRadius = 20
ballAlpha = 0.0

state = 0
framesCounter = 0

SetTargetFPS(60)

until WindowShouldClose()
  case state
  when 0
    # Move ball position X with easing
    framesCounter += 1
    ballPositionX = EaseElasticOut(framesCounter.to_f, -100, screenWidth/2.0 + 100, 120).to_i

    if framesCounter >= 120
      framesCounter = 0
      state = 1
    end

  when 1
    # Increase ball radius with easing
    framesCounter += 1
    ballRadius = EaseElasticIn(framesCounter.to_f, 20, 500, 200).to_i

    if framesCounter >= 200
      framesCounter = 0
      state = 2
    end

  when 2
    # Change ball alpha with easing (background color blending)
    framesCounter += 1
    ballAlpha = EaseCubicOut(framesCounter.to_f, 0.0, 1.0, 200)

    if framesCounter >= 200
      framesCounter = 0
      state = 3
    end

  when 3
    # Reset state to play again
    if IsKeyPressed(KEY_ENTER)
      # Reset required variables to play again
      ballPositionX = -100
      ballRadius = 20
      ballAlpha = 0.0
      state = 0
    end
  end

  framesCounter = 0 if IsKeyPressed(KEY_R)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if state >= 2
      DrawRectangle(0, 0, screenWidth, screenHeight, GREEN)
    end
    DrawCircle(ballPositionX, 200, ballRadius, Fade(RED, 1.0 - ballAlpha))

    if state == 3
      DrawText("PRESS [ENTER] TO PLAY AGAIN!", 240, 200, 20, BLACK)
    end

    DrawFPS(10, 10)
  end
end

CloseWindow()
