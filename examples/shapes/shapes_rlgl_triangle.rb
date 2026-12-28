#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - rlgl triangle")

# Starting postions and rendered triangle positions

startingPositions = [
  Vector2.new( 400.0, 150.0 ),
  Vector2.new( 300.0, 300.0 ),
  Vector2.new( 500.0, 300.0 )
]

trianglePositions = startingPositions.map(&:dup)

# Currently selected vertex, -1 means none
triangleIndex = -1
linesMode = false
handleRadius = 8.0

SetTargetFPS(60)

until WindowShouldClose()
  linesMode = !linesMode if IsKeyPressed(KEY_SPACE)

  # Check selected vertex
  3.times do |i|
    # If the mouse is within the handle circle
    if (CheckCollisionPointCircle(GetMousePosition(), trianglePositions[i], handleRadius) &&
        IsMouseButtonDown(MOUSE_BUTTON_LEFT))
      triangleIndex = i
      break
    end
  end

  # If the user has selected a vertex, offset it by the mouse's delta this frame
  if triangleIndex != -1
    trianglePositions[triangleIndex] += GetMouseDelta()
  end

  # Reset index on release
  if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
    triangleIndex = -1
  end

  # Enable/disable backface culling (2-sided triangles, slower to render)
  rlEnableBackfaceCulling()  if IsKeyPressed(KEY_LEFT)
  rlDisableBackfaceCulling() if IsKeyPressed(KEY_RIGHT)

  # Reset triangle vertices to starting positions and reset backface culling
  if IsKeyPressed(KEY_R)
    trianglePositions[0].copy startingPositions[0]
    trianglePositions[1].copy startingPositions[1]
    trianglePositions[2].copy startingPositions[2]

    rlEnableBackfaceCulling()
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if linesMode
      # Draw triangle with lines
      rlBegin(RL_LINES) do
        # Three lines, six points
        # Define color for next vertex
        rlColor4ub(255, 0, 0, 255)
        # Define vertex
        rlVertex2f(trianglePositions[0].x, trianglePositions[0].y)
        rlColor4ub(0, 255, 0, 255)
        rlVertex2f(trianglePositions[1].x, trianglePositions[1].y)

        rlColor4ub(0, 255, 0, 255)
        rlVertex2f(trianglePositions[1].x, trianglePositions[1].y)
        rlColor4ub(0, 0, 255, 255)
        rlVertex2f(trianglePositions[2].x, trianglePositions[2].y)

        rlColor4ub(0, 0, 255, 255)
        rlVertex2f(trianglePositions[2].x, trianglePositions[2].y)
        rlColor4ub(255, 0, 0, 255)
        rlVertex2f(trianglePositions[0].x, trianglePositions[0].y)
      end
    else
      # Draw triangle as a triangle
      rlBegin(RL_TRIANGLES) do
        # One triangle, three points
        # Define color for next vertex
        rlColor4ub(255, 0, 0, 255);
        # Define vertex
        rlVertex2f(trianglePositions[0].x, trianglePositions[0].y)
        rlColor4ub(0, 255, 0, 255)
        rlVertex2f(trianglePositions[1].x, trianglePositions[1].y)
        rlColor4ub(0, 0, 255, 255)
        rlVertex2f(trianglePositions[2].x, trianglePositions[2].y)
      end
    end

    # Render the vertex handles, reacting to mouse movement/input
    3.times do |i|
      # Draw handle fill focused by mouse
      if CheckCollisionPointCircle(GetMousePosition(), trianglePositions[i], handleRadius)
        DrawCircleV(trianglePositions[i], handleRadius, ColorAlpha(DARKGRAY, 0.5))

        # Draw handle fill selected
        if i == triangleIndex
          DrawCircleV(trianglePositions[i], handleRadius, DARKGRAY)

          # Draw handle outline
          DrawCircleLinesV(trianglePositions[i], handleRadius, BLACK)
        end
      end
    end

    # Draw controls
    DrawText("SPACE: Toggle lines mode", 10, 10, 20, DARKGRAY)
    DrawText("LEFT-RIGHT: Toggle backface culling", 10, 40, 20, DARKGRAY)
    DrawText("MOUSE: Click and drag vertex points", 10, 70, 20, DARKGRAY)
    DrawText("R: Reset triangle to start positions", 10, 100, 20, DARKGRAY)
  end
end

CloseWindow()
