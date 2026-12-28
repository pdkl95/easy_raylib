#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

MAX_FRAME_SPEED = 15
MIN_FRAME_SPEED =  1

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - sprite animation")

scarfy = LoadTexture(File.join(RESOURCES_DIR, "scarfy.png"))

position = Vector2.new( 350.0, 280.0 )
frameRec = Rectangle.new( 0.0, 0.0, scarfy.width.to_f/6.0, scarfy.height.to_f )
currentFrame = 0

framesCounter = 0
framesSpeed = 8        # Number of spritesheet frames shown by second


SetTargetFPS(60)

until WindowShouldClose()
  framesCounter +=1

  if framesCounter >= (60/framesSpeed)
    framesCounter = 0
    currentFrame += 1

    currentFrame = 0 if currentFrame > 5

    frameRec.x = currentFrame.to_f*scarfy.width.to_f/6.0
  end

  # Control frames speed
  if IsKeyPressed(KEY_RIGHT)
    framesSpeed += 1
  elsif IsKeyPressed(KEY_LEFT)
    framesSpeed -= 1
  end

  if framesSpeed > MAX_FRAME_SPEED
    framesSpeed = MAX_FRAME_SPEED
  elsif framesSpeed < MIN_FRAME_SPEED
    framesSpeed = MIN_FRAME_SPEED
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)
     DrawTexture(scarfy, 15, 40, WHITE);

     DrawRectangleLines(15, 40, scarfy.width, scarfy.height, LIME)
     DrawRectangleLines(15 + frameRec.x, 40 + frameRec.y, frameRec.width, frameRec.height, RED)

     DrawText("FRAME SPEED: ", 165, 210, 10, DARKGRAY)
     DrawText("%02i FPS" % framesSpeed, 575, 210, 10, DARKGRAY)
     DrawText("PRESS RIGHT/LEFT KEYS to CHANGE SPEED!", 290, 240, 10, DARKGRAY)

     MAX_FRAME_SPEED.times do |i|
       if i < framesSpeed
         DrawRectangle(250 + 21*i, 205, 20, 20, RED)
       end
       DrawRectangleLines(250 + 21*i, 205, 20, 20, MAROON)
     end

     DrawTextureRec(scarfy, frameRec, position, WHITE)  # Draw part of the texture

     DrawText("(c) Scarfy sprite by Eiden Marsal", screenWidth - 200, screenHeight - 20, 10, GRAY)
  end
end

UnloadTexture(scarfy)

CloseWindow()
