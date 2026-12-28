#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

LOGO     = 0
TITLE    = 1
GAMEPLAY = 2
ENDING   = 3

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - basic screen manager")

currentScreen = LOGO

# TODO: Initialize all required variables and load all required data here!

framesCounter = 0          # Useful to count frames

SetTargetFPS(60)

until WindowShouldClose()
  case currentScreen
  when LOGO
    # TODO: Update LOGO screen variables here!
    framesCounter += 1    # Count frames

    # Wait for 2 seconds (120 frames) before jumping to TITLE screen
    if framesCounter > 120
      currentScreen = TITLE
    end

  when TITLE
    # TODO: Update TITLE screen variables here!

    # Press enter to change to GAMEPLAY screen
    if IsKeyPressed(KEY_ENTER) || IsGestureDetected(GESTURE_TAP)
      currentScreen = GAMEPLAY
    end

  when GAMEPLAY
    # TODO: Update GAMEPLAY screen variables here!

    # Press enter to change to ENDING screen
    if IsKeyPressed(KEY_ENTER) || IsGestureDetected(GESTURE_TAP)
      currentScreen = ENDING
    end

  when ENDING
    # TODO: Update ENDING screen variables here!

    # Press enter to return to TITLE screen
    if IsKeyPressed(KEY_ENTER) || IsGestureDetected(GESTURE_TAP)
      currentScreen = TITLE
    end

  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    case currentScreen
    when LOGO
      # TODO: Draw LOGO screen here!
      DrawText("LOGO SCREEN", 20, 20, 40, LIGHTGRAY)
      DrawText("WAIT for 2 SECONDS...", 290, 220, 20, GRAY)

    when TITLE
      # TODO: Draw TITLE screen here!
      DrawRectangle(0, 0, screenWidth, screenHeight, GREEN)
      DrawText("TITLE SCREEN", 20, 20, 40, DARKGREEN)
      DrawText("PRESS ENTER or TAP to JUMP to GAMEPLAY SCREEN", 120, 220, 20, DARKGREEN)

    when GAMEPLAY
      # TODO: Draw GAMEPLAY screen here!
      DrawRectangle(0, 0, screenWidth, screenHeight, PURPLE)
      DrawText("GAMEPLAY SCREEN", 20, 20, 40, MAROON)
      DrawText("PRESS ENTER or TAP to JUMP to ENDING SCREEN", 130, 220, 20, MAROON)

    when ENDING
      # TODO: Draw ENDING screen here!
      DrawRectangle(0, 0, screenWidth, screenHeight, BLUE)
      DrawText("ENDING SCREEN", 20, 20, 40, DARKBLUE)
      DrawText("PRESS ENTER or TAP to RETURN to TITLE SCREEN", 120, 220, 20, DARKBLUE)

    end
  end
end

CloseWindow()
