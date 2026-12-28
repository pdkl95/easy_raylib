#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_WINDOW_HIGHDPI | FLAG_WINDOW_RESIZABLE)
InitWindow(screenWidth, screenHeight, "raylib [core] example - highdpi demo")
SetWindowMinSize(450, 450)

logicalGridDescY = 120
logicalGridLabelY = logicalGridDescY + 30
logicalGridTop = logicalGridLabelY + 30
logicalGridBottom = logicalGridTop + 80
pixelGridTop = logicalGridBottom - 20
pixelGridBottom = pixelGridTop + 80
pixelGridLabelY = pixelGridBottom + 30
pixelGridDescY = pixelGridLabelY + 30
cellSize = 50
cellSizePx = cellSize.to_f

SetTargetFPS(60)

def DrawTextCenter(text, x, y, fontSize, color)
  size = MeasureTextEx(GetFontDefault(), text, fontSize, 3)
  pos = Vector2.new( x - size.x/2, y - size.y/2 )
  DrawTextEx(GetFontDefault(), text, pos, fontSize, 3, color)
end

until WindowShouldClose()
  monitorCount = GetMonitorCount()

  if (monitorCount > 1) && IsKeyPressed(KEY_N)
    SetWindowMonitor((GetCurrentMonitor() + 1) % monitorCount)
  end

  currentMonitor = GetCurrentMonitor()
  dpiScale = GetWindowScaleDPI()
  cellSizePx = cellSize.to_f / dpiScale.x

  rect_color = Color.new( 0, 121, 241, 100 )

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    windowCenter = GetScreenWidth() / 2
    DrawTextCenter("Dpi Scale: %f" % dpiScale.x, windowCenter, 30, 40, DARKGRAY)
    DrawTextCenter(TextFormat("Monitor: %d/%d ([N] next monitor)", currentMonitor+1, monitorCount), windowCenter, 70, 20, LIGHTGRAY)
    DrawTextCenter("Window is %d \"logical points\" wide" % GetScreenWidth(), windowCenter, logicalGridDescY, 20, ORANGE)

    odd = true
    i = cellSize
    while i < GetScreenWidth() do
      DrawRectangle(i, logicalGridTop, cellSize, logicalGridBottom-logicalGridTop, ORANGE) if odd

      DrawTextCenter(i.to_s, i, logicalGridLabelY, 10, LIGHTGRAY)
      DrawLine(i, logicalGridLabelY + 10, i, logicalGridBottom, GRAY)
      i += cellSize
      odd = !odd
    end

    odd = true
    minTextSpace = 30
    lastTextX = -minTextSpace
    i = cellSize
    while i < GetRenderWidth() do
      x = i.to_f / dpiScale.x
      DrawRectangle(x, pixelGridTop, cellSizePx, pixelGridBottom - pixelGridTop, rect_color) if odd

      DrawLine(x, pixelGridTop, i.to_f / dpiScale.x, pixelGridLabelY - 10, GRAY)

      if (x - lastTextX) >= minTextSpace
        DrawTextCenter(i.to_s, x, pixelGridLabelY, 10, LIGHTGRAY)
        lastTextX = x
      end
      i += cellSize
      odd = !odd
    end

    DrawTextCenter("Window is %d \"physical pixels\" wide" % GetRenderWidth(), windowCenter, pixelGridDescY, 20, BLUE)

    text = "Can you see this?"
    size = MeasureTextEx(GetFontDefault(), text, 20, 3)
    pos = Vector2.new( GetScreenWidth()  - size.x - 5,
                       GetScreenHeight() - size.y - 5 )
    DrawTextEx(GetFontDefault(), text, pos, 20, 3, LIGHTGRAY)
  end
end

CloseWindow()
