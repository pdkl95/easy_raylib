#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_WINDOW_RESIZABLE | FLAG_WINDOW_HIGHDPI)
InitWindow(screenWidth, screenHeight, "raylib [core] example - highdpi testbed")

scaleDpi = GetWindowScaleDPI()
mousePos = GetMousePosition()
currentMonitor = GetCurrentMonitor()
windowPos = GetWindowPosition()

gridSpacing = 40   # Grid spacing in pixels

SetTargetFPS(60)

until WindowShouldClose()
  mousePos = GetMousePosition()
  currentMonitor = GetCurrentMonitor()
  scaleDpi = GetWindowScaleDPI()
  windowPos = GetWindowPosition()

  ToggleBorderlessWindowed() if IsKeyPressed(KEY_SPACE)
  ToggleFullscreen() if IsKeyPressed(KEY_F)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw grid
    (GetScreenHeight()/gridSpacing + 1).times do |h|
      DrawText("%02i" % (h*gridSpacing), 4, h*gridSpacing - 4, 10, GRAY)
      DrawLine(24, h*gridSpacing, GetScreenWidth(), h*gridSpacing, LIGHTGRAY)
    end

    (GetScreenWidth()/gridSpacing + 1).times do |v|
      DrawText("%02i" % (v*gridSpacing), v*gridSpacing - 10, 4, 10, GRAY)
      DrawLine(v*gridSpacing, 20, v*gridSpacing, GetScreenHeight(), LIGHTGRAY)
    end

    # Draw UI info
    DrawText(TextFormat("CURRENT MONITOR: %i/%i (%ix%i)", currentMonitor + 1, GetMonitorCount(),
                        GetMonitorWidth(currentMonitor), GetMonitorHeight(currentMonitor)),
             50, 50, 20, DARKGRAY)
    DrawText(TextFormat("WINDOW POSITION: %ix%i", windowPos.x, windowPos.y),
             50, 90, 20, DARKGRAY)
    DrawText(TextFormat("SCREEN SIZE: %ix%i", GetScreenWidth(), GetScreenHeight()),
             50, 130, 20, DARKGRAY)
    DrawText(TextFormat("RENDER SIZE: %ix%i", GetRenderWidth(), GetRenderHeight()),
             50, 170, 20, DARKGRAY)
    DrawText(TextFormat("SCALE FACTOR: %.2fx%.2f", scaleDpi.x, scaleDpi.y),
             50, 210, 20, GRAY)

    # Draw reference rectangles, top-left and bottom-right corners
    DrawRectangle(0, 0, 30, 60, RED)
    DrawRectangle(GetScreenWidth() - 30, GetScreenHeight() - 60, 30, 60, BLUE)

    # Draw mouse position
    DrawCircleV(GetMousePosition(), 20, MAROON)
    DrawRectangleRec(Rectangle.new( mousePos.x - 25, mousePos.y, 50, 2 ), BLACK)
    DrawRectangleRec(Rectangle.new( mousePos.x, mousePos.y - 25, 2, 50 ), BLACK)
    DrawText(TextFormat("[%i,%i]", GetMouseX(), GetMouseY()),
             mousePos.x - 44,
             if mousePos.y > GetScreenHeight() - 60
               mousePos.y - 46
             else
               mousePos.y + 30
             end,
             20,
             BLACK)
  end
end

CloseWindow()
