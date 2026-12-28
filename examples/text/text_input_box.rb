#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

MAX_INPUT_CHARS = 9

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - input box")

name = Array.new(MAX_INPUT_CHARS + 1, 0)      # NOTE: One extra space required for null terminator char '\0'
letterCount = 0

textBox = Rectangle.new( screenWidth/2.0 - 100, 180, 225, 50 )
mouseOnText = false

framesCounter = 0

SetTargetFPS(60)

current_mouse_cursor = MOUSE_CURSOR_DEFAULT
utf8Size = 0.to_mut

# Check if any key is pressed
# NOTE: We limit keys check to keys between 32 (KEY_SPACE) and 126
def isAnyKeyPressed
  keyPressed = false
  key = GetKeyPressed()

  if (key >= 32) && (key <= 126)
    keyPressed = true
  end

  keyPressed
end

until WindowShouldClose()
  if CheckCollisionPointRec(GetMousePosition(), textBox)
    mouseOnText = true
  else
    mouseOnText = false
  end

  if mouseOnText
    # Set the window's cursor to the I-Beam
    if current_mouse_cursor != MOUSE_CURSOR_IBEAM
      SetMouseCursor(MOUSE_CURSOR_IBEAM)
      current_mouse_cursor = MOUSE_CURSOR_IBEAM
    end

    # Get char pressed (unicode character) on the queue
    key = GetCharPressed()

    # Check if more characters have been pressed on the same frame
    while key > 0
      # NOTE: Only allow keys in range [32..125]
      if (key >= 32) && (key <= 125) && (letterCount < MAX_INPUT_CHARS)
        name[letterCount] = key
        name[letterCount+1] = 0  # Add null terminator at the end of the string
        letterCount += 1
      end

      key = GetCharPressed()  # Check next character in the queue
    end

    if IsKeyPressed(KEY_BACKSPACE)
      letterCount -= 1
      letterCount = 0 if letterCount < 0
      name[letterCount] = 0
    end
  else
    if current_mouse_cursor != MOUSE_CURSOR_DEFAULT
      SetMouseCursor(MOUSE_CURSOR_DEFAULT)
      current_mouse_cursor = MOUSE_CURSOR_DEFAULT
    end
  end

  if mouseOnText
    framesCounter += 1
  else
    framesCounter = 0
  end

  namestr = name.reject do |c|
    c == 0
  end.map do |c|
    CodepointToUTF8(c, utf8Size)
  end.join('')

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("PLACE MOUSE OVER INPUT BOX!", 240, 140, 20, GRAY)

    DrawRectangleRec(textBox, LIGHTGRAY)
    if mouseOnText
      DrawRectangleLines(textBox.x, textBox.y, textBox.width, textBox.height, RED)
    else
      DrawRectangleLines(textBox.x, textBox.y, textBox.width, textBox.height, DARKGRAY)
    end
    DrawText(namestr, textBox.x + 5, textBox.y + 8, 40, MAROON)

    DrawText("INPUT CHARS: %i/%i" % [letterCount, MAX_INPUT_CHARS], 315, 250, 20, DARKGRAY)

    if mouseOnText
      if letterCount < MAX_INPUT_CHARS
        # Draw blinking underscore char
        if ((framesCounter/20)%2) == 0
          DrawText("_", textBox.x + 8 + MeasureText(namestr, 40), textBox.y + 12, 40, MAROON);
        end
      else
        DrawText("Press BACKSPACE to delete chars...", 230, 300, 20, GRAY)
      end
    end
  end
end

CloseWindow()
