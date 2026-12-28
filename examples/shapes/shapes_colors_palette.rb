#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib


MAX_COLORS_COUNT = 21 

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - color palette")

colors = [
  DARKGRAY, MAROON, ORANGE, DARKGREEN, DARKBLUE, DARKPURPLE, DARKBROWN,
  GRAY, RED, GOLD, LIME, BLUE, VIOLET, BROWN, LIGHTGRAY, PINK, YELLOW,
  GREEN, SKYBLUE, PURPLE, BEIGE
]

colorNames = [
  "DARKGRAY", "MAROON", "ORANGE", "DARKGREEN", "DARKBLUE", "DARKPURPLE",
  "DARKBROWN", "GRAY", "RED", "GOLD", "LIME", "BLUE", "VIOLET", "BROWN",
  "LIGHTGRAY", "PINK", "YELLOW", "GREEN", "SKYBLUE", "PURPLE", "BEIGE"
]

colorsRecs = Array.new(colors.length) do |i|
  Rectangle.new(
    20.0 + 100.0 * (i % 7.0) + 10.0 * (i % 7.0),
    80.0 + 100.0 * (i / 7)   + 10.0 * (i / 7.0),
    100.0,
    100.0
  )
end

colorState = Array.new(colors.length) { 0 }

mousePoint = Vector2.zero

SetTargetFPS(60)

until WindowShouldClose()
  mousePoint = GetMousePosition()

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("raylib colors palette", 28, 42, 20, BLACK)
    DrawText("press SPACE to see all colors",
             GetScreenWidth() - 180,
             GetScreenHeight() - 40,
             10,
             GRAY)

    colors.length.times do |i|

      DrawRectangleRec(colorsRecs[i],
                       Fade(colors[i], colorState[i] ? 0.6 : 1.0))
      
      if IsKeyDown(KEY_SPACE) || CheckCollisionPointRec(mousePoint, colorsRecs[i])
        DrawRectangle(colorsRecs[i].x,
                      colorsRecs[i].y + colorsRecs[i].height - 26,
                      colorsRecs[i].width, 20,
                      BLACK)

        DrawRectangleLinesEx(colorsRecs[i], 6, Fade(BLACK, 0.3))
        DrawText(colorNames[i],
                 (colorsRecs[i].x + colorsRecs[i].width - MeasureText(colorNames[i], 10) - 12),
                 (colorsRecs[i].y + colorsRecs[i].height - 20),
                 10,
                 colors[i])
      end
    end
  end
end

CloseWindow()
