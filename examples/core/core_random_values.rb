#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - random values")

#SetRandomSeed(0xaabbccff)   # Set a custom random seed if desired, by default: "time(NULL)"

randValue = GetRandomValue(-8, 5)  # Get a random integer number between -8 and 5 (both included)

framesCounter = 0  # Variable used to count frames

SetTargetFPS(60)

until WindowShouldClose()
  framesCounter += 1

  # Every two seconds (120 frames) a new random value is generated
  if ((framesCounter / 120) % 2) == 1
    randValue = GetRandomValue(-8, 5)
    framesCounter = 0
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Every 2 seconds a new random value is generated:", 130, 100, 20, MAROON)

    DrawText("%i" % randValue, 360, 180, 80, LIGHTGRAY)
  end
end

CloseWindow()
