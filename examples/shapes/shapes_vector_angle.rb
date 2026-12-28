#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - vector angle")

v0 = Vector2.new( screenWidth/2.0, screenHeight/2.0 )
v1 = v0 + Vector2.new( 100.0, 80.0 )
v2 = Vector2.zero             # Updated with mouse position

angle = 0.0                   # Angle in degrees
angleMode = 0                 # 0-Vector2Angle(), 1-Vector2LineAngle()

SetTargetFPS(60)

until WindowShouldClose()
  startangle = 0.0

  if angleMode == 0
    startangle = -Vector2LineAngle(v0, v1) * RAD2DEG
  end

  if angleMode == 1
    startangle = 0.0
  end

  v2 = GetMousePosition()

  if IsKeyPressed(KEY_SPACE)
    angleMode = 1 - angleMode
  end

  if (angleMode == 0) && IsMouseButtonDown(MOUSE_BUTTON_RIGHT)
    v1 = GetMousePosition()
  end

  if angleMode == 0
    # Calculate angle between two vectors, considering a common origin (v0)
    v1Normal = Vector2Normalize(v1 - v0)
    v2Normal = Vector2Normalize(v2 - v0)

    angle = Vector2Angle(v1Normal, v2Normal) * RAD2DEG
  elsif angleMode == 1
    # Calculate angle defined by a two vectors line, in reference to horizontal line
    angle = Vector2LineAngle(v0, v2) * RAD2DEG
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if angleMode == 0
      DrawText("MODE 0: Angle between V1 and V2", 10, 10, 20, BLACK)
      DrawText("Right Click to Move V2", 10, 30, 20, DARKGRAY)

      DrawLineEx(v0, v1, 2.0, BLACK)
      DrawLineEx(v0, v2, 2.0, RED)

      DrawCircleSector(v0, 40.0, startangle, startangle + angle, 32, Fade(GREEN, 0.6))

    elsif angleMode == 1
      DrawText("MODE 1: Angle formed by line V1 to V2", 10, 10, 20, BLACK)

      DrawLine(0, screenHeight/2, screenWidth, screenHeight/2, LIGHTGRAY)
      DrawLineEx(v0, v2, 2.0, RED)

      DrawCircleSector(v0, 40.0, startangle, startangle - angle, 32, Fade(GREEN, 0.6))
    end

    DrawText("v0", v0.x, v0.y, 10, DARKGRAY)

    # If the line from v0 to v1 would overlap the text, move it's position up 10
    if angleMode == 0 && Vector2Subtract(v0, v1).y > 0.0
      DrawText("v1", v1.x.to_i, v1.y.to_i-10, 10, DARKGRAY)
    end

    if angleMode == 0 && (v0 - v1).y < 0.0
      DrawText("v1", v1.x, v1.y, 10, DARKGRAY)
    end

    # If angle mode 1, use v1 to emphasize the horizontal line
    if angleMode == 1
      DrawText("v1", v0.x + 40, v0.y, 10, DARKGRAY)
    end

    # position adjusted by -10 so it isn't hidden by cursor
    DrawText("v2", v2.x.to_i-10, v2.y.to_i-10, 10, DARKGRAY);

    DrawText("Press SPACE to change MODE", 460, 10, 20, DARKGRAY)
    DrawText("ANGLE: %2.2f" % angle, 10, 70, 20, LIME)
  end
end

CloseWindow()
