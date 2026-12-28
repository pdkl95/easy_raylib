#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - format text")

score = 100020
hiscore = 200450
lives = 5

SetTargetFPS(60)

until WindowShouldClose()


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Score: %08i" % score, 200, 80, 20, RED)

    DrawText("HiScore: %08i" % hiscore, 200, 120, 20, GREEN)

    DrawText("Lives: %02i" % lives, 200, 160, 40, BLUE)

    DrawText("Elapsed Time: %02.02f ms" % (GetFrameTime()*1000), 200, 220, 20, BLACK)
  end
end

CloseWindow()
