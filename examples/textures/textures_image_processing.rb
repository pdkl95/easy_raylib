#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

ImageProcess = [
  :none,
  :color_grayscale,
  :color_tint,
  :color_invert,
  :color_contrast,
  :color_brightness,
  :gaussian_blur,
  :flip_vertical,
  :flip_horizontal
]

processText  = [
  "NO PROCESSING",
  "COLOR GRAYSCALE",
  "COLOR TINT",
  "COLOR INVERT",
  "COLOR CONTRAST",
  "COLOR BRIGHTNESS",
  "GAUSSIAN BLUR",
  "FLIP VERTICAL",
  "FLIP HORIZONTAL"
]

NUM_PROCESSES = ImageProcess.length

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - image processing");

imOrigin = LoadImage(File.join(RESOURCES_DIR, "parrots.png"))
raise "LoadImage() failed" unless IsImageValid(imOrigin)
ImageFormat(imOrigin, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8)
texture = LoadTextureFromImage(imOrigin)
raise "LoadImage() failed" unless IsTextureValid(texture)

imCopy = ImageCopy(imOrigin)

currentProcess = 0
textureReload = false
mouseHoverRec = -1

toggleRecs = Array.new(NUM_PROCESSES) { Rectangle.new( 40.0, 0.0, 150.0, 30.0 )}

NUM_PROCESSES.times do |i|
  toggleRecs[i].y = 50.9 + (32.0 * i)
end

SetTargetFPS(60)

until WindowShouldClose()
  NUM_PROCESSES.times do |i|
    if CheckCollisionPointRec(GetMousePosition(), toggleRecs[i])
      mouseHoverRec = i
      if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
        currentProcess = i
        textureReload = true
      end
    else
      mouseHoverRec = -1
    end
  end

  if IsKeyPressed(KEY_DOWN)
    currentProcess += 1
    if currentProcess > (NUM_PROCESSES - 1)
      currentProcess = 0;
    end
    textureReload = true

  elsif IsKeyPressed(KEY_UP)
    currentProcess -= 1
    if currentProcess < 0
      currentProcess = NUM_PROCESSES - 1
    end
    textureReload = true
  end

  if textureReload
    UnloadImage(imCopy)
    imCopy = ImageCopy(imOrigin)

    case ImageProcess[currentProcess]
    when :none             then
    when :color_grayscale  then ImageColorGrayscale(imCopy)
    when :color_tint       then ImageColorTint(imCopy, GREEN)
    when :color_invert     then ImageColorInvert(imCopy)
    when :color_contrast   then ImageColorContrast(imCopy, -40)
    when :color_brightness then ImageColorBrightness(imCopy, -80)
    when :gaussian_blur    then ImageBlurGaussian(imCopy, 10)
    when :flip_vertical    then ImageFlipVertical(imCopy)
    when :flip_horizontal  then ImageFlipHorizontal(imCopy)
    else
      raise "unknown process: #{currentProcess}"
    end

    pixels = LoadImageColors(imCopy)
    UpdateTexture(texture, pixels)
    UnloadImageColors(pixels)

    textureReload = false
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("IMAGE PROCESSING:", 40, 30, 10, DARKGRAY);
      NUM_PROCESSES.times do |i|
      hover = (i == currentProcess) || (i == mouseHoverRec)
      DrawRectangleRec(toggleRecs[i],
                       hover ? SKYBLUE : LIGHTGRAY)

      DrawRectangleLines(toggleRecs[i].x,     toggleRecs[i].y,
                         toggleRecs[i].width, toggleRecs[i].height,
                         hover ? BLUE : GRAY)

      DrawText(processText[i],
               ( toggleRecs[i].x + toggleRecs[i].width/2.0 - MeasureText(processText[i], 10) / 2.0 ),
               toggleRecs[i].y + 11,
               10,
               hover ? DARKBLUE : DARKGRAY)
    end

    DrawTexture(texture,
                screenWidth      - texture.width - 60,
                screenHeight / 2 - texture.height / 2,
                WHITE)

    DrawRectangleLines(screenWidth - texture.width - 60,
                       screenHeight/2 - texture.height/2,
                       texture.width,
                       texture.height,
                       BLACK)
  end
end

UnloadTexture(texture)
UnloadImage(imOrigin)
UnloadImage(imCopy)
CloseWindow()

