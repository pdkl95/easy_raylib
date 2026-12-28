#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - basic window")

ballPosition = Vector2.new(screenWidth/2,
                           screenHeight/2)

SetTargetFPS(60)

while !WindowShouldClose()
  ballPosition.x += 2.0 if IsKeyDown(KEY_RIGHT)
  ballPosition.x -= 2.0 if IsKeyDown(KEY_LEFT)
  ballPosition.y -= 2.0 if IsKeyDown(KEY_UP)
  ballPosition.y += 2.0 if IsKeyDown(KEY_DOWN)

  BeginDrawing()
  begin

    ClearBackground(RAYWHITE)

    DrawText("move the ball with arrow keys", 10, 10, 20, DARKGRAY)

    DrawCircleV(ballPosition, 50, MAROON)

  end
  EndDrawing()
end

CloseWindow()
