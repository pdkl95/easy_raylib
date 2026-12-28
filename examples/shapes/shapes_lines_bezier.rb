#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - lines bezier")

startPoint = Vector2.new( 30, 30 )
endPoint = Vector2.new(screenWidth.to_f - 30.0, screenHeight.to_f - 30.0 )
moveStartPoint = false
moveEndPoint = false

SetTargetFPS(60)

until WindowShouldClose()
  mouse = GetMousePosition()

  if CheckCollisionPointCircle(mouse, startPoint, 10.0) && IsMouseButtonDown(MOUSE_BUTTON_LEFT)
    moveStartPoint = true
  elsif CheckCollisionPointCircle(mouse, endPoint, 10.0) && IsMouseButtonDown(MOUSE_BUTTON_LEFT)
    moveEndPoint = true
  end

  if moveStartPoint
    startPoint = mouse
    if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
      moveStartPoint = false
    end
  end

  if moveEndPoint
    endPoint = mouse
    if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
      moveEndPoint = false
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("MOVE START-END POINTS WITH MOUSE", 15, 20, 20, GRAY)

    # Draw line Cubic Bezier, in-out interpolation (easing), no control points
    DrawLineBezier(startPoint, endPoint, 4.0, BLUE)

    # Draw start-end spline circles with some details
    DrawCircleV(startPoint, CheckCollisionPointCircle(mouse, startPoint, 10.0) ? 14.0 : 8.0, moveStartPoint ? RED : BLUE)
    DrawCircleV(endPoint, CheckCollisionPointCircle(mouse, endPoint, 10.0) ? 14.0 : 8.0, moveEndPoint ? RED : BLUE)
  end
end

CloseWindow()
