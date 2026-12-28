#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 2d camera mouse zoom")

camera = Camera2D.new
camera.zoom = 1.0

zoomMode = 0

SetTargetFPS(60)

mouse_offset_vec = Vector2.new(-44, -24)

until WindowShouldClose()
  if IsKeyPressed(KEY_ONE)
    zoomMode = 0
  elsif IsKeyPressed(KEY_TWO)
    zoomMode = 1
  end

  if IsMouseButtonDown(MOUSE_BUTTON_LEFT)
    delta = GetMouseDelta()
    #delta = Vector2Scale(delta, -1.0/camera.zoom)
    delta = delta.scale( -1.0 / camera.zoom )
    #camera.target = Vector2Add(camera.target, delta)
    camera.target = camera.target + delta
  end

  if zoomMode == 0
    wheel = GetMouseWheelMove();
    if wheel != 0
      mouseWorldPos = GetScreenToWorld2D(GetMousePosition(), camera)

      camera.offset = GetMousePosition()
      camera.target = mouseWorldPos

      scale = 0.2 * wheel
      camera.zoom = Clamp(Math.exp(Math.log(camera.zoom) + scale), 0.125, 64.0)
    end

  else
    if IsMouseButtonPressed(MOUSE_BUTTON_RIGHT)
      mouseWorldPos = GetScreenToWorld2D(GetMousePosition(), camera)

      camera.offset = GetMousePosition()

      camera.target = mouseWorldPos
    end

    if IsMouseButtonDown(MOUSE_BUTTON_RIGHT)
      deltaX = GetMouseDelta().x
      scale = 0.005 * deltaX
      camera.zoom = Clamp(Math.exp(Math.log(camera.zoom) + scale), 0.125, 64.0);
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode2D(camera) do
      rlPushMatrix() do
        rlTranslatef(0, 25*50, 0)
        rlRotatef(90, 1, 0, 0)
        DrawGrid(100, 50)
      end

      DrawCircle(GetScreenWidth()/2, GetScreenHeight()/2, 50, MAROON)
    end

    DrawCircleV(GetMousePosition(), 4, DARKGRAY)

    DrawTextEx(GetFontDefault(),
               "[%i, %i]" % [GetMouseX(), GetMouseY()],
               #Vector2Add(GetMousePosition(), mouse_offset_vec),
               GetMousePosition() + mouse_offset_vec,
               20,
               2,
               BLACK)

    DrawText("[1][2] Select mouse zoom mode (Wheel or Move)", 20, 20, 20, DARKGRAY)

    if (zoomMode == 0)
      DrawText("Mouse left button drag to move, mouse wheel to zoom", 20, 50, 20, DARKGRAY)
    else
      DrawText("Mouse left button drag to move, mouse press and move to zoom", 20, 50, 20, DARKGRAY)
    end
  end
end

CloseWindow()
