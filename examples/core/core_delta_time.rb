#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - delta time")

currentFps = 60

# Store the position for the both of the circles
deltaCircle = Vector2.new( 0, screenHeight.to_f/3.0 )
frameCircle = Vector2.new( 0, screenHeight.to_f*(2.0/3.0) )

# The speed applied to both circles
speed = 10.0
circleRadius = 32.0

SetTargetFPS(60)

until WindowShouldClose()
  # Adjust the FPS target based on the mouse wheel
  mouseWheel = GetMouseWheelMove().to_i
  if mouseWheel != 0
    currentFps += mouseWheel
    currentFps = 0 if currentFps < 0
    SetTargetFPS(currentFps)
  end

  # GetFrameTime() returns the time it took to draw the last frame, in seconds (usually called delta time)
  # Uses the delta time to make the circle look like it's moving at a "consistent" speed regardless of FPS

  # Multiply by 6.0 (an arbitrary value) in order to make the speed
  # visually closer to the other circle (at 60 fps), for comparison
  deltaCircle.x += GetFrameTime() * 6.0 * speed
  # This circle can move faster or slower visually depending on the FPS
  frameCircle.x += 0.1 * speed

  # If either circle is off the screen, reset it back to the start
  deltaCircle.x = 0 if deltaCircle.x > screenWidth
  frameCircle.x = 0 if frameCircle.x > screenWidth

  # Reset both circles positions
  if IsKeyPressed(KEY_R)
    deltaCircle.x = 0
    frameCircle.x = 0
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw both circles to the screen
    DrawCircleV(deltaCircle, circleRadius, RED)
    DrawCircleV(frameCircle, circleRadius, BLUE)

    # Draw the help text
    # Determine what help text to show depending on the current FPS target
    fpsText = if currentFps <= 0
                TextFormat("FPS: unlimited (%i)", GetFPS())
              else
                TextFormat("FPS: %i (target: %i)", GetFPS(), currentFps)
              end
    DrawText(fpsText, 10, 10, 20, DARKGRAY)
    DrawText("Frame time: %02.02f ms" % GetFrameTime(), 10, 30, 20, DARKGRAY)
    DrawText("Use the scroll wheel to change the fps limit, r to reset", 10, 50, 20, DARKGRAY)

    # Draw the text above the circles
    DrawText("FUNC: x += GetFrameTime()*speed", 10, 90, 20, RED)
    DrawText("FUNC: x += speed", 10, 240, 20, BLUE)
  end
end

CloseWindow()
