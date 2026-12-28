#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - image kernel")

image = LoadImage(File.join(RESOURCES_DIR, "cat.png"))  # Loaded in CPU memory (RAM)

gaussiankernel = [
  1.0,  2.0,  1.0,
  2.0,  4.0,  2.0,
  1.0,  2.0,  1.0
]

sobelkernel = [
  1.0,  0.0, -1.0,
  2.0,  0.0, -2.0,
  1.0,  0.0, -1.0
]

sharpenkernel = [
  0.0, -1.0,  0.0,
 -1.0,  5.0, -1.0,
  0.0, -1.0,  0.0
]

def normalizeKernel(kernel, size)
  sum = 0.0
  size.times do |i|
    sum += kernel[i]
  end

  if sum != 0.0
    size.times do |i|
      kernel[i] /= sum
    end
  end
end

normalizeKernel(gaussiankernel, 9)
normalizeKernel(sharpenkernel, 9)
normalizeKernel(sobelkernel, 9)

catSharpend = ImageCopy(image)
ImageKernelConvolution(catSharpend, sharpenkernel, 9)

catSobel = ImageCopy(image)
ImageKernelConvolution(catSobel, sobelkernel, 9)

catGaussian = ImageCopy(image)
6.times do
  ImageKernelConvolution(catGaussian, gaussiankernel, 9);
end

ImageCrop(image,       Rectangle.new( 0, 0, 200, 450 ))
ImageCrop(catGaussian, Rectangle.new( 0, 0, 200, 450 ))
ImageCrop(catSobel,    Rectangle.new( 0, 0, 200, 450 ))
ImageCrop(catSharpend, Rectangle.new( 0, 0, 200, 450 ))

# Images converted to texture, GPU memory (VRAM)
texture            = LoadTextureFromImage(image)
catSharpendTexture = LoadTextureFromImage(catSharpend)
catSobelTexture    = LoadTextureFromImage(catSobel)
catGaussianTexture = LoadTextureFromImage(catGaussian)

# Once images have been converted to texture and uploaded to VRAM,
# they can be unloaded from RAM
UnloadImage(image)
UnloadImage(catGaussian)
UnloadImage(catSobel)
UnloadImage(catSharpend)


SetTargetFPS(60)

until WindowShouldClose()


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTexture(catSharpendTexture, 0, 0, WHITE)
    DrawTexture(catSobelTexture, 200, 0, WHITE)
    DrawTexture(catGaussianTexture, 400, 0, WHITE)
    DrawTexture(texture, 600, 0, WHITE)
  end
end

UnloadTexture(texture)
UnloadTexture(catGaussianTexture)
UnloadTexture(catSobelTexture)
UnloadTexture(catSharpendTexture)

CloseWindow()
