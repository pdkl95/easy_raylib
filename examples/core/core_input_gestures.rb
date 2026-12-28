#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_GESTURE_STRINGS = 20

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - input gestures")

touchPosition = Vector2.zero
touchArea = Rectangle.new( 220, 10, screenWidth - 230.0, screenHeight - 20.0 )

gesturesCount = 0
gestureStrings = Array.new(MAX_GESTURE_STRINGS)  #[32]

currentGesture = GESTURE_NONE
lastGesture = GESTURE_NONE

#SetGesturesEnabled(0b0000000000001001)   # Enable only some gestures to be detected

SetTargetFPS(60)

until WindowShouldClose()
  lastGesture = currentGesture
  currentGesture = GetGestureDetected()
  touchPosition = GetTouchPosition(0)

  if CheckCollisionPointRec(touchPosition, touchArea) && (currentGesture != GESTURE_NONE)
    if currentGesture != lastGesture
      # Store gesture string
      gestureStrings[gesturesCount] = case currentGesture
                                      when GESTURE_TAP         then "GESTURE TAP"
                                      when GESTURE_DOUBLETAP   then "GESTURE DOUBLETAP"
                                      when GESTURE_HOLD        then "GESTURE HOLD"
                                      when GESTURE_DRAG        then "GESTURE DRAG"
                                      when GESTURE_SWIPE_RIGHT then "GESTURE SWIPE RIGHT"
                                      when GESTURE_SWIPE_LEFT  then "GESTURE SWIPE LEFT"
                                      when GESTURE_SWIPE_UP    then "GESTURE SWIPE UP"
                                      when GESTURE_SWIPE_DOWN  then "GESTURE SWIPE DOWN"
                                      when GESTURE_PINCH_IN    then "GESTURE PINCH IN"
                                      when GESTURE_PINCH_OUT   then "GESTURE PINCH OUT"
                                      end
      gesturesCount += 1

      # Reset gestures strings
      if gesturesCount >= MAX_GESTURE_STRINGS
        MAX_GESTURE_STRINGS.times do |i|
          gestureStrings[i] = ""
        end
        gesturesCount = 0
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawRectangleRec(touchArea, GRAY)
    DrawRectangle(225, 15, screenWidth - 240, screenHeight - 30, RAYWHITE)

    DrawText("GESTURES TEST AREA", screenWidth - 270, screenHeight - 40, 20, Fade(GRAY, 0.5))

    gesturesCount.times do |i|
      if i % 2 == 0
        DrawRectangle(10, 30 + 20*i, 200, 20, Fade(LIGHTGRAY, 0.5))
      else
        DrawRectangle(10, 30 + 20*i, 200, 20, Fade(LIGHTGRAY, 0.3))
      end

      if i < gesturesCount - 1
        DrawText(gestureStrings[i], 35, 36 + 20*i, 10, DARKGRAY)
      else
        DrawText(gestureStrings[i], 35, 36 + 20*i, 10, MAROON)
      end
    end

    DrawRectangleLines(10, 29, 200, screenHeight - 50, GRAY)
    DrawText("DETECTED GESTURES", 50, 15, 10, GRAY)

    if currentGesture != GESTURE_NONE
      DrawCircleV(touchPosition, 30, MAROON)
    end
  end
end

CloseWindow()
