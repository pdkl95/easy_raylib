#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - ring drawing")

center = Vector2.new( (GetScreenWidth() - 300)/2.0, GetScreenHeight()/2.0 )

innerRadius = 80.0.to_mut
outerRadius = 190.0.to_mut

startAngle = 0.0.to_mut
endAngle = 360.0.to_mut
segments = 0.0.to_mut

drawRing = true.to_mut
drawRingLines = false.to_mut
drawCircleLines = false.to_mut

SetTargetFPS(60)

start_angle_rec       = Rectangle.new( 600,  40, 120, 20 )
end_angle_rec         = Rectangle.new( 600,  70, 120, 20 )
inner_radius_rec      = Rectangle.new( 600, 140, 120, 20 )
outer_radius_rec      = Rectangle.new( 600, 170, 120, 20 )
segments_rec          = Rectangle.new( 600, 240, 120, 20 )
draw_ring_rec         = Rectangle.new( 600, 320,  20, 20 )
draw_ring_lines_rec   = Rectangle.new( 600, 350,  20, 20 )
draw_circle_lines_rec = Rectangle.new( 600, 380,  20, 20 )

until WindowShouldClose()
  BeginDrawing() do
    ClearBackground(RAYWHITE)
    DrawLine(500, 0, 500, GetScreenHeight(), Fade(LIGHTGRAY, 0.6))
    DrawRectangle(500, 0, GetScreenWidth() - 500, GetScreenHeight(), Fade(LIGHTGRAY, 0.3))

    if drawRing.to_bool
      DrawRing(center, innerRadius, outerRadius, startAngle, endAngle, segments.to_i, Fade(MAROON, 0.3))
    end

    if drawRingLines.to_bool
      DrawRingLines(center, innerRadius, outerRadius, startAngle, endAngle, segments.to_i, Fade(BLACK, 0.4))
    end

    if drawCircleLines.to_bool
      DrawCircleSectorLines(center, outerRadius, startAngle, endAngle, segments.to_i, Fade(BLACK, 0.4))
    end

    # Draw GUI controls
    #------------------------------------------------------------------------------
    GuiSliderBar(start_angle_rec, "StartAngle", "%.2f" % startAngle, startAngle, -450, 450)
    GuiSliderBar(end_angle_rec, "EndAngle", "%.2f" % endAngle, endAngle, -450, 450)

    GuiSliderBar(inner_radius_rec, "InnerRadius", "%.2f" % innerRadius, innerRadius, 0, 100)
    GuiSliderBar(outer_radius_rec, "OuterRadius", "%.2f" % outerRadius, outerRadius, 0, 200)

    GuiSliderBar(segments_rec, "Segments", "%.2f" % segments, segments, 0, 100)

    GuiCheckBox(draw_ring_rec, "Draw Ring", drawRing)
    GuiCheckBox(draw_ring_lines_rec, "Draw RingLines", drawRingLines)
    GuiCheckBox(draw_circle_lines_rec, "Draw CircleLines", drawCircleLines)
    #------------------------------------------------------------------------------

    minSegments = ((endAngle - startAngle)/90).ceil.to_i
    DrawText("MODE: %s" % ((segments >= minSegments) ? "MANUAL" : "AUTO"), 600, 270, 10, (segments >= minSegments) ? MAROON : DARKGRAY)

    DrawFPS(10, 10)
  end
end

CloseWindow()
