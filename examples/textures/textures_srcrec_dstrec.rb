#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - srcrec dstrec")

scarfy = LoadTexture(File.join(RESOURCES_DIR, "scarfy.png"))

frameWidth = scarfy.width/6
frameHeight = scarfy.height

# Source rectangle (part of the texture to use for drawing)
sourceRec = Rectangle.new( 0.0, 0.0, frameWidth.to_f, frameHeight.to_f )

# Destination rectangle (screen rectangle where drawing part of texture)
destRec = Rectangle.new( screenWidth/2.0, screenHeight/2.0, frameWidth*2.0, frameHeight*2.0 )

# Origin of the texture (rotation/scale point), it's relative to destination rectangle size
origin = Vector2.new( frameWidth.to_f, frameHeight.to_f )

rotation = 0

SetTargetFPS(60)

until WindowShouldClose()
  rotation += 1

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # NOTE: Using DrawTexturePro() we can easily rotate and scale the part of the texture we draw
    # sourceRec defines the part of the texture we use for drawing
    # destRec defines the rectangle where our texture part will fit (scaling it to fit)
    # origin defines the point of the texture used as reference for rotation and scaling
    # rotation defines the texture rotation (using origin as rotation point)
    DrawTexturePro(scarfy, sourceRec, destRec, origin, rotation.to_f, WHITE)

    DrawLine(destRec.x.to_i, 0, destRec.x.to_i, screenHeight, GRAY)
    DrawLine(0, destRec.y.to_i, screenWidth, destRec.y.to_i, GRAY)

    DrawText("(c) Scarfy sprite by Eiden Marsal", screenWidth - 200, screenHeight - 20, 10, GRAY)
  end
end

UnloadTexture(scarfy)

CloseWindow()
