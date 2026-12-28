#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - circle sector drawing")

center = Vector2.new( (GetScreenWidth() - 300)/2.0,
                      GetScreenHeight()/2.0 )

outerRadius = 180.0.to_mut
startAngle = 0.0.to_mut
endAngle = 180.0.to_mut
segments = 10.0.to_mut
minSegments = 4

SetTargetFPS(60)

until WindowShouldClose()


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawLine(500, 0, 500, GetScreenHeight(), Fade(LIGHTGRAY, 0.6))
    DrawRectangle(500, 0, GetScreenWidth() - 500, GetScreenHeight(), Fade(LIGHTGRAY, 0.3))

    DrawCircleSector(center, outerRadius, startAngle, endAngle, segments, Fade(MAROON, 0.3))
    DrawCircleSectorLines(center, outerRadius, startAngle, endAngle, segments, Fade(MAROON, 0.6))

    # Draw GUI controls
    #------------------------------------------------------------------------------
    GuiSliderBar(Rectangle.new( 600, 40, 120, 20 ), "StartAngle", "%.2f" % startAngle, startAngle, 0, 720)
    GuiSliderBar(Rectangle.new( 600, 70, 120, 20 ), "EndAngle", "%.2f" % endAngle, endAngle, 0, 720)

    GuiSliderBar(Rectangle.new( 600, 140, 120, 20 ), "Radius", "%.2f" % outerRadius, outerRadius, 0, 200)
    GuiSliderBar(Rectangle.new( 600, 170, 120, 20 ), "Segments", "%.2f" % segments, segments, 0, 100)
    #------------------------------------------------------------------------------

    minSegments = ((endAngle - startAngle)/90.0).ceil.truncate

    DrawText("MODE: %s" % (segments >= minSegments) ? "MANUAL" : "AUTO",
             600,
             200,
             10,
             (segments >= minSegments) ? MAROON : DARKGRAY)

    DrawFPS(10, 10)
  end
end

CloseWindow()
