#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

MAX_TEXTURES = 4

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - color correction")

texture = [
  "parrots.png",
  "cat.png",
  "mandrill.png",
  "fudesumi.png"
].map do |filename|
  LoadTexture(File.join(RESOURCES_DIR, filename))
end

shdrColorCorrection = LoadShader(0, File.join(SHADER_DIR, "color_correction.fs"))

imageIndex = 0
resetButtonClicked = 0

contrast = 0.0.to_mut
saturation = 0.0.to_mut
brightness = 0.0.to_mut

# Get shader locations
contrastLoc = GetShaderLocation(shdrColorCorrection, "contrast")
saturationLoc = GetShaderLocation(shdrColorCorrection, "saturation")
brightnessLoc = GetShaderLocation(shdrColorCorrection, "brightness")

# Set shader values (they can be changed later)
SetShaderValue(shdrColorCorrection, contrastLoc, contrast, SHADER_UNIFORM_FLOAT)
SetShaderValue(shdrColorCorrection, saturationLoc, saturation, SHADER_UNIFORM_FLOAT)
SetShaderValue(shdrColorCorrection, brightnessLoc, brightness, SHADER_UNIFORM_FLOAT)

SetTargetFPS(60)

until WindowShouldClose()
  # Select texture to draw
  if IsKeyPressed(KEY_ONE)
    imageIndex = 0
  elsif IsKeyPressed(KEY_TWO)
    imageIndex = 1
  elsif IsKeyPressed(KEY_THREE)
    imageIndex = 2
  elsif IsKeyPressed(KEY_FOUR)
    imageIndex = 3
  end
  imageIndex = imageIndex.to_mut

  # Reset values to 0
  if IsKeyPressed(KEY_R) || resetButtonClicked
    contrast = 0.0.to_mut
    saturation = 0.0.to_mut
    brightness = 0.0.to_mut
  end

  # Send the values to the shader
  SetShaderValue(shdrColorCorrection, contrastLoc, contrast, SHADER_UNIFORM_FLOAT)
  SetShaderValue(shdrColorCorrection, saturationLoc, saturation, SHADER_UNIFORM_FLOAT)
  SetShaderValue(shdrColorCorrection, brightnessLoc, brightness, SHADER_UNIFORM_FLOAT)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shdrColorCorrection) do
      DrawTexture(texture[imageIndex],
                  580/2 - texture[imageIndex].width/2,
                  GetScreenHeight()/2 - texture[imageIndex].height/2,
                  WHITE)
    end

    DrawLine(580, 0, 580, GetScreenHeight(), Color.new( 218, 218, 218, 255 ))
    DrawRectangle(580, 0, GetScreenWidth(), GetScreenHeight(), Color.new( 232, 232, 232, 255 ))

    # Draw UI info text
    DrawText("Color Correction", 585, 40, 20, GRAY)

    DrawText("Picture", 602, 75, 10, GRAY)
    DrawText("Press [1] - [4] to Change Picture", 600, 230, 8, GRAY)
    DrawText("Press [R] to Reset Values", 600, 250, 8, GRAY)

    # Draw GUI controls
    #------------------------------------------------------------------------------
    GuiToggleGroup(Rectangle.new( 645, 70, 20, 20 ), "1;2;3;4", imageIndex)

    GuiSliderBar(Rectangle.new( 645, 100, 120, 20 ), "Contrast", "%.0f" % contrast, contrast, -100.0, 100.0)
    GuiSliderBar(Rectangle.new( 645, 130, 120, 20 ), "Saturation", "%.0f" % saturation, saturation, -100.0, 100.0)
    GuiSliderBar(Rectangle.new( 645, 160, 120, 20 ), "Brightness", "%.0f" % brightness, brightness, -100.0, 100.0)

    resetButtonClicked = GuiButton(Rectangle.new( 645, 190, 40, 20 ), "Reset")
    #------------------------------------------------------------------------------

    DrawFPS(710, 10)
  end
end

texture.each do |tex|
  UnloadTexture(tex)
end

UnloadShader(shdrColorCorrection)

CloseWindow()
