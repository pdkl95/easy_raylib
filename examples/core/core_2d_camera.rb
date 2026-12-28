#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

MAX_BUILDINGS = 100

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 2d camera")

player = Rectangle.new 400, 200, 40, 40
buildings   = Array.new(MAX_BUILDINGS) { Rectangle.new }
buildColors = Array.new(MAX_BUILDINGS) { Color.new }

spacing = 0

MAX_BUILDINGS.times do |i|
  buildings[i].width  = GetRandomValue(50, 200)
  buildings[i].height = GetRandomValue(100, 800)
  buildings[i].y = screenHeight - 130.0 - buildings[i].height
  buildings[i].x = -6000.0 + spacing

  spacing += buildings[i].width.to_i

  buildColors[i].r = GetRandomValue(200, 240)
  buildColors[i].g = GetRandomValue(200, 240)
  buildColors[i].b = GetRandomValue(200, 250)
  buildColors[i].a = 255
end


camera = Camera2D.new
camera.target = Vector2.new(player.x + 20.0, player.y + 20.0 )
camera.offset = Vector2.new(screenWidth/2.0, screenHeight/2.0 )
camera.rotation = 0.0
camera.zoom = 1.0

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyDown(KEY_RIGHT)
    player.x += 2
  elsif IsKeyDown(KEY_LEFT)
    player.x -= 2
  end

  camera.target.x = player.x + 20
  camera.target.y = player.y + 20

  if IsKeyDown(KEY_A)
    camera.rotation -= 1
  elsif IsKeyDown(KEY_S)
    camera.rotation += 1
  end

  if camera.rotation > 40
    camera.rotation = 40
  elsif camera.rotation < -40
    camera.rotation = -40
  end

  camera.zoom = Math.exp(Math.log(camera.zoom) + (GetMouseWheelMove() * 0.1))

  if camera.zoom > 3.0
    camera.zoom = 3.0
  elsif camera.zoom < 0.1
    camera.zoom = 0.1
  end

  if IsKeyPressed(KEY_R)
    camera.zoom = 1.0
    camera.rotation = 0.0
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode2D(camera) do

      DrawRectangle(-6000, 320, 13000, 8000, DARKGRAY)

      MAX_BUILDINGS.times do |i|
        DrawRectangleRec(buildings[i], buildColors[i])
      end

      DrawRectangleRec(player, RED)

      DrawLine(camera.target.x, -screenHeight*10, camera.target.x, screenHeight*10, GREEN)
      DrawLine(-screenWidth*10, camera.target.y, screenWidth*10, camera.target.y, GREEN)
    end

    DrawText("SCREEN AREA", 640, 10, 20, RED)

    DrawRectangle(0, 0, screenWidth, 5, RED)
    DrawRectangle(0, 5, 5, screenHeight - 10, RED)
    DrawRectangle(screenWidth - 5, 5, 5, screenHeight - 10, RED)
    DrawRectangle(0, screenHeight - 5, screenWidth, 5, RED)

    DrawRectangle( 10, 10, 250, 113, Fade(SKYBLUE, 0.5))
    DrawRectangleLines( 10, 10, 250, 113, BLUE)

    DrawText("Free 2D camera controls:", 20, 20, 10, BLACK)
    DrawText("- Right/Left to move player", 40, 40, 10, DARKGRAY)
    DrawText("- Mouse Wheel to Zoom in-out", 40, 60, 10, DARKGRAY)
    DrawText("- A / S to Rotate", 40, 80, 10, DARKGRAY)
    DrawText("- R to reset Zoom and Rotation", 40, 100, 10, DARKGRAY)
  end
end

CloseWindow()
