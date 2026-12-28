#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

NUM_FRAMES_PER_LINE = 5
NUM_LINES           = 5

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - sprite explosion")

InitAudioDevice()

# Load explosion sound
fxBoom = LoadSound(File.join(RESOURCES_DIR, "boom.wav"))

# Load explosion texture
explosion = LoadTexture(File.join(RESOURCES_DIR, "explosion.png"))

# Init variables for animation
frameWidth  = explosion.width.to_f / NUM_FRAMES_PER_LINE
frameHeight = explosion.height.to_f / NUM_LINES
currentFrame = 0
currentLine  = 0

frameRec = Rectangle.new( 0, 0, frameWidth, frameHeight )
position = Vector2.new( 0.0, 0.0 )

active = false
framesCounter = 0

SetTargetFPS(60)

until WindowShouldClose()
  # Check for mouse button pressed and activate explosion (if not active)
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && !active
    position = GetMousePosition()
    active = true

    position.x -= frameWidth  / 2.0
    position.y -= frameHeight / 2.0

    PlaySound(fxBoom)
  end

  # Compute explosion animation frames
  if active
    framesCounter += 1

    if framesCounter > 2
      currentFrame += 1

      if currentFrame >= NUM_FRAMES_PER_LINE
        currentFrame = 0
        currentLine += 1

        if currentLine >= NUM_LINES
          currentLine = 0
          active = false
        end
      end

      framesCounter = 0
    end
  end

  frameRec.x = frameWidth*currentFrame
  frameRec.y = frameHeight*currentLine

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw explosion required frame rectangle
    DrawTextureRec(explosion, frameRec, position, WHITE) if active
  end
end

UnloadTexture(explosion)
UnloadSound(fxBoom)

CloseAudioDevice()

CloseWindow()
