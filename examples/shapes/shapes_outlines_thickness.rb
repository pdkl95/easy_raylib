#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - outline thickness")

thick = 5.0
thickness = 5.0.to_mut

SetTargetFPS(60)

while !WindowShouldClose()
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    GuiSliderBar(Rectangle.new( 290, 50, 220, 24 ), "Thickness", "%.2f" % thick, thickness, -30.0, 30.0)
    thick = thickness.to_f

    DrawRectangle(35, 180, 220, 220, LIGHTGRAY)
    DrawRectangleLinesEx(Rectangle.new( 35, 180, 220, 220 ), thick, BLUE)
    DrawText("DrawRectangleLinesEx()", 35, 160, 10, BLACK)

    DrawRectangleRounded(Rectangle.new( 290, 180, 220, 220 ), 0.2, 9, LIGHTGRAY)
    DrawRectangleRoundedLinesEx(Rectangle.new( 290, 180, 220, 220 ), 0.2, 9, thick, BLUE)
    DrawText("DrawRectangleRoundedLinesEx()", 290, 160, 10, BLACK)

    DrawCircle(655, 290, 110, LIGHTGRAY)
    DrawCircleLinesEx(Vector2.new( 655, 290 ), 110, thick, BLUE)
    DrawText("DrawCircleLinesEx()", 545, 160, 10, BLACK)
  end
end

CloseWindow()
