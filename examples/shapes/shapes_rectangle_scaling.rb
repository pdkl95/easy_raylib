#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MOUSE_SCALE_MARK_SIZE = 12

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - rectangle scaling")

rec = Rectangle .new( 100, 100, 200, 80 )

mousePosition = Vector2.zero

mouseScaleReady = false
mouseScaleMode  = false

SetTargetFPS(60)

until WindowShouldClose()
  mousePosition = GetMousePosition()
  corner = Rectangle.new(
    rec.x + rec.width  - MOUSE_SCALE_MARK_SIZE,
    rec.y + rec.height - MOUSE_SCALE_MARK_SIZE,
    MOUSE_SCALE_MARK_SIZE,
    MOUSE_SCALE_MARK_SIZE
  )
  if CheckCollisionPointRec(mousePosition, corner)
    mouseScaleReady = true
    if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
      mouseScaleMode = true
    end
  else
    mouseScaleReady = false
  end

  if mouseScaleMode
    mouseScaleReady = true

    rec.width  = (mousePosition.x - rec.x)
    rec.height = (mousePosition.y - rec.y)

    # Check minimum rec size
    rec.width  = MOUSE_SCALE_MARK_SIZE if rec.width  < MOUSE_SCALE_MARK_SIZE
    rec.height = MOUSE_SCALE_MARK_SIZE if rec.height < MOUSE_SCALE_MARK_SIZE

    # Check maximum rec size
    if rec.width > (GetScreenWidth() - rec.x)
      rec.width = GetScreenWidth() - rec.x
    end
    if rec.height > (GetScreenHeight() - rec.y)
      rec.height = GetScreenHeight() - rec.y
    end

    if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
      mouseScaleMode = false
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Scale rectangle dragging from bottom-right corner!", 10, 10, 20, GRAY)

    DrawRectangleRec(rec, Fade(GREEN, 0.5))

    if mouseScaleReady
      DrawRectangleLinesEx(rec, 1, RED)
      DrawTriangle(Vector2.new( rec.x + rec.width - MOUSE_SCALE_MARK_SIZE, rec.y + rec.height ),
                   Vector2.new( rec.x + rec.width, rec.y + rec.height ),
                   Vector2.new( rec.x + rec.width, rec.y + rec.height - MOUSE_SCALE_MARK_SIZE ), RED);
    end
  end
end

CloseWindow()
