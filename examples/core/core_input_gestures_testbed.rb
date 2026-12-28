#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GESTURE_LOG_SIZE = 20
MAX_TOUCH_COUNT  = 32

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - input gestures testbed")

messagePosition = Vector2.new( 160, 7 )

# Last gesture variables definitions
lastGesture = 0
lastGesturePosition = Vector2.new( 165, 130 )

# Gesture log variables definitions
# NOTE: The gesture log uses an array (as an inverted circular queue) to store the performed gestures
gestureLog = Array.new(GESTURE_LOG_SIZE) { "" }
# NOTE: The index for the inverted circular queue (moving from last to first direction, then looping around)
gestureLogIndex = GESTURE_LOG_SIZE
previousGesture = 0

# Log mode values:
# - 0 shows repeated events
# - 1 hides repeated events
# - 2 shows repeated events but hide hold events
# - 3 hides repeated events and hide hold events
logMode = 1

gestureColor = Color.new( 0, 0, 0, 255 )
logButton1 = Rectangle.new( 53, 7, 48, 26 )
logButton2 = Rectangle.new( 108, 7, 36, 26 )
gestureLogPosition = Vector2.new( 10, 10 )

# Protractor variables definitions
angleLength = 90.0
currentAngleDegrees = 0.0
finalVector = Vector2.new( 0.0, 0.0 )
protractorPosition = Vector2.new( 266.0, 315.0 )

SetTargetFPS(60)

# Get text string for gesture value
def GetGestureName(gesture)
  case gesture
  when   0 then return "None"
  when   1 then return "Tap"
  when   2 then return "Double Tap"
  when   4 then return "Hold"
  when   8 then return "Drag"
  when  16 then return "Swipe Right"
  when  32 then return "Swipe Left"
  when  64 then return "Swipe Up"
  when 128 then return "Swipe Down"
  when 256 then return "Pinch In"
  when 512 then return "Pinch Out"
  else          return "Unknown"
  end
end

# Get color for gesture value
def GetGestureColor(gesture)
  case gesture
  when   0 then return BLACK
  when   1 then return BLUE
  when   2 then return SKYBLUE
  when   4 then return BLACK
  when   8 then return LIME
  when  16 then return RED
  when  32 then return RED
  when  64 then return RED
  when 128 then return RED
  when 256 then return VIOLET
  when 512 then return ORANGE
  else          return BLACK
  end
end

until WindowShouldClose()
  # Handle common gestures data
  currentGesture = GetGestureDetected()
  currentDragDegrees = GetGestureDragAngle()
  currentPitchDegrees = GetGesturePinchAngle()
  touchCount = GetTouchPointCount()

  # Handle last gesture
  if (currentGesture != 0) && (currentGesture != 4) && (currentGesture != previousGesture)
    lastGesture = currentGesture # Filter the meaningful gestures (1, 2, 8 to 512) for the display
  end

  # Handle gesture log
  if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
    if CheckCollisionPointRec(GetMousePosition(), logButton1)
      case logMode
      when 3 then logMode = 2
      when 2 then logMode = 3
      when 1 then logMode = 0
      else        logMode = 1
      end
    elsif CheckCollisionPointRec(GetMousePosition(), logButton2)
      case logMode
      when 3 then logMode = 1
      when 2 then logMode = 0
      when 1 then logMode = 3
      else        logMode = 2
      end
    end
  end

  fillLog = 0  # Gate variable to be used to allow or not the gesture log to be filled
  if currentGesture != 0
    if logMode == 3     # 3 hides repeated events and hide hold events
      if ((currentGesture != 4) && (currentGesture != previousGesture)) || (currentGesture < 3)
        fillLog = 1
      end
    elsif logMode == 2  # 2 shows repeated events but hide hold events
      if currentGesture != 4
        fillLog = 1
      end
    elsif logMode == 1  # 1 hides repeated events
      if currentGesture != previousGesture
        fillLog = 1
      end
    else                # 0 shows repeated events
      fillLog = 1
    end
  end

  if fillLog  # If one of the conditions from logMode was met, fill the gesture log
    previousGesture = currentGesture
    gestureColor = GetGestureColor(currentGesture)
    if gestureLogIndex <= 0
      gestureLogIndex = GESTURE_LOG_SIZE
    end
    gestureLogIndex -= 1

    # Copy the gesture respective name to the gesture log array
    gestureLog[gestureLogIndex] = GetGestureName(currentGesture)
  end

  # Handle protractor
  if currentGesture > 255
    currentAngleDegrees = currentPitchDegrees  # Pinch In and Pinch Out
  elsif currentGesture > 15
    currentAngleDegrees = currentDragDegrees   # Swipe Right, Swipe Left, Swipe Up and Swipe Down
  elsif currentGesture > 0
    currentAngleDegrees = 0.0  # Tap, Doubletap, Hold and Grab
  end

  # Convert the current angle to Radians
  currentAngleRadians = (currentAngleDegrees + 90.0) * Math::PI/180  
  # Calculate the final vector for display
  finalVector = Vector2.new( (angleLength * Math.sin(currentAngleRadians)) + protractorPosition.x,
                             (angleLength * Math.cos(currentAngleRadians)) + protractorPosition.y )
  # Handle touch and mouse pointer points
  touchPosition = Array.new(MAX_TOUCH_COUNT) { Vector2.new }
  mousePosition = Vector2.new
  if currentGesture != GESTURE_NONE
    if touchCount != 0
      touchCount.times do |i|
        touchPosition[i] = GetTouchPosition(i)  # Fill the touch positions
      end
    else
      mousePosition = GetMousePosition()
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw common elements
    DrawText("*", messagePosition.x + 5, messagePosition.y + 5, 10, BLACK)
    DrawText("Example optimized for Web/HTML5\non Smartphones with Touch Screen.",
             messagePosition.x + 15, messagePosition.y + 5, 10, BLACK)
    DrawText("*", messagePosition.x + 5, messagePosition.y + 35, 10, BLACK)
    DrawText("While running on Desktop Web Browsers,\ninspect and turn on Touch Emulation.",
             messagePosition.x + 15, messagePosition.y + 35, 10, BLACK)

    # Draw last gesture
    DrawText("Last gesture", lastGesturePosition.x + 33, lastGesturePosition.y - 47, 20, BLACK)
    DrawText("Swipe         Tap       Pinch  Touch",
             lastGesturePosition.x + 17, lastGesturePosition.y - 18, 10, BLACK)
    DrawRectangle(lastGesturePosition.x + 20, lastGesturePosition.y, 20, 20,
                  (lastGesture == GESTURE_SWIPE_UP) ? RED : LIGHTGRAY)
    DrawRectangle(lastGesturePosition.x, lastGesturePosition.y + 20, 20, 20,
                  (lastGesture == GESTURE_SWIPE_LEFT) ? RED : LIGHTGRAY)
    DrawRectangle(lastGesturePosition.x + 40, lastGesturePosition.y + 20, 20, 20,
                  (lastGesture == GESTURE_SWIPE_RIGHT) ? RED : LIGHTGRAY)
    DrawRectangle(lastGesturePosition.x + 20, lastGesturePosition.y + 40, 20, 20,
                  (lastGesture == GESTURE_SWIPE_DOWN) ? RED : LIGHTGRAY)
    DrawCircle(lastGesturePosition.x + 80, lastGesturePosition.y + 16, 10,
               (lastGesture == GESTURE_TAP) ? BLUE : LIGHTGRAY)
    DrawRing(Vector2.new( lastGesturePosition.x + 103, lastGesturePosition.y + 16 ),
             6.0, 11.0, 0.0, 360.0, 0,
             (lastGesture == GESTURE_DRAG) ? LIME : LIGHTGRAY)
    DrawCircle(lastGesturePosition.x + 80, lastGesturePosition.y + 43, 10,
               (lastGesture == GESTURE_DOUBLETAP) ? SKYBLUE : LIGHTGRAY)
    DrawCircle(lastGesturePosition.x + 103, lastGesturePosition.y + 43, 10,
               (lastGesture == GESTURE_DOUBLETAP) ? SKYBLUE : LIGHTGRAY)
    DrawTriangle(Vector2.new( lastGesturePosition.x + 122, lastGesturePosition.y + 16 ),
                 Vector2.new( lastGesturePosition.x + 137, lastGesturePosition.y + 26 ),
                 Vector2.new( lastGesturePosition.x + 137, lastGesturePosition.y + 6 ),
                 (lastGesture == GESTURE_PINCH_OUT) ? ORANGE : LIGHTGRAY)
    DrawTriangle(Vector2.new( lastGesturePosition.x + 147, lastGesturePosition.y + 6 ),
                 Vector2.new( lastGesturePosition.x + 147, lastGesturePosition.y + 26 ),
                 Vector2.new( lastGesturePosition.x + 162, lastGesturePosition.y + 16 ),
                 (lastGesture == GESTURE_PINCH_OUT) ? ORANGE : LIGHTGRAY)
    DrawTriangle(Vector2.new( lastGesturePosition.x + 125, lastGesturePosition.y + 33 ),
                 Vector2.new( lastGesturePosition.x + 125, lastGesturePosition.y + 53 ),
                 Vector2.new( lastGesturePosition.x + 140, lastGesturePosition.y + 43 ),
                 (lastGesture == GESTURE_PINCH_IN) ? VIOLET : LIGHTGRAY)
    DrawTriangle(Vector2.new( lastGesturePosition.x + 144, lastGesturePosition.y + 43 ),
                 Vector2.new( lastGesturePosition.x + 159, lastGesturePosition.y + 53 ),
                 Vector2.new( lastGesturePosition.x + 159, lastGesturePosition.y + 33 ),
                 (lastGesture == GESTURE_PINCH_IN) ? VIOLET : LIGHTGRAY)
    4.times do |i|
      DrawCircle(lastGesturePosition.x + 180, lastGesturePosition.y + 7 + i*15, 5,
                 (touchCount <= i) ? LIGHTGRAY : gestureColor)
    end

    # Draw gesture log
    DrawText("Log", gestureLogPosition.x, gestureLogPosition.y, 20, BLACK)

    # Loop in both directions to print the gesture log array in the inverted order (and looping around if the index started somewhere in the middle)
    ii = gestureLogIndex
    GESTURE_LOG_SIZE.times do |i|
      ii = (ii + 1) % GESTURE_LOG_SIZE
      DrawText(gestureLog[ii], gestureLogPosition.x, gestureLogPosition.y + 410 - i*20, 20,
               (i == 0) ? gestureColor : LIGHTGRAY)
      logButton1Color = logButton2Color = nil
      case logMode
      when 3
        logButton1Color = MAROON
        logButton2Color = MAROON
      when 2
        logButton1Color = GRAY
        logButton2Color = MAROON
      when 1
        logButton1Color = MAROON
        logButton2Color = GRAY
      else
        logButton1Color = GRAY
        logButton2Color = GRAY
      end
      DrawRectangleRec(logButton1, logButton1Color)
      DrawText("Hide", logButton1.x + 7, logButton1.y + 3, 10, WHITE)
      DrawText("Repeat", logButton1.x + 7, logButton1.y + 13, 10, WHITE)
      DrawRectangleRec(logButton2, logButton2Color)
      DrawText("Hide", logButton1.x + 62, logButton1.y + 3, 10, WHITE)
      DrawText("Hold", logButton1.x + 62, logButton1.y + 13, 10, WHITE)

      # Draw protractor
      DrawText("Angle", protractorPosition.x + 55, protractorPosition.y + 76, 10, BLACK)
      angleString = "%f" % currentAngleDegrees
      angleStringDot = TextFindIndex(angleString, ".")
      angleStringTrim = TextSubtext(angleString, 0, angleStringDot + 3)
      DrawText(angleStringTrim, protractorPosition.x + 55, protractorPosition.y + 92, 20,gestureColor);
      DrawCircleV(protractorPosition, 80.0, WHITE)
      DrawLineEx(Vector2.new( protractorPosition.x - 90, protractorPosition.y ),
                 Vector2.new( protractorPosition.x + 90, protractorPosition.y ),
                 3.0, LIGHTGRAY)
      DrawLineEx(Vector2.new( protractorPosition.x, protractorPosition.y - 90 ),
                 Vector2.new( protractorPosition.x, protractorPosition.y + 90 ),
                 3.0, LIGHTGRAY)
      DrawLineEx(Vector2.new( protractorPosition.x - 80, protractorPosition.y - 45 ),
                 Vector2.new( protractorPosition.x + 80, protractorPosition.y + 45 ),
                 3.0, GREEN)
      DrawLineEx(Vector2.new( protractorPosition.x - 80, protractorPosition.y + 45 ),
                 Vector2.new( protractorPosition.x + 80, protractorPosition.y - 45 ),
                 3.0, GREEN)
      DrawText(  "0", protractorPosition.x +  96, protractorPosition.y -   9, 20, BLACK)
      DrawText( "30", protractorPosition.x +  74, protractorPosition.y -  68, 20, BLACK)
      DrawText( "90", protractorPosition.x -  11, protractorPosition.y - 110, 20, BLACK)
      DrawText("150", protractorPosition.x - 100, protractorPosition.y -  68, 20, BLACK)
      DrawText("180", protractorPosition.x - 124, protractorPosition.y -   9, 20, BLACK)
      DrawText("210", protractorPosition.x - 100, protractorPosition.y +  50, 20, BLACK)
      DrawText("270", protractorPosition.x -  18, protractorPosition.y +  92, 20, BLACK)
      DrawText("330", protractorPosition.x +  72, protractorPosition.y +  50, 20, BLACK)
      if currentAngleDegrees != 0.0
        DrawLineEx(protractorPosition, finalVector, 3.0, gestureColor)
      end

      # Draw touch and mouse pointer points
      if currentGesture != GESTURE_NONE
        if touchCount != 0
          touchCount.times do |i|
            DrawCircleV(touchPosition[i], 50.0, Fade(gestureColor, 0.5))
            DrawCircleV(touchPosition[i], 5.0, gestureColor)
          end

          if touchCount == 2
            DrawLineEx(touchPosition[0], touchPosition[1], (currentGesture == 512) ? 8.0 : 12.0, gestureColor)
          else
            DrawCircleV(mousePosition, 35.0, Fade(gestureColor, 0.5))
            DrawCircleV(mousePosition, 5.0, gestureColor)
          end
        end
      end
    end
  end
end

CloseWindow()
