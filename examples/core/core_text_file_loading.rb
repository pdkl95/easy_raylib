#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - text file loading")

cam = Camera2D.new(
  offset: Vector2.new(0, 0),
  target: Vector2.zero, #[0, 0],
  rotation: 0,
  zoom: 1
)
p cam

# Loading text file from resources/text_file.txt
fileName = File.join(RESOURCES_DIR, "text_file.txt")
text = LoadFileText(fileName)

# Loading all the text lines
#lineCount = 0.to_mut
#lines = LoadTextLines(text, lineCount)

# Stylistic choises
fontSize = 20
textTop = 25 + fontSize  # Top of the screen from where the text is rendered
wrapWidth = screenWidth - 20

lines = []
text.split("\n").each do |line|
  curline = []
  cursum = 0
  line.split(/\s/).map do |word|
    spword = if curline.empty?
               word
             else
               " #{word}"
             end
    size = MeasureText(spword, fontSize)
    if cursum + size < wrapWidth
      curline << spword
      cursum += size
    else
      lines << curline.join('')
      curline = [word]
      cursum = MeasureText(word, fontSize)
    end
  end
  lines << curline.join('')
end
lineCount = lines.length

# Calculating the total height so that we can show a scrollbar
textHeight = 0

lines.each do |line|
  size = MeasureTextEx(GetFontDefault(), line, fontSize, 2)
  textHeight += size.y + 10
end

# A simple scrollbar on the side to show how far we have read into the file
scrollBar = Rectangle.new(
  x: screenWidth.to_f - 5,
  y: 0,
  width: 5,
  height: screenHeight * 100.0/(textHeight - screenHeight) # Scrollbar height is just a percentage
)

SetTargetFPS(60)

default_font = GetFontDefault()

until WindowShouldClose()
  scroll = GetMouseWheelMove()
  cam.target.y -= scroll * fontSize * 1.5   # Choosing an arbitrary speed for scroll

  # Snapping to 0 if we go too far back
  cam.target.y = 0 if cam.target.y < 0

  # Ensuring that the camera does not scroll past all text
  if cam.target.y > textHeight - screenHeight + textTop
    cam.target.y = textHeight.to_f - screenHeight + textTop
  end

  # Computing the position of the scrollBar depending on the percentage of text covered
  scrollBar.y = Lerp(textTop.to_f, screenHeight.to_f - scrollBar.height, (cam.target.y - textTop).to_f/(textHeight - screenHeight))

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode2D(cam) do
      # Going through all the read lines
      t = textTop
      lineCount.times do |i|
        # Each time we go through and calculate the height of the text to move the cursor appropriately
        size = if lines[i].empty?
                 # Fix for empty line in the text file
                 MeasureTextEx( default_font, " ", fontSize, 2)
               else
                 MeasureTextEx( default_font, lines[i], fontSize, 2)
               end

        DrawText(lines[i], 10, t, fontSize, RED)

        # Inserting extra space for real newlines,
        # wrapped lines are rendered closer together
        t += size.y.to_i + 10
      end
    end

    # Header displaying which file is being read currently
    DrawRectangle(0, 0, screenWidth, textTop - 10, BEIGE)
    DrawText("File: %s" % fileName, 10, 10, fontSize, MAROON)

    DrawRectangleRec(scrollBar, MAROON)
  end
end

# not required - UnloadFileText is a NOOP
#UnloadFileText(text)

CloseWindow()
