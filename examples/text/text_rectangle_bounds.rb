#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [text] example - rectangle bounds")

text = "Text cannot escape\tthis container\t...word wrap also works when active so here's a long text for testing.\n\nLorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Nec ullamcorper sit amet risus nullam eget felis eget."

resizing = false
wordWrap = true

container = Rectangle.new( 25.0,
                           25.0,
                           screenWidth  - 50.0,
                           screenHeight - 250.0 )

resizer = Rectangle.new( container.x + container.width  - 17,
                         container.y + container.height - 17,
                         14,
                         14 )

minWidth  = 60.0
minHeight = 60.0
maxWidth  = screenWidth  -  50.0
maxHeight = screenHeight - 160.0

lastMouse = Vector2.zero
borderColor = MAROON
font = GetFontDefault()

SetTargetFPS(60)

mouse = Vector2.zero

module BoxedText
  def draw(font, text, rec, fontSize, spacing, wordWrap, tint)
    drawSelectable(font, text, rec, fontSize, spacing, wordWrap, tint, 0, 0, WHITE, WHITE)
  end

  MEASURE_STATE = 0
  DRAW_STATE = 1

  def drawSelectable(font, text, rec, fontSize, spacing, wordWrap, tint, selectStart, selectLength, selectTint, selectBackTint)
    length = TextLength(text)

    textOffsetY = 0.0
    textOffsetX = 0.0

    scaleFactor = fontSize / font.baseSize.to_f

    state = wordWrap ? MEASURE_STATE : DRAW_STATE;

    startLine = -1
    endLine = -1
    lastk = -1

    i = 0
    k = 0

    while i < length
      codepointByteCount = 0.to_mut
      ti = text[i]
      codepoint = GetCodepoint(ti, codepointByteCount)
      index = GetGlyphIndex(font, codepoint)

      codepointByteCount = 1 if codepoint == 0x3f
      i += codepointByteCount - 1

      glyphWidth = 0
      if codepoint != "\n".ord
        glyphWidth = if font.glyphs[index].advanceX == 0
                       font.recs[index].width * scaleFactor
                     else
                       font.glyphs[index].advanceX * scaleFactor
                     end

        if (i + 1 < length)
          glyphWidth = glyphWidth + spacing
        end
      end

      if state == MEASURE_STATE
        if (codepoint == " ".ord) || (codepoint == "\t".ord) || (codepoint == "\n".ord)
          endLine = i
        end

        if (textOffsetX + glyphWidth) > rec.width
          endLine = if endLine < 1 then i else endLine end
          endLine -= codepointByteCount if i == endLine
          if (startLine + codepointByteCount) == endLine
            endLine = i - codepointByteCount
          end

          state = 1 - state

        elsif (i + 1) == length
          endLine = i
          state = 1 - state
        elsif codepoint == "\n".ord
          state = 1 - state
        end

        if state == DRAW_STATE
          textOffsetX = 0
          i = startLine
          glyphWidth = 0

          tmp = lastk
          lastk = k - 1
          k = tmp
        end
      
      else
        if codepoint == "\n".ord
          if !wordWrap
            textOffsetY += (font.baseSize + font.baseSize.to_f/2.0) * scaleFactor
            textOffsetX = 0
          end

        else
          if !wordWrap && ((textOffsetX + glyphWidth) > rec.width)
            textOffsetY += (font.baseSize + font.baseSize.to_f / 2.0) * scaleFactor
            textOffsetX = 0
          end

          break if (textOffsetY + font.baseSize*scaleFactor) > rec.height

          isGlyphSelected = false

          if (selectStart >= 0) && (k >= selectStart) && (k < (selectStart + selectLength))
            rec = Rectangle.new( rec.x + textOffsetX - 1,
                                 rec.y + textOffsetY,
                                 glyphWidth,
                                 font.baseSize.to_f * scaleFactor)
            DrawRectangleRec(rec, selectBackTint)
            isGlyphSelected = true
          end

          if (codepoint != " ".ord) && (codepoint != "\t".ord)
            offsetv2 = Vector2.new( rec.x + textOffsetX, rec.y + textOffsetY )
            DrawTextCodepoint(font, codepoint, offsetv2, fontSize, isGlyphSelected ? selectTint : tint)
          end
        end

        
        if wordWrap && (i == endLine)
          textOffsetY += (font.baseSize + font.baseSize.to_f/2) * scaleFactor
          textOffsetX = 0
          startLine = endLine
          endLine = -1
          glyphWidth = 0
          selectStart += lastk - k
          k = lastk

          state = 1 - state
        end
      end

      if (textOffsetX != 0) || (codepoint != " ".ord)
        textOffsetX += glyphWidth
      end

      i += 1
      k += 1
    end
  end

  extend self
end

container_rect = Rectangle.new

until WindowShouldClose()
  wordWrap = !wordWrap if IsKeyPressed(KEY_SPACE)

  mouse.copy GetMousePosition()

  if CheckCollisionPointRec(mouse, container)
    borderColor = Fade(MAROON, 0.4)
  elsif !resizing
    borderColor = MAROON
  end

  if resizing
    resizing = false if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)

    width = container.width + (mouse.x - lastMouse.x)
    container.width = if width > minWidth
                        if width < maxWidth then width else maxWidth end
                      else
                        minWidth
                      end

    height = container.height + (mouse.y - lastMouse.y)
    container.height = if height > minHeight
                         if height < maxHeight then height else maxHeight end
                       else
                         minHeight;
                       end
  else  # !resizing
    if IsMouseButtonDown(MOUSE_BUTTON_LEFT) && CheckCollisionPointRec(mouse, resizer)
      resizing = true
    end
  end

  resizer.x = container.x + container.width  - 17
  resizer.y = container.y + container.height - 17

  lastMouse.copy mouse

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawRectangleLinesEx(container, 3, borderColor)

    container_rect.set(
      container.x + 4,
      container.y + 4,
      container.width - 4,
      container.height - 4
    )
    BoxedText.draw(font, text, container_rect, 20.0, 2.0, wordWrap, GRAY)

    DrawRectangleRec(resizer, borderColor)

    DrawRectangle(0, screenHeight - 54, screenWidth, 54, GRAY)
    DrawRectangleRec(Rectangle.new( 382.0, screenHeight - 34.0, 12.0, 12.0 ), MAROON)

    DrawText("Word Wrap: ", 313, screenHeight-115, 20, BLACK)
    if wordWrap
      DrawText("ON", 447, screenHeight - 115, 20, RED)
    else
      DrawText("OFF", 447, screenHeight - 115, 20, BLACK)
    end

    DrawText("Press [SPACE] to toggle word wrap", 218, screenHeight - 86, 20, GRAY)

    DrawText("Click hold & drag the    to resize the container", 155, screenHeight - 38, 20, RAYWHITE)
  end
end

CloseWindow()
