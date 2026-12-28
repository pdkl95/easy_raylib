#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - writing anim")

message = "This sample illustrates a text writing\nanimation effect! Check it out! ;)"

framesCounter = 0

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyDown(KEY_SPACE)
    framesCounter += 8
  else
    framesCounter += 1
  end

  if IsKeyPressed(KEY_ENTER)
    framesCounter = 0
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText(TextSubtext(message, 0, framesCounter/10), 210, 160, 20, MAROON)

    DrawText("PRESS [ENTER] to RESTART!", 240, 260, 20, LIGHTGRAY)
    DrawText("HOLD [SPACE] to SPEED UP!", 239, 300, 20, LIGHTGRAY)
  end
end

CloseWindow()
