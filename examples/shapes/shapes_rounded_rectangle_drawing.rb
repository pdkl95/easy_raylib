#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - rounded rectangle drawing")

roundness = 0.2.to_mut
width = 200.0.to_mut
height = 100.0.to_mut
segments = 0.0.to_mut
lineThick = 1.0.to_mut

drawRect = false.to_mut
drawRoundedRect = true.to_mut
drawRoundedLines = false.to_mut

SetTargetFPS(60)

width_rec     = Rectangle.new( 640,  40, 105, 20 )
height_rec    = Rectangle.new( 640,  70, 105, 20 )
roundness_rec = Rectangle.new( 640, 140, 105, 20 )
thickness_rec = Rectangle.new( 640, 170, 105, 20 )
segments_rec  = Rectangle.new( 640, 240, 105, 20 )

draw_rounded_rect_rec  = Rectangle.new( 640, 320, 20, 20 )
draw_rounded_lines_rec = Rectangle.new( 640, 350, 20, 20 )
draw_rect_rec          = Rectangle.new( 640, 380, 20, 20 )

until WindowShouldClose()
  rec = Rectangle.new(
    (GetScreenWidth().to_f - width - 250)/2,
    (GetScreenHeight() - height)/2.0,
    width,
    height
  )

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawLine(560, 0, 560, GetScreenHeight(), Fade(LIGHTGRAY, 0.6))
    DrawRectangle(560, 0, GetScreenWidth() - 500, GetScreenHeight(), Fade(LIGHTGRAY, 0.3))

    if drawRect.to_bool
      DrawRectangleRec(rec, Fade(GOLD, 0.6))
    end

    if drawRoundedRect.to_bool
      DrawRectangleRounded(rec, roundness, segments.to_i, Fade(MAROON, 0.2))
    end

    if drawRoundedLines.to_bool
      DrawRectangleRoundedLinesEx(rec, roundness, segments.to_i, lineThick, Fade(MAROON, 0.4))
    end

    # Draw GUI controls
    #------------------------------------------------------------------------------
    GuiSliderBar(width_rec, "Width", "%.2f" % width, width, 0, GetScreenWidth().to_f - 300)
    GuiSliderBar(height_rec, "Height", "%.2f" % height, height, 0, GetScreenHeight().to_f - 50)
    GuiSliderBar(roundness_rec, "Roundness", "%.2f" % roundness, roundness, 0.0, 1.0)
    GuiSliderBar(thickness_rec, "Thickness", "%.2f" % lineThick, lineThick, 0, 20)
    GuiSliderBar(segments_rec, "Segments", "%.2f" % segments, segments, 0, 60)

    GuiCheckBox(draw_rounded_rect_rec, "DrawRoundedRect", drawRoundedRect)
    GuiCheckBox(draw_rounded_lines_rec, "DrawRoundedLines", drawRoundedLines)
    GuiCheckBox(draw_rect_rec, "DrawRect", drawRect)
    #------------------------------------------------------------------------------

    DrawText("MODE: %s" % ((segments >= 4) ? "MANUAL" : "AUTO"), 640, 280, 10, (segments >= 4) ? MAROON : DARKGRAY)

    DrawFPS(10, 10)
  end
end

CloseWindow()
