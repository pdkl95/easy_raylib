#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - inline styling")

textSize = Vector2.new   # Measure text box for provided font and text
colRandom = RED.dup      # Random color used on text
frameCounter = 0         # Used to generate a new random color every certain frames

SetTargetFPS(60)

# Draw text using inline styling
# PARAM: color is the default text color, background color is BLANK by default
# NOTE: Using input color as the base alpha multiplied to inline styles
# RUBY NOTE: Rewrote this completely because the C-style of walking pointers
#            along arrays is a hastle to implement in ruby (esp. when ruby
#            has many tools for solving this type of problem).
def drawTextStyled(font, text, position, fontSize, spacing, color)
  # Text inline styling strategy used: [ ] delimiters for format
  # - Define foreground color:      [cRRGGBBAA]
  # - Define background color:      [bRRGGBBAA]
  # - Reset formating:              [r]
  # Example: [bAA00AAFF][cFF0000FF]red text on gray background[r] normal text

  if font.texture.id == 0
    font = GetFontDefault()
  end

  colFront = color
  colBack = BLANK
  backRecPadding = 4  # Background rectangle padding

  textOffsetY = 0.0
  textOffsetX = 0.0
  textLineSpacing = 0.0
  scaleFactor = fontSize/font.baseSize

  text.split(/(\[.*?\])/) do |text_section|
    case text_section
    when '' then next
      # nothing to do for empty strings

    when /\A\[.*\]\z/
      # it's a format tag
      tag = text_section[1, text_section.length - 2]
      command = tag.slice!(0, 1)
      case command
      when 'c'
        colFront = Color.new(*tag.scan(/(\h\h)/).map{ |x| x.first.to_i(16) })

      when 'b'
        colBack  = Color.new(*tag.scan(/(\h\h)/).map{ |x| x.first.to_i(16) })

      when 'r'
        colFront = color
        colBack  = BLANK

      else
        puts "WARNING: Unknown text format command '#{command}' in #{text_section.inspect}"
      end

    else
      # it's regular text
      size = MeasureTextEx(font, text_section, fontSize, spacing)

      if colBack.a > 0
        rec = Rectangle.new(
          position.x + textOffsetX,
          position.y + textOffsetY - backRecPadding,
          size.x + spacing,
          fontSize + 2*backRecPadding
        )
        DrawRectangleRec(rec, colBack)
      end

      pos = Vector2.new(
        position.x + textOffsetX,
        position.y + textOffsetY
      )

      DrawTextEx(font, text_section, pos, fontSize, spacing, colFront)

      textOffsetX += size.x + spacing
    end
  end
end

# Measure inline styled text
# NOTE: Measuring styled text requires skipping styling data
# WARNING: Not considering line breaks
# RUBY NOTE: similar to drawTextSyyled, rewritten to utilize ruby's strengths
def measureTextStyled(font, text, fontSize, spacing)
  MeasureTextEx(font, text.gsub(/\[.*?\]/, ''), fontSize, spacing)
end

until WindowShouldClose()
  frameCounter += 1

  if (frameCounter % 20) == 0
    colRandom.r = GetRandomValue(0, 255)
    colRandom.g = GetRandomValue(0, 255)
    colRandom.b = GetRandomValue(0, 255)
    colRandom.a = 255
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Text inline styling strategy used: [ ] delimiters for format
    # - Define foreground color:      [cRRGGBBAA]
    # - Define background color:      [bRRGGBBAA]
    # - Reset formating:              [r]
    # Colors defined with [cRRGGBBAA] or [bRRGGBBAA] are multiplied by the base color alpha
    # This allows global transparency control while keeping per-section styling (ex. text fade effects)
    # Example: [bAA00AAFF][cFF0000FF]red text on gray background[r] normal text

    drawTextStyled(GetFontDefault(), "This changes the [cFF0000FF]foreground color[r] of provided text!!!",
                   Vector2.new( 100, 80 ), 20.0, 2.0, BLACK)

    drawTextStyled(GetFontDefault(), "This changes the [bFF00FFFF]background color[r] of provided text!!!",
                   Vector2.new( 100, 120 ), 20.0, 2.0, BLACK)

    drawTextStyled(GetFontDefault(), "This changes the [c00ff00ff][bff0000ff]foreground and background colors[r]!!!",
                   Vector2.new( 100, 160 ), 20.0, 2.0, BLACK)

    drawTextStyled(GetFontDefault(), "This changes the [c00ff00ff]alpha[r] relative [cffffffff][b000000ff]from source[r] [cff000088]color[r]!!!",
                   Vector2.new( 100, 200 ), 20.0, 2.0, Color.new( 0, 0, 0, 100 ))

    # Get pointer to formated text
    text = "Let's be [c%02x%02x%02xFF]CREATIVE[r] !!!" % [colRandom.r, colRandom.g, colRandom.b]
    drawTextStyled(GetFontDefault(), text, Vector2.new( 100, 240 ), 40.0, 2.0, BLACK)

    textSize = measureTextStyled(GetFontDefault(), text, 40.0, 2.0)
    DrawRectangleLines(100, 240, textSize.x, textSize.y, GREEN)
  end
end

CloseWindow()
