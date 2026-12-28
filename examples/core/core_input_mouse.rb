#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - basic window")

ballPosition = Vector2.new( -100.0, -100.0 )
ballColor = DARKBLUE

SetTargetFPS(60)

while !WindowShouldClose()
  if IsKeyPressed(KEY_H)
    if IsCursorHidden()
      ShowCursor()
    else
      HideCursor()
    end
  end

  ballPosition = GetMousePosition()

  if    IsMouseButtonPressed(MOUSE_BUTTON_LEFT)    then ballColor = MAROON
  elsif IsMouseButtonPressed(MOUSE_BUTTON_MIDDLE)  then ballColor = LIME
  elsif IsMouseButtonPressed(MOUSE_BUTTON_RIGHT)   then ballColor = DARKBLUE
  elsif IsMouseButtonPressed(MOUSE_BUTTON_SIDE)    then ballColor = PURPLE
  elsif IsMouseButtonPressed(MOUSE_BUTTON_EXTRA)   then ballColor = YELLOW
  elsif IsMouseButtonPressed(MOUSE_BUTTON_FORWARD) then ballColor = ORANGE
  elsif IsMouseButtonPressed(MOUSE_BUTTON_BACK)    then ballColor = BEIGE
  end

  BeginDrawing()
  begin

    ClearBackground(RAYWHITE)

    DrawCircleV(ballPosition, 40, ballColor)

    DrawText("move ball with mouse and click mouse button to change color",
             10, 10, 20, DARKGRAY)
    DrawText("Press 'H' to toggle cursor visibility",
             10, 30, 20, DARKGRAY)

    if (IsCursorHidden())
      DrawText("CURSOR HIDDEN", 20, 60, 20, RED)
    else
      DrawText("CURSOR VISIBLE", 20, 60, 20, LIME)
    end

  end
  EndDrawing()
end

CloseWindow()
