#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib


screenWidth  = 800
screenHeight = 450
imageWidth   = 800
$imageWidth   = imageWidth
imageHeight  = 800/2

drawRuleStartX       = 585
drawRuleStartY       = 10
drawRuleSpacing      = 15
drawRuleGroupSpacing = 50
drawRuleSize         = 14
drawRuleInnerSize    = 10

presetsSizeX = 42
presetsSizeY = 22

linesUpdatedPerFrame = 4

def ComputeLine(image, line, rule)
  (1...($imageWidth - 1)).each do |i|
    v1 = GetImageColor(image, i - 1, line - 1).r
    v2 = GetImageColor(image, i,     line - 1).r
    v3 = GetImageColor(image, i + 1, line - 1).r

    b1 = (v1 < 5) ? 4 : 0
    b2 = (v2 < 5) ? 2 : 0
    b3 = (v3 < 5) ? 1 : 0

    prevValue = b1 + b2 + b3
    currValue = (rule & (1 << prevValue))

    ImageDrawPixel(image, i, line, (currValue > 0)? BLACK : WHITE)
  end
end

InitWindow(screenWidth, screenHeight, "raylib [textures] example - cellular automata")
image = GenImageColor(imageWidth, imageHeight, RAYWHITE)
ImageDrawPixel(image, imageWidth/2,0, BLACK)

texture = LoadTextureFromImage(image)

presetValues = [ 18, 30, 60, 86, 102, 124, 126, 150, 182, 225 ]
presetsCount = presetValues.length

rule = 30
line = 1

SetTargetFPS(60)

until WindowShouldClose()
  mouse = GetMousePosition()
  mouseInCell = -1

  8.times do |i|
    cellX = drawRuleStartX - drawRuleGroupSpacing*i + drawRuleSpacing
    cellY = drawRuleStartY + drawRuleSpacing
    if (mouse.x >= cellX) && (mouse.x <= cellX + drawRuleSize) && (mouse.y >= cellY) && (mouse.y <= cellY + drawRuleSize)
      mouseInCell = i
    end
  end

  if mouseInCell < 0
    presetsCount.times do |i|
      cellX = 4 + (presetsSizeX + 2)*(i/2)
      cellY = 2 + (presetsSizeY + 2)*(i%2)
      if (mouse.x >= cellX) && (mouse.x <= cellX + presetsSizeX) && (mouse.y >= cellY) && (mouse.y <= cellY + presetsSizeY)
        mouseInCell = i + 8
      end
    end
  end

  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && (mouseInCell >= 0)
    if mouseInCell < 8
      rule ^= (1 << mouseInCell)
    else
      rule = presetValues[mouseInCell - 8]
      ImageClearBackground(image, RAYWHITE)
      ImageDrawPixel(image, imageWidth/2, 0, BLACK)
      line = 1
    end
  end

  if line < imageHeight
    i = 0
    while (i < linesUpdatedPerFrame) && (line + i < imageHeight)
      ComputeLine(image, line + i, rule)
      i += 1
    end

    line += linesUpdatedPerFrame

    UpdateTexture(texture, image.data)

  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)
    DrawTexture(texture, 0, screenHeight - imageHeight, WHITE)

    presetsCount.times do |i|
      DrawText("%i" % presetValues[i], 8 + (presetsSizeX + 2)*(i/2), 4 + (presetsSizeY + 2)*(i%2), 20, GRAY)
      DrawRectangleLines(4 + (presetsSizeX + 2)*(i/2), 2 + (presetsSizeY + 2)*(i%2), presetsSizeX, presetsSizeY, BLUE)

      if mouseInCell == i + 8
        DrawRectangleLinesEx(Rectangle.new( 2 + (presetsSizeX + 2.0)*(i/2),
                                            (presetsSizeY + 2.0)*(i%2),
                                            presetsSizeX + 4.0,
                                            presetsSizeY + 4.0), 3, RED);
      end
    end

    8.times do |i|
      3.times do |j|
        DrawRectangleLines(drawRuleStartX - drawRuleGroupSpacing * i + drawRuleSpacing * j,
                           drawRuleStartY, drawRuleSize, drawRuleSize, GRAY)
        if (i & (4 >> j)) > 0
          DrawRectangle(drawRuleStartX + 2 - drawRuleGroupSpacing * i + drawRuleSpacing * j,
                        drawRuleStartY + 2, drawRuleInnerSize, drawRuleInnerSize, BLACK);
        end
      end

      DrawRectangleLines(drawRuleStartX - drawRuleGroupSpacing * i + drawRuleSpacing,
                         drawRuleStartY + drawRuleSpacing, drawRuleSize, drawRuleSize, BLUE);

      if (rule & (1 << i)) > 0
        DrawRectangle(drawRuleStartX + 2 - drawRuleGroupSpacing * i + drawRuleSpacing,
                      drawRuleStartY + 2 + drawRuleSpacing,
                      drawRuleInnerSize, drawRuleInnerSize, BLACK)
      end

      if (mouseInCell == i)
        rec = Rectangle.new(drawRuleStartX - drawRuleGroupSpacing * i + drawRuleSpacing - 2.0,
                            drawRuleStartY + drawRuleSpacing - 2.0,
                            drawRuleSize + 4.0,
                            drawRuleSize + 4.0)
        DrawRectangleLinesEx(rec, 3, RED);
      end
    end

    DrawText("RULE: %i" % rule, drawRuleStartX + drawRuleSpacing*4, drawRuleStartY + 1, 30, GRAY)
  end
end

UnloadTexture(texture)
CloseWindow()

