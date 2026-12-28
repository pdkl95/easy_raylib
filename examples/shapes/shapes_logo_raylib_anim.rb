#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - logo raylib anim")

logoPositionX = screenWidth/2 - 128
logoPositionY = screenHeight/2 - 128

framesCounter = 0
lettersCount = 0

topSideRecWidth = 16
leftSideRecHeight = 16

bottomSideRecWidth = 16
rightSideRecHeight = 16

state = 0       # Tracking animation states (State Machine)
alpha = 1.0     # Useful for fading

SetTargetFPS(60)

until WindowShouldClose()
  case state
  when 0
    # State 0: Small box blinking
    framesCounter += 1

    if framesCounter == 120
      state = 1
      framesCounter = 0      # Reset counter... will be used later...
    end

  when 1
    # State 1: Top and left bars growing
    topSideRecWidth += 4
    leftSideRecHeight += 4

    state = 2 if topSideRecWidth == 256

  when 2
    # State 2: Bottom and right bars growing
    bottomSideRecWidth += 4
    rightSideRecHeight += 4

    state = 3 if bottomSideRecWidth == 256

  when 3
    # State 3: Letters appearing (one by one)
    framesCounter += 1

    # Every 12 frames, one more letter!
    if framesCounter > 12
      lettersCount += 1
      framesCounter = 0
    end

    # When all letters have appeared, just fade out everything
    if lettersCount >= 10
      alpha -= 0.02

      if alpha <= 0.0
        alpha = 0.0
        state = 4
      end
    end

  when 4
    # State 4: Reset and Replay
    if IsKeyPressed(KEY_R)
      framesCounter = 0
      lettersCount = 0

      topSideRecWidth = 16
      leftSideRecHeight = 16

      bottomSideRecWidth = 16
      rightSideRecHeight = 16

      alpha = 1.0
      state = 0     # Return to State 0
    end
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    case state
    when 0
      if ((framesCounter/15) % 2) != 0
        DrawRectangle(logoPositionX, logoPositionY, 16, 16, BLACK)
      end

    when 1
      DrawRectangle(logoPositionX, logoPositionY, topSideRecWidth, 16, BLACK)
      DrawRectangle(logoPositionX, logoPositionY, 16, leftSideRecHeight, BLACK)

    when 2
      DrawRectangle(logoPositionX, logoPositionY, topSideRecWidth, 16, BLACK)
      DrawRectangle(logoPositionX, logoPositionY, 16, leftSideRecHeight, BLACK)

      DrawRectangle(logoPositionX + 240, logoPositionY, 16, rightSideRecHeight, BLACK)
      DrawRectangle(logoPositionX, logoPositionY + 240, bottomSideRecWidth, 16, BLACK)

    when 3
      DrawRectangle(logoPositionX, logoPositionY, topSideRecWidth, 16, Fade(BLACK, alpha))
      DrawRectangle(logoPositionX, logoPositionY + 16, 16, leftSideRecHeight - 32, Fade(BLACK, alpha))

      DrawRectangle(logoPositionX + 240, logoPositionY + 16, 16, rightSideRecHeight - 32, Fade(BLACK, alpha))
      DrawRectangle(logoPositionX, logoPositionY + 240, bottomSideRecWidth, 16, Fade(BLACK, alpha))

      DrawRectangle(GetScreenWidth()/2 - 112, GetScreenHeight()/2 - 112, 224, 224, Fade(RAYWHITE, alpha))

      DrawText(TextSubtext("raylib", 0, lettersCount), GetScreenWidth()/2 - 44, GetScreenHeight()/2 + 48, 50, Fade(BLACK, alpha))

    when 4
      DrawText("[R] REPLAY", 340, 200, 20, GRAY)
    end
  end
end

CloseWindow()
