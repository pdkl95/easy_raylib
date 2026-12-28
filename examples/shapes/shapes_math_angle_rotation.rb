#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - math angle rotation")

center = Vector2.new( screenWidth/2.0, screenHeight/2.0 )
lineLength = 150.0

# Predefined angles for fixed lines
angles = [ 0, 30, 60, 90 ]

totalAngle = 0.0  # Animated rotation angle

SetTargetFPS(60)

until WindowShouldClose()
  totalAngle += 1.0  # degrees per frame
  totalAngle -= 360.0 if totalAngle >= 360.0

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Fixed angles + rotating line", 10, 10, 20, LIGHTGRAY)

    # Draw fixed-angle lines with colorful gradient
    angles.each.with_index do |angle,i|
      rad = angle * DEG2RAD
      pend = Vector2.new( center.x + Math.cos(rad) * lineLength,
                          center.y + Math.sin(rad) * lineLength )

      # Gradient color from green → cyan → blue → magenta
      col = case i
            when 0 then col = GREEN
            when 1 then col = ORANGE
            when 2 then col = BLUE
            when 3 then col = MAGENTA
            else        col = WHITE
            end

      DrawLineEx(center, pend, 5.0, col)

      # Draw angle label slightly offset along the line
      textPos = Vector2.new( center.x + Math.cos(rad) * (lineLength + 20),
                             center.y + Math.sin(rad) * (lineLength + 20) )
      DrawText("%d°" % angles[i], textPos.x, textPos.y, 20, col)
    end

    # Draw animated rotating line with changing color
    animRad = totalAngle * DEG2RAD
    animEnd = Vector2.new( center.x + Math.cos(animRad) * lineLength,
                           center.y + Math.sin(animRad) * lineLength )

    # Cycle through HSV colors for animated line
    animCol = ColorFromHSV(totalAngle % 360.0, 0.8, 0.9);
    DrawLineEx(center, animEnd, 5.0, animCol)
  end
end

CloseWindow()
