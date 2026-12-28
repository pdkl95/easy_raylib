#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - polygon lines")

thick = 2
rotation = 0.0

SetTargetFPS(60)

while !WindowShouldClose()
  thick = thick + 1 if IsKeyPressed(KEY_UP)
  thick = thick - 1 if IsKeyPressed(KEY_DOWN)

  thick = (thick < 1) ? 1 : (thick > 60) ? 60 : thick

  rotation += (360.0 / 10.0) * GetFrameTime()

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # The square and circle outlines in the top left should match
    # The fist pair of outlines are drawn using `DrawRectangleLinesEx()` and `DrawCircleLinesEx()`
    # The second pair are drawn using `DrawPolyLinesEx()` with parameters that should visually match the first pair

    DrawText("These should look identical!", 10, 10, 20, MAROON)

    # Outline pair 1
    DrawRectangle(10, 40, 50, 50, LIGHTGRAY)
    DrawRectangleLinesEx(Rectangle.new( 10, 40, 50, 50 ), thick, RED)

    DrawCircle(95, 65, 25, LIGHTGRAY)
    DrawCircleLinesEx(Vector2.new( 95, 65 ), 25, thick, RED)

    DrawText("DrawRectangleLinesEx() and DrawCircleLinesEx()", 130, 60, 10, BLACK)

    # Outline pair 2
    DrawPoly(Vector2.new( 35, 125 ), 4, 35.355, 45, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 35, 125 ), 4, 35.355, 45, thick, RED)

    DrawPoly(Vector2.new( 95, 125 ), 36, 25, 0, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 95, 125 ), 36, 25, 0, thick, RED)

    DrawText("DrawPolyLinesEx()", 130, 120, 10, BLACK)

    # Some other shapes, all of these outlines should have the same looking thickness
    DrawPoly(Vector2.new( 290, 220 ), 3, 60, rotation, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 290, 220 ), 3, 60, rotation, thick, BLUE)

    DrawPoly(Vector2.new( 430, 220 ), 4, 60, rotation, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 430, 220 ), 4, 60, rotation, thick, BLUE)

    DrawPoly(Vector2.new( 570, 220 ), 5, 60, rotation, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 570, 220 ), 5, 60, rotation, thick, BLUE)

    DrawPoly(Vector2.new( 710, 220 ), 6, 60, rotation, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 710, 220 ), 6, 60, rotation, thick, BLUE)

    DrawPoly(Vector2.new( 290, 360 ), 7, 60, rotation, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 290, 360 ), 7, 60, rotation, thick, BLUE)

    DrawPoly(Vector2.new( 430, 360 ), 8, 60, rotation, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 430, 360 ), 8, 60, rotation, thick, BLUE)

    DrawPoly(Vector2.new( 570, 360 ), 9, 60, rotation, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 570, 360 ), 9, 60, rotation, thick, BLUE)

    DrawPoly(Vector2.new( 710, 360 ), 10, 60, rotation, LIGHTGRAY)
    DrawPolyLinesEx(Vector2.new( 710, 360 ), 10, 60, rotation, thick, BLUE)
  end
end

CloseWindow()
