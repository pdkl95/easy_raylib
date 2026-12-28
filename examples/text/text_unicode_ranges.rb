#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

EasyRaylib::Options.max_gather_buffer_size = 120000

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - unicode ranges")

# Load font with default Unicode range: Basic ASCII [32-127]
font = LoadFont(File.join(RESOURCES_DIR, "NotoSansTC-Regular.ttf"))
SetTextureFilter(font.texture, TEXTURE_FILTER_BILINEAR)

unicodeRange = 0           # Track the ranges of codepoints added to font
prevUnicodeRange = 0       # Previous Unicode range to avoid reloading every frame

SetTargetFPS(60)

# Add codepoint range to existing font
def addCodepointRange(font, fontPath, start, stop)
  rangeSize = stop - start + 1
  currentRangeSize = font.glyphCount

  # TODO: Load glyphs from provided vector font (if available),
  # add them to existing font, regenerating font image and texture

  updatedCodepointCount = currentRangeSize + rangeSize
  updatedCodepoints = Array.new(updatedCodepointCount, 0)

  # Get current codepoint list
  currentRangeSize.times do |i|
    updatedCodepoints[i] = font.glyphs[i].value
  end

  # Add new codepoints to list (provided range)
  currentRangeSize.upto(updatedCodepointCount) do |i|
    updatedCodepoints[i] = start + (i - currentRangeSize)
  end

  UnloadFont(*font)
  LoadFontEx(File.join(RESOURCES_DIR, fontPath), 32, updatedCodepoints, updatedCodepointCount)
end

until WindowShouldClose()
  if unicodeRange != prevUnicodeRange
    UnloadFont(font)

    # Load font with default Unicode range: Basic ASCII [32-127]
    font = LoadFont(File.join(RESOURCES_DIR, "NotoSansTC-Regular.ttf"))

    # Add required ranges to loaded font
    # RUBY NOTE: simulating C-style fall-through
    #case unicodeRange
    #when 5
    # if unicodeRange >= 5
    #   # Unicode range: Devanari, Arabic, Hebrew
    #   # WARNING: Glyphs not available on provided font!
    #   font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x900, 0x97f)  # Devanagari
    #   font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x600, 0x6ff)  # Arabic
    #   font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x5d0, 0x5ea)  # Hebrew
    # end

    #when 4
    if unicodeRange >= 4
      # Unicode range: CJK (Japanese and Chinese)
      # WARNING: Loading thousands of codepoints requires lot of time!
      # A better strategy is prefilter the required codepoints for the text
      # in the game and just load the required ones
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x4e00, 0x9fff)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x3400, 0x4dbf)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x3000, 0x303f)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x3040, 0x309f)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x30A0, 0x30ff)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x31f0, 0x31ff)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0xff00, 0xffef)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0xac00, 0xd7af)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x1100, 0x11ff)
    end

    #when 3
    if unicodeRange >= 3
      # Unicode range: Cyrillic
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x400, 0x4ff)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x500, 0x52f)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x2de0, 0x2Dff)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0xa640, 0xA69f)
    end

    #when 2
    if unicodeRange >= 2
      # Unicode range: Greek
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x370, 0x3ff)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x1f00, 0x1fff)
    end

    #when 1
    if unicodeRange >= 1
      # Unicode range: European Languages
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0xc0, 0x17f)
      font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x180, 0x24f)
      #font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x1e00, 0x1eff)
      #font = addCodepointRange(font, "NotoSansTC-Regular.ttf", 0x2c60, 0x2c7f)
    end

    prevUnicodeRange = unicodeRange
    SetTextureFilter(font.texture, TEXTURE_FILTER_BILINEAR)  # Set font atlas scale filter
  end

  if IsKeyPressed(KEY_ZERO)
    unicodeRange = 0
  elsif IsKeyPressed(KEY_ONE)
    unicodeRange = 1
  elsif IsKeyPressed(KEY_TWO)
    unicodeRange = 2
  elsif IsKeyPressed(KEY_THREE)
    unicodeRange = 3
  elsif IsKeyPressed(KEY_FOUR)
    unicodeRange = 4
  # elsif IsKeyPressed(KEY_FIVE)
  #   unicodeRange = 5
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("ADD CODEPOINTS: [1][2][3][4]", 20, 20, 20, MAROON)

    # Render test strings in different languages
    DrawTextEx(font, "> English: Hello World!", Vector2.new( 50, 70 ), 32, 1, DARKGRAY)  # English
    DrawTextEx(font, "> Español: Hola mundo!", Vector2.new( 50, 120 ), 32, 1, DARKGRAY)  # Spanish
    DrawTextEx(font, "> Ελληνικά: Γειά σου κόσμε!", Vector2.new( 50, 170 ), 32, 1, DARKGRAY)  # Greek
    DrawTextEx(font, "> Русский: Привет мир!", Vector2.new( 50, 220 ), 32, 0, DARKGRAY)   # Russian
    DrawTextEx(font, "> 中文: 你好世界!", Vector2.new( 50, 270 ), 32, 1, DARKGRAY)          # Chinese
    DrawTextEx(font, "> 日本語: こんにちは世界!", Vector2.new( 50, 320 ), 32, 1, DARKGRAY)  # Japanese
    #DrawTextEx(font, "देवनागरी: होला मुंडो!", Vector2.new( 50, 350 ), 32, 1, DARKGRAY)     # Devanagari (glyphs not available in font)

    # Draw font texture scaled to screen
    atlasScale = 380.0 / font.texture.width
    DrawRectangleRec(Rectangle.new( 400.0, 16.0, font.texture.width * atlasScale, font.texture.height * atlasScale ), BLACK)
    DrawTexturePro(font.texture, Rectangle.new( 0, 0, font.texture.width, font.texture.height ),
                   Rectangle.new( 400.0, 16.0, font.texture.width * atlasScale, font.texture.height * atlasScale ),
                   Vector2.new( 0, 0 ), 0.0, WHITE)
    DrawRectangleLines(400, 16, 380, 380, RED)

    DrawText("ATLAS SIZE: %ix%i px (x%02.2f)" % [font.texture.width, font.texture.height, atlasScale], 20, 380, 20, BLUE)
    DrawText("CODEPOINTS GLYPHS LOADED: %i" % font.glyphCount, 20, 410, 20, LIME)

    # Display font attribution
    DrawText("Font: Noto Sans TC. License: SIL Open Font License 1.1", screenWidth - 300, screenHeight - 20, 10, GRAY)

    if prevUnicodeRange != unicodeRange
      DrawRectangle(0, 0, screenWidth, screenHeight, Fade(WHITE, 0.8))
      DrawRectangle(0, 125, screenWidth, 200, GRAY)
      DrawText("GENERATING FONT ATLAS...", 120, 210, 40, BLACK)
    end
  end
end

UnloadFont(font)

CloseWindow()
