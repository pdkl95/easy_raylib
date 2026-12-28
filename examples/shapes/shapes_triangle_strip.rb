#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - triangle strip")

points = Array.new(122) { Vector2.zero }
center = Vector2.new( (screenWidth/2.0) - 125.0, screenHeight/2.0 )
segments = 6.0.to_mut
insideRadius = 100.0
outsideRadius = 150.0
outline = true.to_mut


SetTargetFPS(60)

line_color = Color.new( 218, 218, 218, 255 )
rec_color  = Color.new( 232, 232, 232, 255 )

segments_rec = Rectangle.new( 640, 40, 120, 20 )
outline_rec  = Rectangle.new( 640, 70,  20, 20 )

until WindowShouldClose()
  pointCount = segments.to_i
  angleStep = (360.0/pointCount) * DEG2RAD

  i2 = 0
  pointCount.times do |i|
    angle1 = i * angleStep
    points[i2].set(
      center.x + Math.cos(angle1) * insideRadius,
      center.y + Math.sin(angle1) * insideRadius
    )
    angle2 = angle1 + angleStep / 2.0
    points[i2 + 1].set(
      center.x + Math.cos(angle2)*outsideRadius,
      center.y + Math.sin(angle2)*outsideRadius
    )
    i2 += 2
  end

  points[pointCount*2    ].copy points[0]
  points[pointCount*2 + 1].copy points[1]

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    pointCount.times do |i|
      a = points[i*2]
      b = points[i*2 + 1]
      c = points[i*2 + 2]
      d = points[i*2 + 3]

      angle1 = i * angleStep
      DrawTriangle(c, b, a, ColorFromHSV(angle1*RAD2DEG, 1.0, 1.0))
      DrawTriangle(d, b, c, ColorFromHSV((angle1 + angleStep/2)*RAD2DEG, 1.0, 1.0))

      if outline.to_bool
        DrawTriangleLines(a, b, c, BLACK)
        DrawTriangleLines(c, b, d, BLACK)
      end
    end

    DrawLine(580, 0, 580, GetScreenHeight(), line_color)
    DrawRectangle(580, 0, GetScreenWidth(), GetScreenHeight(), rec_color)

    # Draw GUI controls
    #------------------------------------------------------------------------------
    GuiSliderBar(segments_rec, "Segments", "%.0f" % segments, segments, 6.0, 60.0)
    GuiCheckBox(outline_rec, "Outline", outline)
    #------------------------------------------------------------------------------

    DrawFPS(10, 10)
  end
end

CloseWindow()
