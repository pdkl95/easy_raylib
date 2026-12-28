#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - font filters")

msg = "Loaded Font"

font_file = File.join(RESOURCES_DIR, "KAISG.ttf")

if ARGV.length > 0
  font_file = ARGV.first
end

unless File.readable?(font_file)
  raise "Cannot read font file \"#{font_file}\""
end

font = LoadFontEx(font_file, 96, nil, 0)

GenTextureMipmaps(font.texture)

fontSize = font.baseSize.to_f
fontPosition = Vector2.new( 40.0, screenHeight/2.0 - 80.0 )
textSize = Vector2.new( 0.0, 0.0 )

SetTextureFilter(font.texture, TEXTURE_FILTER_POINT)
currentFontFilter = 0

SetTargetFPS(60)

until WindowShouldClose()
  fontSize += GetMouseWheelMove() * 4.0

  if IsKeyPressed(KEY_ONE)
    SetTextureFilter(font.texture, TEXTURE_FILTER_POINT)
    currentFontFilter = 0
  elsif IsKeyPressed(KEY_TWO)
    SetTextureFilter(font.texture, TEXTURE_FILTER_BILINEAR)
    currentFontFilter = 1
  elsif IsKeyPressed(KEY_THREE)
    SetTextureFilter(font.texture, TEXTURE_FILTER_TRILINEAR)
    currentFontFilter = 2
  end

  textSize = MeasureTextEx(font, msg, fontSize, 0)

  if IsKeyDown(KEY_LEFT)
    fontPosition.x -= 10
  elsif IsKeyDown(KEY_RIGHT)
    fontPosition.x += 10
  end

  if IsFileDropped()
    FilePathList droppedFiles = LoadDroppedFiles()

    if IsFileExtension(droppedFiles.paths[0], ".ttf")
      UnloadFont(font)
      font = LoadFontEx(droppedFiles.paths[0], fontSize.to_i, 0, 0)
    end

    UnloadDroppedFiles(droppedFiles)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)
    DrawText("Use mouse wheel to change font size", 20, 20, 10, GRAY)
    DrawText("Use KEY_RIGHT and KEY_LEFT to move text", 20, 40, 10, GRAY)
    DrawText("Use 1, 2, 3 to change texture filter", 20, 60, 10, GRAY)
    DrawText("Drop a new TTF font for dynamic loading", 20, 80, 10, DARKGRAY)

    DrawTextEx(font, msg, fontPosition, fontSize, 0, BLACK)

    DrawRectangle(0, screenHeight - 80, screenWidth, 80, LIGHTGRAY)
    DrawText(TextFormat("Font size: %02.02f", fontSize), 20, screenHeight - 50, 10, DARKGRAY)
    DrawText(TextFormat("Text size: [%02.02f, %02.02f]", textSize.x, textSize.y), 20, screenHeight - 30, 10, DARKGRAY)
    DrawText("CURRENT TEXTURE FILTER:", 250, 400, 20, GRAY)

    if currentFontFilter == 0
      DrawText("POINT", 570, 400, 20, BLACK)
    elsif currentFontFilter == 1
      DrawText("BILINEAR", 570, 400, 20, BLACK)
    elsif currentFontFilter == 2
      DrawText("TRILINEAR", 570, 400, 20, BLACK)
    end
  end
end

UnloadFont(font);

CloseWindow()
