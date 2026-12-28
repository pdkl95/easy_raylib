#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - basic shaped")

rotation = 0.0

SetTargetFPS(60)

v  = Vector2.new
v1 = Vector2.new
v2 = Vector2.new
v3 = Vector2.new

while !WindowShouldClose()

  rotation += 0.2

  BeginDrawing()

  ClearBackground(RAYWHITE)

  DrawText("some basic shapes available on raylib", 20, 20, 20, DARKGRAY)

  DrawCircle(screenWidth/5, 120, 35, DARKBLUE)
  DrawCircleGradient(v.set(screenWidth/5.0, 220.0), 60, GREEN, SKYBLUE)
  DrawCircleLines(screenWidth/5, 340, 80, DARKBLUE)
  DrawEllipse(screenWidth/5, 120, 25, 20, YELLOW)
  DrawEllipseLines(screenWidth/5, 120, 30, 25, YELLOW)

  DrawRectangle(screenWidth/4*2 - 60, 100, 120, 60, RED)
  DrawRectangleGradientH(screenWidth/4*2 - 90, 170, 180, 130, MAROON, GOLD)
  DrawRectangleLines(screenWidth/4*2 - 40, 320, 80, 60, ORANGE)

  DrawTriangle(v1.set(screenWidth/4.0 *3.0, 80.0),
               v2.set(screenWidth/4.0 *3.0 - 60.0, 150.0),
               v3.set(screenWidth/4.0 *3.0 + 60.0, 150.0),
               VIOLET)

  DrawTriangleLines(v1.set(screenWidth/4.0*3.0, 160.0),
                    v2.set(screenWidth/4.0*3.0 - 20.0, 230.0),
                    v3.set(screenWidth/4.0*3.0 + 20.0, 230.0),
                    DARKBLUE)

  DrawPoly(v.set(screenWidth/4.0*3, 330), 6, 80, rotation, BROWN)
  DrawPolyLines(v.set(screenWidth/4.0*3, 330), 6, 90, rotation, BROWN)
  DrawPolyLinesEx(v.set(screenWidth/4.0*3, 330), 6, 85, rotation, 6, BEIGE)

  DrawLine(18, 42, screenWidth - 18, 42, BLACK)

  EndDrawing()
end

CloseWindow()
