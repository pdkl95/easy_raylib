#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - image drawing")

cat = LoadImage(File.join(RESOURCES_DIR, "cat.png"))           # Load image in CPU memory (RAM)
ImageCrop(cat, Rectangle.new( 100, 10, 280, 380 ))             # Crop an image piece
ImageFlipHorizontal(cat);                                      # Flip cropped image horizontally
ImageResize(cat, 150, 200);                                    # Resize flipped-cropped image

parrots = LoadImage(File.join(RESOURCES_DIR, "parrots.png"))   # Load image in CPU memory (RAM)

# Draw one image over the other with a scaling of 1.5f
ImageDrawImagePro(parrots, cat, Rectangle.new( 0, 0, cat.width, cat.height ), Rectangle.new( 30, 40, cat.width*1.5, cat.height*1.5 ), Vector2.zero, 0.0, WHITE)
ImageCrop(parrots, Rectangle.new( 0, 50, parrots.width, parrots.height - 100 )) # Crop resulting image

# Draw on the image with a few image draw methods
ImageDrawPixel(parrots, 10, 10, RAYWHITE)
ImageDrawCircleLines(parrots, 10, 10, 5, RAYWHITE)
ImageDrawRectangle(parrots, 5, 20, 10, 10, RAYWHITE)

UnloadImage(cat)       # Unload image from RAM

# Load custom font for drawing on image
font = LoadFont(File.join(RESOURCES_DIR, "custom_jupiter_crash.png"))

# Draw over image using custom font
ImageDrawTextEx(parrots, font, "PARROTS & CAT", Vector2.new( 300, 230 ), font.baseSize, -2, WHITE)

UnloadFont(font)       # Unload custom font (already drawn used on image)

texture = LoadTextureFromImage(parrots)   # Image converted to texture, uploaded to GPU memory (VRAM)
UnloadImage(parrots)   # Once image has been converted to texture and uploaded to VRAM, it can be unloaded from RAM

SetTargetFPS(60)

until WindowShouldClose()


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTexture(texture, screenWidth/2 - texture.width/2, screenHeight/2 - texture.height/2 - 40, WHITE)
    DrawRectangleLines(screenWidth/2 - texture.width/2, screenHeight/2 - texture.height/2 - 40, texture.width, texture.height, DARKGRAY)

    DrawText("We are drawing only one texture from various images composed!", 240, 350, 10, DARKGRAY)
    DrawText("Source images have been cropped, scaled, flipped and copied one over the other.", 190, 370, 10, DARKGRAY)

  end
end

UnloadTexture(texture)

CloseWindow()
