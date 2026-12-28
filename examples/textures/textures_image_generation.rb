#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

NUM_TEXTURES = 9

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - image generation")

verticalGradient = GenImageGradientLinear(screenWidth, screenHeight, 0, RED, BLUE)
horizontalGradient = GenImageGradientLinear(screenWidth, screenHeight, 90, RED, BLUE)
diagonalGradient = GenImageGradientLinear(screenWidth, screenHeight, 45, RED, BLUE)
radialGradient = GenImageGradientRadial(screenWidth, screenHeight, 0.0, WHITE, BLACK)
squareGradient = GenImageGradientSquare(screenWidth, screenHeight, 0.0, WHITE, BLACK)
checked = GenImageChecked(screenWidth, screenHeight, 32, 32, RED, BLUE)
whiteNoise = GenImageWhiteNoise(screenWidth, screenHeight, 0.5)
perlinNoise = GenImagePerlinNoise(screenWidth, screenHeight, 50, 50, 4.0)
cellular = GenImageCellular(screenWidth, screenHeight, 32)

textures = [
  LoadTextureFromImage(verticalGradient),
  LoadTextureFromImage(horizontalGradient),
  LoadTextureFromImage(diagonalGradient),
  LoadTextureFromImage(radialGradient),
  LoadTextureFromImage(squareGradient),
  LoadTextureFromImage(checked),
  LoadTextureFromImage(whiteNoise),
  LoadTextureFromImage(perlinNoise),
  LoadTextureFromImage(cellular)
]

UnloadImage(verticalGradient)
UnloadImage(horizontalGradient)
UnloadImage(diagonalGradient)
UnloadImage(radialGradient)
UnloadImage(squareGradient)
UnloadImage(checked)
UnloadImage(whiteNoise)
UnloadImage(perlinNoise)
UnloadImage(cellular)

currentTexture = 0

SetTargetFPS(60)

while (!WindowShouldClose())
  if (IsMouseButtonPressed(MOUSE_BUTTON_LEFT) || IsKeyPressed(KEY_RIGHT))
    currentTexture = (currentTexture + 1) % NUM_TEXTURES
  end

  BeginDrawing()

  ClearBackground(RAYWHITE)

  DrawTexture(textures[currentTexture], 0, 0, WHITE)

  DrawRectangle(30, 400, 325, 30, Fade(SKYBLUE, 0.5))
  DrawRectangleLines(30, 400, 325, 30, Fade(WHITE, 0.5))
  DrawText("MOUSE LEFT BUTTON to CYCLE PROCEDURAL TEXTURES", 40, 410, 10, WHITE)

  case currentTexture
  when 0 then DrawText("VERTICAL GRADIENT", 560, 10, 20, RAYWHITE)
  when 1 then DrawText("HORIZONTAL GRADIENT", 540, 10, 20, RAYWHITE)
  when 2 then DrawText("DIAGONAL GRADIENT", 540, 10, 20, RAYWHITE)
  when 3 then DrawText("RADIAL GRADIENT", 580, 10, 20, LIGHTGRAY)
  when 4 then DrawText("SQUARE GRADIENT", 580, 10, 20, LIGHTGRAY)
  when 5 then DrawText("CHECKED", 680, 10, 20, RAYWHITE)
  when 6 then DrawText("WHITE NOISE", 640, 10, 20, RED)
  when 7 then DrawText("PERLIN NOISE", 640, 10, 20, RED)
  when 8 then DrawText("CELLULAR", 670, 10, 20, RAYWHITE)
  end

  EndDrawing()
end

textures.each do |tex|
  UnloadTexture(tex)
end

CloseWindow()

