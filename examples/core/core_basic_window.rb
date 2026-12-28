#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - basic window")

SetTargetFPS(60)

while !WindowShouldClose()
  BeginDrawing()

  ClearBackground(RAYWHITE)

  DrawText("Congrats! You created your first window!", 190, 200, 20, LIGHTGRAY)

  EndDrawing()
end

CloseWindow()
