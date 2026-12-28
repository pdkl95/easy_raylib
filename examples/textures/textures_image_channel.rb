#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - image channel")


fudesumiImage = LoadImage(File.join(RESOURCES_DIR, "fudesumi.png"))

imageAlpha = ImageFromChannel(fudesumiImage, 3)
ImageAlphaMask(imageAlpha, imageAlpha)

imageRed = ImageFromChannel(fudesumiImage, 0)
ImageAlphaMask(imageRed, imageAlpha)

imageGreen = ImageFromChannel(fudesumiImage, 1)
ImageAlphaMask(imageGreen, imageAlpha)

imageBlue = ImageFromChannel(fudesumiImage, 2)
ImageAlphaMask(imageBlue, imageAlpha)

backgroundImage = GenImageChecked(screenWidth, screenHeight, screenWidth/20, screenHeight/20, ORANGE, YELLOW)

fudesumiTexture   = LoadTextureFromImage(fudesumiImage)
textureAlpha      = LoadTextureFromImage(imageAlpha)
textureRed        = LoadTextureFromImage(imageRed)
textureGreen      = LoadTextureFromImage(imageGreen)
textureBlue       = LoadTextureFromImage(imageBlue)
backgroundTexture = LoadTextureFromImage(backgroundImage)

UnloadImage(fudesumiImage)
UnloadImage(imageAlpha)
UnloadImage(imageRed)
UnloadImage(imageGreen)
UnloadImage(imageBlue)
UnloadImage(backgroundImage)


fudesumiRec = Rectangle.new( 0, 0, fudesumiImage.width, fudesumiImage.height )

fudesumiPos = Rectangle.new(  50,  10, fudesumiImage.width*0.8, fudesumiImage.height*0.8 )
     redPos = Rectangle.new( 410,  10, fudesumiPos.width/2.0, fudesumiPos.height/2.0 )
   greenPos = Rectangle.new( 600,  10, fudesumiPos.width/2.0, fudesumiPos.height/2.0 )
    bluePos = Rectangle.new( 410, 230, fudesumiPos.width/2.0, fudesumiPos.height/2.0 )
   alphaPos = Rectangle.new( 600, 230, fudesumiPos.width/2.0, fudesumiPos.height/2.0 )


SetTargetFPS(60)

vec2zero = Vector2.zero

until WindowShouldClose()

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTexture(backgroundTexture, 0, 0, WHITE)
    DrawTexturePro(fudesumiTexture, fudesumiRec, fudesumiPos, vec2zero, 0, WHITE)

    DrawTexturePro(textureRed, fudesumiRec, redPos, vec2zero, 0, RED)
    DrawTexturePro(textureGreen, fudesumiRec, greenPos, vec2zero, 0, GREEN)
    DrawTexturePro(textureBlue, fudesumiRec, bluePos, vec2zero, 0, BLUE)
    DrawTexturePro(textureAlpha, fudesumiRec, alphaPos, vec2zero, 0, WHITE)
  end
end

CloseWindow()
