#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

TEXT_ALIGN_LEFT   = 0
TEXT_ALIGN_TOP    = 0
TEXT_ALIGN_CENTRE = 1
TEXT_ALIGN_MIDDLE = 1
TEXT_ALIGN_RIGHT  = 2
TEXT_ALIGN_BOTTOM = 2

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - words alignment")

# Define the rectangle we will draw the text in
textContainerRect = Rectangle.new(
  screenWidth.to_f/2 - screenWidth.to_f/4,
  screenHeight.to_f/2 - screenHeight.to_f/3,
  screenWidth.to_f/2,
  screenHeight.to_f*2/3
)

# Some text to display the current alignment
textAlignNameH = [ "Left", "Centre", "Right" ]
textAlignNameV = [ "Top", "Middle", "Bottom" ]

# Define the text we're going to draw in the rectangle
wordIndex = 0
wordCount = 0.to_mut
words = TextSplit("raylib is a simple and easy-to-use library to enjoy videogames programming", ' ', wordCount)

# Initialize the font size we're going to use
fontSize = 40

# And of course the font...
font = GetFontDefault()

# Initialize the alignment variables
hAlign = TEXT_ALIGN_CENTRE
vAlign = TEXT_ALIGN_MIDDLE

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyPressed(KEY_LEFT)
    hAlign = hAlign - 1 if hAlign > 0
  end

  if IsKeyPressed(KEY_RIGHT)
    hAlign = hAlign + 1
    hAlign = 2 if hAlign > 2
  end

  if IsKeyPressed(KEY_UP)
    vAlign = vAlign - 1 if vAlign > 0
  end

  if IsKeyPressed(KEY_DOWN)
    vAlign = vAlign + 1
    vAlign = 2 if vAlign > 2
  end

  # One word per second
  if wordCount > 0
    wordIndex = GetTime().to_i % wordCount
  else
    wordIndex = 0
  end

  BeginDrawing() do
    ClearBackground(DARKBLUE)

    DrawText("Use Arrow Keys to change the text alignment", 20, 20, 20, LIGHTGRAY)
    DrawText(TextFormat("Alignment: Horizontal = %s, Vertical = %s", textAlignNameH[hAlign], textAlignNameV[vAlign]), 20, 40, 20, LIGHTGRAY)

    DrawRectangleRec(textContainerRect, BLUE)

    # Get the size of the text to draw
    textSize = MeasureTextEx(font, words[wordIndex], fontSize, fontSize * 0.1)

    # Calculate the top-left text position based on the rectangle and alignment
    textPos = Vector2.new(
      textContainerRect.x + Lerp(0.0, textContainerRect.width  - textSize.x, hAlign*0.5),
      textContainerRect.y + Lerp(0.0, textContainerRect.height - textSize.y, vAlign*0.5)
    )

    # Draw the text
    DrawTextEx(font, words[wordIndex], textPos, fontSize, fontSize*0.1, RAYWHITE)

  end
end

CloseWindow()
