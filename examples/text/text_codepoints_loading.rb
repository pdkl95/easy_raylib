#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

# Text to be displayed, must be UTF-8 (save this code file as UTF-8)
# NOTE: It can contain all the required text for the game,
# this text will be scanned to get all the required codepoints
text = "いろはにほへと　ちりぬるを\nわかよたれそ　つねならむ\nうゐのおくやま　けふこえて\nあさきゆめみし　ゑひもせす"

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - codepoints loading")

# Remove codepoint duplicates if requested
# WARNING: This process could be a bit slow if there text to process is very long
# RUBY NOTE: Replaced this with the obvious ruby stdlib features.
#            Many (most?) of raylibs string-manipulation functions should
#            probably be replaced with e.g. standard String/Array equivalents.
def codepointRemoveDuplicates(codepoints, codepointCount)
  codepointsNoDups = codepoints.uniq
  [ codepointsNoDups, codepointsNoDups.length ]
end

# Convert each utf-8 character into its
# corresponding codepoint in the font file
#codepointCount = 0.to_mut
#codepoints = LoadCodepoints(text, codepointCount)
codepoints = text.codepoints
codepointCount = codepoints.length

# Removed duplicate codepoints to generate smaller font atlas
codepointsNoDups, codepointsNoDupsCount = codepointRemoveDuplicates(codepoints, codepointCount)
UnloadCodepoints(codepoints)

File.open("codepoints.dump", "w") do |f|
  codepointsNoDups.each do |codepoint|
    f.puts(codepoint)
  end
end

# Load font containing all the provided codepoint glyphs
# A texture font atlas is automatically generated
font = LoadFontEx(File.join(RESOURCES_DIR, "DotGothic16-Regular.ttf"), 36, codepointsNoDups, codepointsNoDupsCount)

# Set bilinear scale filter for better font scaling
SetTextureFilter(font.texture, TEXTURE_FILTER_BILINEAR)

SetTextLineSpacing(20)  # Set line spacing for multiline text (when line breaks are included '\n')

showFontAtlas = false

codepointSize = 0.to_mut
ptr = text

SetTargetFPS(60)

until WindowShouldClose()
  showFontAtlas = !showFontAtlas if IsKeyPressed(KEY_SPACE)

  # Testing code: getting next and previous codepoints on provided text
  if IsKeyPressed(KEY_RIGHT)
    # Get next codepoint in string and move pointer
    GetCodepointNext(ptr, codepointSize)
    ptr += codepointSize
  elsif IsKeyPressed(KEY_LEFT)
    # Get previous codepoint in string and move pointer
    GetCodepointPrevious(ptr, &codepointSize)
    ptr -= codepointSize
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawRectangle(0, 0, GetScreenWidth(), 70, BLACK)
    DrawText("Total codepoints contained in provided text: %i" % codepointCount, 10, 10, 20, GREEN)
    DrawText("Total codepoints required for font atlas (duplicates excluded): %i" % codepointsNoDupsCount, 10, 40, 20, GREEN)

    if showFontAtlas
      # Draw generated font texture atlas containing provided codepoints
      DrawTexture(font.texture, 150, 100, BLACK)
      DrawRectangleLines(150, 100, font.texture.width, font.texture.height, BLACK)
    else
      # Draw provided text with loaded font, containing all required codepoint glyphs
      DrawTextEx(font, text, Vector2.new( 160, 110 ), 48, 5, BLACK)
    end

    DrawText("Press SPACE to toggle font atlas view!", 10, GetScreenHeight() - 30, 20, GRAY)
  end
end

UnloadFont(font)

CloseWindow()
