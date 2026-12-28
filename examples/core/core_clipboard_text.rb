#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - clipboard text")

# Define some sample texts
sampleTexts = [
  "Hello from raylib!",
  "The quick brown fox jumps over the lazy dog",
  "Clipboard operations are useful!",
  "raylib is a simple and easy-to-use library",
  "Copy and paste me!"
]

clipboardText = ''
inputBuffer = "Hello from raylib!"  # Random initial string

# UI required variables
textBoxEditMode = false

btnCutPressed = false
btnCopyPressed = false
btnPastePressed = false
btnClearPressed = false
btnRandomPressed = false

# Set UI style
GuiSetStyle(DEFAULT, TEXT_SIZE, 20)
GuiSetIconScale(2)

SetTargetFPS(60)

draw_instr_rec       = Rectangle.new( 50, 20, 700, 36 )
text_box_rec         = Rectangle.new( 50, 120, 652, 40 )
rand_text_button_rec = Rectangle.new( 50 + 652 + 8, 120, 40, 40 )
btn_cut_rec          = Rectangle.new( 50, 180, 158, 40 )
btn_copy_rec         = Rectangle.new( 50 + 165, 180, 158, 40 )
btn_paste_rec        = Rectangle.new( 50 + 165*2, 180, 158, 40 )
btn_clear_rec        = Rectangle.new( 50 + 165*3, 180, 158, 40 )

clipboard_label_rec  = Rectangle.new( 50, 260, 700, 40 )
clipboard_box_rec    = Rectangle.new( 50, 300, 700, 40 )
clipboard_instr_rec  = Rectangle.new( 50, 360, 700, 40 )

until WindowShouldClose()
  # Handle button interactions
  if btnCutPressed
    SetClipboardText(inputBuffer)
    clipboardText = GetClipboardText()
    inputBuffer = ''
  end

  if btnCopyPressed
    SetClipboardText(inputBuffer)  # Copy text to clipboard
    clipboardText = GetClipboardText()  # Get text from clipboard
  end

  if btnPastePressed
    # Paste text from clipboard
    clipboardText = GetClipboardText()
    inputBuffer = clipboardText if clipboardText
  end

  if btnClearPressed
    inputBuffer = ''
  end

  if btnRandomPressed
    # Get random text from sample list
    inputBuffer = sampleTexts[GetRandomValue(0, sampleTexts.length - 1)].dup
  end

  # Quick cut/copy/paste with keyboard shortcuts
  if IsKeyDown(KEY_LEFT_CONTROL) || IsKeyDown(KEY_RIGHT_CONTROL)
    if IsKeyPressed(KEY_X)
      SetClipboardText(inputBuffer)
      inputBuffer = ''
    end

    if IsKeyPressed(KEY_C)
      SetClipboardText(inputBuffer)
    end

    if IsKeyPressed(KEY_V)
      clipboardText = GetClipboardText()
      if clipboardText
        inputBuffer = clipboardText
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw instructions
    GuiLabel(draw_instr_rec, "Use the BUTTONS or KEY SHORTCUTS:")
    DrawText("[CTRL+X] - CUT | [CTRL+C] COPY | [CTRL+V] | PASTE", 50, 60, 20, MAROON)

    # Draw text box
    if GuiTextBox(text_box_rec, inputBuffer, 256, textBoxEditMode)
      textBoxEditMode = !textBoxEditMode
    end

    # Random text button
    btnRandomPressed = GuiButton(rand_text_button_rec, "#77#")

    # Draw buttons
    btnCutPressed   = GuiButton(btn_cut_rec,   "#17#CUT")
    btnCopyPressed  = GuiButton(btn_copy_rec,  "#16#COPY")
    btnPastePressed = GuiButton(btn_paste_rec, "#18#PASTE")
    btnClearPressed = GuiButton(btn_clear_rec, "#143#CLEAR")

    # Draw clipboard status
    GuiSetState(STATE_DISABLED)
    GuiLabel(clipboard_label_rec, "Clipboard current text data:")
    GuiSetStyle(TEXTBOX, TEXT_READONLY, 1)
    GuiTextBox(clipboard_box_rec, clipboardText, 256, false)
    GuiSetStyle(TEXTBOX, TEXT_READONLY, 0)
    GuiLabel(clipboard_instr_rec, "Try copying text from other applications and pasting here!")
    GuiSetState(STATE_NORMAL)
  end
end

CloseWindow()
