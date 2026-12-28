#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib


# Wave points for sine/cosine visualization
WAVE_POINTS = 36


screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - math sine cosine")

sinePoints = Array.new(WAVE_POINTS) { Vector2.new }
cosPoints = Array.new(WAVE_POINTS) { Vector2.new }
center = Vector2.new( (screenWidth/2.0) - 30.0, screenHeight/2.0 )
start = Rectangle.new( 20.0, screenHeight - 120.0 , 200.0, 100.0 )
radius = 130.0
angle = 0.0.to_mut
pause = false.to_mut

WAVE_POINTS.times do |i|
  t = i/(WAVE_POINTS - 1).to_f
  currentAngle = t * 360.0 * DEG2RAD
  sinePoints[i].set( start.x + t*start.width,
                     start.y + start.height/2.0 - Math.sin(currentAngle) * (start.height/2.0) )
  cosPoints[i].set( start.x + t*start.width,
                    start.y + start.height/2.0 - Math.cos(currentAngle) * (start.height/2.0 ) )
end


SetTargetFPS(60)

side_bg_line_color = Color.new( 218, 218, 218, 255 )
side_bg_rec_color  = Color.new( 232, 232, 232, 255 )

until WindowShouldClose()
  angleRad = angle * DEG2RAD
  angleRadf = angleRad.to_f
  cosRad = Math.cos(angleRadf)
  sinRad = Math.sin(angleRadf)

  point    = Vector2.new( center.x + cosRad*radius, center.y - sinRad*radius )
  limitMin = Vector2.new( center.x - radius, center.y - radius )
  limitMax = Vector2.new( center.x + radius, center.y + radius )

  complementary = 90.0 - angle
  supplementary = 180.0 - angle
  explementary = 360.0 - angle

  tangent = Clamp(Math.tan(angleRadf), -10.0, 10.0)
  cotangent = (tangent.abs > 0.001) ? Clamp(1.0/tangent, -radius, radius) : 0.0
  tangentPoint = Vector2.new( center.x + radius, center.y - tangent * radius )
  cotangentPoint = Vector2.new( center.x + cotangent*radius, center.y - radius )

  angle = Wrap(angle + (!pause.to_bool ? 1.0 : 0.0), 0.0, 360.0).to_mut

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Cotangent (orange)
    DrawLineEx(Vector2.new( center.x , limitMin.y ), Vector2.new( cotangentPoint.x, limitMin.y ), 2.0, ORANGE)
    DrawLineDashed(center, cotangentPoint, 10, 4, ORANGE)

    # Side background
    DrawLine(580, 0, 580, GetScreenHeight(), side_bg_line_color)
    DrawRectangle(580, 0, GetScreenWidth(), GetScreenHeight(), side_bg_rec_color)

            # Base circle and axes
    DrawCircleLinesV(center, radius, GRAY)
    DrawLineEx(Vector2.new( center.x, limitMin.y ), Vector2.new( center.x, limitMax.y ), 1.0, GRAY)
    DrawLineEx(Vector2.new( limitMin.x, center.y ), Vector2.new( limitMax.x, center.y ), 1.0, GRAY)

    # Wave graph axes
    DrawLineEx(Vector2.new( start.x , start.y ),
               Vector2.new( start.x , start.y + start.height ),
               2.0, GRAY)
    DrawLineEx(Vector2.new( start.x + start.width, start.y ),
               Vector2.new( start.x + start.width, start.y + start.height ),
               2.0, GRAY)
    DrawLineEx(Vector2.new( start.x, start.y + start.height/2 ),
               Vector2.new( start.x + start.width, start.y + start.height/2 ),
               2.0, GRAY)

    # Wave graph axis labels
    DrawText("1",   start.x - 8,  start.y, 6, GRAY);
    DrawText("0",   start.x - 8,  start.y + start.height/2 - 6, 6, GRAY);
    DrawText("-1",  start.x - 12, start.y + start.height - 8, 6, GRAY);
    DrawText("0",   start.x - 2,  start.y + start.height + 4, 6, GRAY);
    DrawText("360", start.x +     start.width - 8, start.y + start.height + 4, 6, GRAY)

    # Sine (red - vertical)
    DrawLineEx(Vector2.new( center.x, center.y ),
               Vector2.new( center.x, point.y ),
               2.0, RED)
    DrawLineDashed(Vector2.new( point.x, center.y ),
                   Vector2.new( point.x, point.y ),
                   10, 4, RED)
    DrawText("Sine %.2f" % sinRad, 640, 190, 6, RED)
    DrawCircleV(Vector2.new( start.x + (angle/360.0)*start.width,
                             start.y + ((-sinRad + 1)*start.height/2.0) ),
                4.0, RED)
    DrawSplineLinear(sinePoints, WAVE_POINTS, 1.0, RED)

    # Cosine (blue - horizontal)
    DrawLineEx(Vector2.new( center.x, center.y ),
               Vector2.new( point.x, center.y ),
               2.0, BLUE)
    DrawLineDashed(Vector2.new( center.x , point.y ),
                   Vector2.new( point.x, point.y ),
                   10, 4, BLUE)
    DrawText("Cosine %.2f" % cosRad, 640, 210, 6, BLUE)
    DrawCircleV(Vector2.new( start.x + (angle/360.0)*start.width,
                             start.y + ((-cosRad + 1)*start.height/2.0) ),
                4.0, BLUE)
    DrawSplineLinear(cosPoints, WAVE_POINTS, 1.0, BLUE)

    # Tangent (purple)
    DrawLineEx(Vector2.new( limitMax.x , center.y ),
               Vector2.new( limitMax.x, tangentPoint.y ), 2.0, PURPLE)
    DrawLineDashed(center, tangentPoint, 10, 4, PURPLE)
    DrawText("Tangent %.2f" % tangent, 640, 230, 6, PURPLE)

    # Cotangent (orange)
    DrawText("Cotangent %.2f" % cotangent, 640, 250, 6, ORANGE)

    # Complementary angle (beige)
    DrawCircleSectorLines(center, radius*0.6 , -angle, -90.0 , 36, BEIGE)
    DrawText("Complementary  %0.f°" % complementary, 640, 150, 6, BEIGE)

    # Supplementary angle (darkblue)
    DrawCircleSectorLines(center, radius*0.5 , -angle, -180.0 , 36, DARKBLUE)
    DrawText("Supplementary  %0.f°" % supplementary, 640, 130, 6, DARKBLUE)

    # Explementary angle (pink)
    DrawCircleSectorLines(center, radius*0.4 , -angle, -360.0 , 36, PINK)
    DrawText("Explementary  %0.f°" % explementary, 640, 170, 6, PINK)

    # Current angle - arc (lime), radius (black), endpoint (black)
    DrawCircleSectorLines(center, radius*0.7 , -angle, 0.0, 36, LIME)
    DrawLineEx(Vector2.new( center.x , center.y ), point, 2.0, BLACK)
    DrawCircleV(point, 4.0, BLACK)

    # Draw GUI controls
    #------------------------------------------------------------------------------
    GuiSetStyle(LABEL, TEXT_COLOR_NORMAL, ColorToInt(GRAY))
    GuiToggle(Rectangle.new( 640, 70, 120, 20 ), "Pause", pause)
    GuiSetStyle(LABEL, TEXT_COLOR_NORMAL, ColorToInt(LIME))
    GuiSliderBar(Rectangle.new( 640, 40, 120, 20 ), "Angle", "%.0f°" % angle, angle, 0.0, 360.0)

    # Angle values panel
    GuiGroupBox(Rectangle.new( 620, 110, 140, 170 ), "Angle Values")
    #------------------------------------------------------------------------------

    DrawFPS(10, 10)
  end
end

CloseWindow()
