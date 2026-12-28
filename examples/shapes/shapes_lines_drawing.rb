#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - lines drawing")

# Hint text that shows before you click the screen
startText = true

# The mouse's position on the previous frame
mousePositionPrevious = GetMousePosition();

# The canvas to draw lines on
canvas = LoadRenderTexture(screenWidth, screenHeight)

# The line's thickness
lineThickness = 8.0
# The lines hue (in HSV, from 0-360)
lineHue = 0.0

# Clear the canvas to the background color
BeginTextureMode(canvas) do
  ClearBackground(RAYWHITE)
end

SetTargetFPS(60)

canvas_tex_rec = Rectangle.new(0.0, 0.0, canvas.texture.width.to_f, -canvas.texture.height.to_f)
vec2zero = Vector2.zero
GRAY_ALPHA_127 = Color.new( 127, 127, 127, 127 )

until WindowShouldClose()
  # Disable the hint text once the user clicks
  startText = false if IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && startText

  # Clear the canvas when the user middle-clicks
  if IsMouseButtonPressed(MOUSE_BUTTON_MIDDLE)
    BeginTextureMode(canvas) do
      ClearBackground(RAYWHITE)
    end
  end

  # Store whether the left and right buttons are down
  leftButtonDown  = IsMouseButtonDown(MOUSE_BUTTON_LEFT)
  rightButtonDown = IsMouseButtonDown(MOUSE_BUTTON_RIGHT)

  if leftButtonDown || rightButtonDown
    # The color for the line
    drawColor = WHITE

    if leftButtonDown
      # Increase the hue value by the distance our cursor has moved since the last frame (divided by 3)
      lineHue += mousePositionPrevious.distance(GetMousePosition()) / 3.0

      # While the hue is >=360, subtract it to bring it down into the range 0-360
      # This is more visually accurate than resetting to zero
      lineHue -= 360.0 while lineHue >= 360.0

      # Create the final color
      drawColor = ColorFromHSV(lineHue, 1.0, 1.0)
    elsif rightButtonDown
      drawColor = RAYWHITE  # Use the background color as an "eraser"
    end

    # Draw the line onto the canvas
    BeginTextureMode(canvas) do
      # Circles act as "caps", smoothing corners
      DrawCircleV(mousePositionPrevious, lineThickness / 2.0, drawColor)
      DrawCircleV(GetMousePosition(),    lineThickness / 2.0, drawColor)
      DrawLineEx(mousePositionPrevious, GetMousePosition(), lineThickness, drawColor)
      EndTextureMode()
    end
  end

  # Update line thickness based on mousewheel
  lineThickness += GetMouseWheelMove()
  lineThickness = Clamp(lineThickness, 1.0, 500.0)

  # Update mouse's previous position
  mousePositionPrevious = GetMousePosition()

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw the render texture to the screen, flipped vertically to make it appear top-side up
    DrawTextureRec(canvas.texture, canvas_tex_rec, vec2zero, WHITE)

    # Draw the preview circle
    unless leftButtonDown
      DrawCircleLinesV(GetMousePosition(), lineThickness / 2.0, GRAY_ALPHA_127)
    end

    # Draw the hint text
    if startText
      DrawText("try clicking and dragging!", 275, 215, 20, LIGHTGRAY)
    end
  end
end

UnloadRenderTexture(canvas)

CloseWindow()
