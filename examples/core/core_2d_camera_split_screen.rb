#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

PLAYER_SIZE = 40

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 2d camera split screen")

player1 = Rectangle.new 200, 200, PLAYER_SIZE, PLAYER_SIZE
player2 = Rectangle.new 250, 200, PLAYER_SIZE, PLAYER_SIZE

camera1 = Camera2D.new
camera1.target = Vector2.new.copy(player1)
camera1.offset = Vector2.new(200.0, 200.0)
camera1.rotation = 0.0
camera1.zoom = 1.0

camera2 = Camera2D.new
camera2.target = Vector2.new.copy(player2)
camera2.offset = Vector2.new(200.0, 200.0)
camera2.rotation = 0.0
camera2.zoom = 1.0

screenCamera1 = LoadRenderTexture(screenWidth/2, screenHeight)
screenCamera2 = LoadRenderTexture(screenWidth/2, screenHeight)

splitScreenRect = Rectangle.new( 0.0,
                                 0.0,
                                 screenCamera1.texture.width,
                                 -screenCamera1.texture.height )

dst_position1 = Vector2.new(0, 0)
dst_position2 = Vector2.new(screenWidth/2.0, 0)

SetTargetFPS(60)

until WindowShouldClose()

  if    IsKeyDown(KEY_D)     then player1.x += 3.0
  elsif IsKeyDown(KEY_A)     then player1.x -= 3.0
  end
  if    IsKeyDown(KEY_S)     then player1.y += 3.0
  elsif IsKeyDown(KEY_W)     then player1.y -= 3.0
  end

  if    IsKeyDown(KEY_RIGHT) then player2.x += 3.0
  elsif IsKeyDown(KEY_LEFT)  then player2.x -= 3.0
  end
  if    IsKeyDown(KEY_UP)    then player2.y -= 3.0
  elsif IsKeyDown(KEY_DOWN)  then player2.y += 3.0
  end

  camera1.target.copy(player1)
  camera2.target.copy(player2)

  BeginTextureMode(screenCamera1) do
    ClearBackground(RAYWHITE)

    BeginMode2D(camera1) do
      (screenWidth/PLAYER_SIZE + 1).times do |i|
        DrawLine(PLAYER_SIZE*i, 0, PLAYER_SIZE*i, screenHeight, LIGHTGRAY)
      end

      (screenHeight/PLAYER_SIZE + 1).times do |i|
        DrawLine(0, PLAYER_SIZE * i, screenWidth, PLAYER_SIZE*i, LIGHTGRAY);
      end

      (screenWidth/PLAYER_SIZE).times do |i|
        (screenHeight/PLAYER_SIZE).times do |j|
          DrawText("[%i,%i]" % [i,j], 10 + PLAYER_SIZE*i, 15 + PLAYER_SIZE*j, 10, LIGHTGRAY)
        end
      end

      DrawRectangleRec(player1, RED)
      DrawRectangleRec(player2, BLUE)
    end

    DrawRectangle(0, 0, GetScreenWidth()/2, 30, Fade(RAYWHITE, 0.6))
    DrawText("PLAYER1: W/S/A/D to move", 10, 10, 10, MAROON)
  end

  BeginTextureMode(screenCamera2) do
    ClearBackground(RAYWHITE)

    BeginMode2D(camera2) do
      (screenWidth/PLAYER_SIZE + 1).times do |i|
        DrawLine(PLAYER_SIZE*i, 0, PLAYER_SIZE*i, screenHeight, LIGHTGRAY)
      end

      (screenHeight/PLAYER_SIZE + 1).times do |i|
        DrawLine(0, PLAYER_SIZE * i, screenWidth, PLAYER_SIZE*i, LIGHTGRAY);
      end

      (screenWidth/PLAYER_SIZE).times do |i|
        (screenHeight/PLAYER_SIZE).times do |j|
          DrawText("[%i,%i]" % [i, j], 10 + PLAYER_SIZE*i, 15 + PLAYER_SIZE*j, 10, LIGHTGRAY)
        end
      end

      DrawRectangleRec(player1, RED)
      DrawRectangleRec(player2, BLUE)
    end

    DrawRectangle(0, 0, GetScreenWidth()/2, 30, Fade(RAYWHITE, 0.6))
    DrawText("PLAYER2: UP/DOWN/LEFT/RIGHT to move", 10, 10, 10, DARKBLUE)
  end

  BeginDrawing() do
    ClearBackground(BLACK)

    DrawTextureRec(screenCamera1.texture, splitScreenRect, dst_position1, WHITE)
    DrawTextureRec(screenCamera2.texture, splitScreenRect, dst_position2, WHITE)

    DrawRectangle(GetScreenWidth()/2 - 2, 0, 4, GetScreenHeight(), LIGHTGRAY)
  end
end

UnloadRenderTexture(screenCamera1)
UnloadRenderTexture(screenCamera2)

CloseWindow()
