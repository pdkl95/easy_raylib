#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - sprite stacking")

booth = LoadTexture(File.join(RESOURCES_DIR, "booth.png"))

stackScale = 3.0      # Overall scale of the stacked sprite
stackSpacing = 2.0    # Vertical spacing between each layer
stackCount = 122      # Number of layers, used for calculating the size of a single slice
rotationSpeed = 30.0  # Stacked sprites rotation speed
rotation = 0.0        # Current rotation of the stacked sprite
speedChange = 0.25    # Amount speed will change by when the user presses A/D

SetTargetFPS(60)

until WindowShouldClose()
  # Use mouse wheel to affect stack separation
  stackSpacing += GetMouseWheelMove() * 0.1
  stackSpacing = Clamp(stackSpacing, 0.0, 5.0)

  # Add a positive/negative offset to spin right/left at different speeds
  if IsKeyDown(KEY_LEFT) || IsKeyDown(KEY_A)
    rotationSpeed -= speedChange
  end
  if IsKeyDown(KEY_RIGHT) || IsKeyDown(KEY_D)
    rotationSpeed += speedChange
  end

  rotation += rotationSpeed * GetFrameTime()

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Get the size of a single slice
    frameWidth  = booth.width.to_f
    frameHeight = booth.height.to_f / stackCount

    # Get the scaled resolution to draw at
    scaledWidth  = frameWidth  * stackScale
    scaledHeight = frameHeight * stackScale

    # Draw the stacked sprite, rotated to the correct angle,
    # with an vertical offset applied based on its y location
    i = stackCount - 1
    while i >= 0
      # Center vertically
      source = Rectangle.new(
        0.0,
        i.to_f * frameHeight,
        frameWidth,
        frameHeight
      )
      dest = Rectangle.new(
        screenWidth/2.0,
        (screenHeight/2.0) + (i*stackSpacing) - (stackSpacing*stackCount/2.0),
        scaledWidth,
        scaledHeight
      )
      origin = Vector2.new( scaledWidth/2.0, scaledHeight/2.0 )

      DrawTexturePro(booth, source, dest, origin, rotation, WHITE)

      i -= 1
    end

    DrawText("A/D to spin\nmouse wheel to change separation (aka 'angle')", 10, 10, 20, DARKGRAY)
    DrawText("current spacing: %.01f" % stackSpacing, 10, 50, 20, DARKGRAY)
    DrawText("current speed: %.02f" % rotationSpeed, 10, 70, 20, DARKGRAY)
    DrawText("redbooth model (c) kluchek under cc 4.0", 10, 420, 20, DARKGRAY)
  end
end

CloseWindow()
