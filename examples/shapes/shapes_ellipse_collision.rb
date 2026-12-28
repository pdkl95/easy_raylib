#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - ellipse collision")

ellipseACenter = Vector2.new( screenWidth.to_f/4, screenHeight.to_f/2 )
ellipseARx = 120.0
ellipseARy = 70.0

ellipseBCenter = Vector2.new( screenWidth.to_f*3/4, screenHeight.to_f/2 )
ellipseBRx = 90.0
ellipseBRy = 140.0

# 0 = controlling A, 1 = controlling B
controlled = 0

SetTargetFPS(60)

# Check if point is inside ellipse
def CheckCollisionPointEllipse(point, center, rx, ry)
  dx = (point.x - center.x) / rx
  dy = (point.y - center.y) / ry
  return (dx*dx + dy*dy) <= 1.0
end

# Check if two ellipses collide
# Uses radial boundary distance in the direction between centers — scales correctly with radii
def CheckCollisionEllipses(c1, rx1, ry1, c2, rx2, ry2)
  dx = c2.x - c1.x
  dy = c2.y - c1.y
  dist = Math.sqrt(dx*dx + dy*dy)

  # Ellipses are on top of each other
  return true if dist == 0.0

  theta = Math.atan2(dy, dx)
  cosT = Math.cos(theta)
  sinT = Math.sin(theta)

  # Radial distance from center to ellipse boundary in direction theta
  # r(theta) = (rx * ry) / sqrt((ry*cos)^2 + (rx*sin)^2)
  r1 = (rx1*ry1) / Math.sqrt((ry1*cosT)*(ry1*cosT) + (rx1*sinT)*(rx1*sinT))
  r2 = (rx2*ry2) / Math.sqrt((ry2*cosT)*(ry2*cosT) + (rx2*sinT)*(rx2*sinT))

  return dist <= (r1 + r2)
end

until WindowShouldClose()
  controlled = 0 if IsKeyPressed(KEY_A)
  controlled = 1 if IsKeyPressed(KEY_B)

  if controlled == 0
    ellipseACenter = GetMousePosition()
  else
    ellipseBCenter = GetMousePosition()
  end

  ellipsesCollide = CheckCollisionEllipses(
    ellipseACenter, ellipseARx, ellipseARy,
    ellipseBCenter, ellipseBRx, ellipseBRy
  )

  mouseInA = CheckCollisionPointEllipse(GetMousePosition(), ellipseACenter, ellipseARx, ellipseARy)
  mouseInB = CheckCollisionPointEllipse(GetMousePosition(), ellipseBCenter, ellipseBRx, ellipseBRy)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawEllipse(ellipseACenter.x, ellipseACenter.y, ellipseARx, ellipseARy, ellipsesCollide ? RED : BLUE)

    DrawEllipse(ellipseBCenter.x, ellipseBCenter.y, ellipseBRx, ellipseBRy, ellipsesCollide ? RED : GREEN)

    DrawEllipseLines(ellipseACenter.x, ellipseACenter.y, ellipseARx, ellipseARy, WHITE)

    DrawEllipseLines(ellipseBCenter.x, ellipseBCenter.y, ellipseBRx, ellipseBRy, WHITE)

    DrawCircleV(ellipseACenter, 4, WHITE)
    DrawCircleV(ellipseBCenter, 4, WHITE)

    if ellipsesCollide
      DrawText("ELLIPSES COLLIDE", screenWidth/2 - 120, 40, 28, RED)
    else
      DrawText("NO COLLISION", screenWidth/2 - 80, 40, 28, DARKGRAY)
    end

    DrawText(controlled == 0 ? "Controlling: A" : "Controlling: B", 20, screenHeight - 40, 20, YELLOW)

    if mouseInA && controlled != 0
      DrawText("Mouse inside ellipse A", 20, screenHeight - 70, 20, BLUE)
    end

    if mouseInB && controlled != 1
      DrawText("Mouse inside ellipse B", 20, screenHeight - 70, 20, GREEN)
    end

    DrawText("Press [A] or [B] to switch control", 20, 20, 20, GRAY)
  end
end

CloseWindow()
