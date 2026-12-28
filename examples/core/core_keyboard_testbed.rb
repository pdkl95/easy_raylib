#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

KEY_REC_SPACING = 4

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - keyboard testbed")

SetExitKey(KEY_NULL)  # Avoid exit on KEY_ESCAPE

# Keyboard line 01
line01KeyWidths = Array.new(15, 45)
line01KeyWidths[13] = 62   # PRINTSCREEN
line01Keys = [
  KEY_ESCAPE, KEY_F1, KEY_F2, KEY_F3, KEY_F4, KEY_F5,
  KEY_F6, KEY_F7, KEY_F8, KEY_F9, KEY_F10, KEY_F11,
  KEY_F12, KEY_PRINT_SCREEN, KEY_PAUSE
]

# Keyboard line 02
line02KeyWidths = Array.new(15, 45)
line02KeyWidths[0] = 25    # GRAVE
line02KeyWidths[13] = 82   # BACKSPACE
line02Keys = [
  KEY_GRAVE, KEY_ONE, KEY_TWO, KEY_THREE, KEY_FOUR,
  KEY_FIVE, KEY_SIX, KEY_SEVEN, KEY_EIGHT, KEY_NINE,
  KEY_ZERO, KEY_MINUS, KEY_EQUAL, KEY_BACKSPACE, KEY_DELETE
]

# Keyboard line 03
line03KeyWidths = Array.new(15, 45)
line03KeyWidths[0] = 50    # TAB
line03KeyWidths[13] = 57   # BACKSLASH
line03Keys = [
  KEY_TAB, KEY_Q, KEY_W, KEY_E, KEY_R, KEY_T, KEY_Y,
  KEY_U, KEY_I, KEY_O, KEY_P, KEY_LEFT_BRACKET,
  KEY_RIGHT_BRACKET, KEY_BACKSLASH, KEY_INSERT
]

# Keyboard line 04
line04KeyWidths = Array.new(14, 45)
line04KeyWidths[0] = 68    # CAPS
line04KeyWidths[12] = 88   # ENTER
line04Keys = [
  KEY_CAPS_LOCK, KEY_A, KEY_S, KEY_D, KEY_F, KEY_G,
  KEY_H, KEY_J, KEY_K, KEY_L, KEY_SEMICOLON,
  KEY_APOSTROPHE, KEY_ENTER, KEY_PAGE_UP
]

# Keyboard line 05
line05KeyWidths = Array.new(14, 45)
line05KeyWidths[0] = 80    # LSHIFT
line05KeyWidths[11] = 76   # RSHIFT
line05Keys = [
  KEY_LEFT_SHIFT, KEY_Z, KEY_X, KEY_C, KEY_V, KEY_B,
  KEY_N, KEY_M, KEY_COMMA, KEY_PERIOD, #KEY_MINUS
  KEY_SLASH, KEY_RIGHT_SHIFT, KEY_UP, KEY_PAGE_DOWN
]

# Keyboard line 06
line06KeyWidths = Array.new(11, 45)
line06KeyWidths[0] = 80    # LCTRL
line06KeyWidths[3] = 208   # SPACE
line06KeyWidths[7] = 60    # RCTRL
line06Keys = [
  KEY_LEFT_CONTROL, KEY_LEFT_SUPER, KEY_LEFT_ALT,
  KEY_SPACE, KEY_RIGHT_ALT, 162, KEY_NULL,
  KEY_RIGHT_CONTROL, KEY_LEFT, KEY_DOWN, KEY_RIGHT
]

keyboardOffset = Vector2.new( 26, 80 )

SetTargetFPS(60)

# Get keyboard keycode as text (US keyboard)
# NOTE: Mapping for other keyboard layouts can be done here
def getKeyText(key)
  case key
  when KEY_APOSTROPHE      then return "'"          # Key: '
  when KEY_COMMA           then return ","          # Key: ,
  when KEY_MINUS           then return "-"          # Key: -
  when KEY_PERIOD          then return "."          # Key: .
  when KEY_SLASH           then return "/"          # Key: /
  when KEY_ZERO            then return "0"          # Key: 0
  when KEY_ONE             then return "1"          # Key: 1
  when KEY_TWO             then return "2"          # Key: 2
  when KEY_THREE           then return "3"          # Key: 3
  when KEY_FOUR            then return "4"          # Key: 4
  when KEY_FIVE            then return "5"          # Key: 5
  when KEY_SIX             then return "6"          # Key: 6
  when KEY_SEVEN           then return "7"          # Key: 7
  when KEY_EIGHT           then return "8"          # Key: 8
  when KEY_NINE            then return "9"          # Key: 9
  when KEY_SEMICOLON       then return ""           # Key: ;
  when KEY_EQUAL           then return "="          # Key: =
  when KEY_A               then return "A"          # Key: A | a
  when KEY_B               then return "B"          # Key: B | b
  when KEY_C               then return "C"          # Key: C | c
  when KEY_D               then return "D"          # Key: D | d
  when KEY_E               then return "E"          # Key: E | e
  when KEY_F               then return "F"          # Key: F | f
  when KEY_G               then return "G"          # Key: G | g
  when KEY_H               then return "H"          # Key: H | h
  when KEY_I               then return "I"          # Key: I | i
  when KEY_J               then return "J"          # Key: J | j
  when KEY_K               then return "K"          # Key: K | k
  when KEY_L               then return "L"          # Key: L | l
  when KEY_M               then return "M"          # Key: M | m
  when KEY_N               then return "N"          # Key: N | n
  when KEY_O               then return "O"          # Key: O | o
  when KEY_P               then return "P"          # Key: P | p
  when KEY_Q               then return "Q"          # Key: Q | q
  when KEY_R               then return "R"          # Key: R | r
  when KEY_S               then return "S"          # Key: S | s
  when KEY_T               then return "T"          # Key: T | t
  when KEY_U               then return "U"          # Key: U | u
  when KEY_V               then return "V"          # Key: V | v
  when KEY_W               then return "W"          # Key: W | w
  when KEY_X               then return "X"          # Key: X | x
  when KEY_Y               then return "Y"          # Key: Y | y
  when KEY_Z               then return "Z"          # Key: Z | z
  when KEY_LEFT_BRACKET    then return "["          # Key: [
  when KEY_BACKSLASH       then return "\\"         # Key: '\'
  when KEY_RIGHT_BRACKET   then return "]"          # Key: ]
  when KEY_GRAVE           then return "`"          # Key: `
  when KEY_SPACE           then return "SPACE"      # Key: Space
  when KEY_ESCAPE          then return "ESC"        # Key: Esc
  when KEY_ENTER           then return "ENTER"      # Key: Enter
  when KEY_TAB             then return "TAB"        # Key: Tab
  when KEY_BACKSPACE       then return "BACK"       # Key: Backspace
  when KEY_INSERT          then return "INS"        # Key: Ins
  when KEY_DELETE          then return "DEL"        # Key: Del
  when KEY_RIGHT           then return "RIGHT"      # Key: Cursor right
  when KEY_LEFT            then return "LEFT"       # Key: Cursor left
  when KEY_DOWN            then return "DOWN"       # Key: Cursor down
  when KEY_UP              then return "UP"         # Key: Cursor up
  when KEY_PAGE_UP         then return "PGUP"       # Key: Page up
  when KEY_PAGE_DOWN       then return "PGDOWN"     # Key: Page down
  when KEY_HOME            then return "HOME"       # Key: Home
  when KEY_END             then return "END"        # Key: End
  when KEY_CAPS_LOCK       then return "CAPS"       # Key: Caps lock
  when KEY_SCROLL_LOCK     then return "LOCK"       # Key: Scroll down
  when KEY_NUM_LOCK        then return "NUMLOCK"    # Key: Num lock
  when KEY_PRINT_SCREEN    then return "PRINTSCR"   # Key: Print screen
  when KEY_PAUSE           then return "PAUSE"      # Key: Pause
  when KEY_F1              then return "F1"         # Key: F1
  when KEY_F2              then return "F2"         # Key: F2
  when KEY_F3              then return "F3"         # Key: F3
  when KEY_F4              then return "F4"         # Key: F4
  when KEY_F5              then return "F5"         # Key: F5
  when KEY_F6              then return "F6"         # Key: F6
  when KEY_F7              then return "F7"         # Key: F7
  when KEY_F8              then return "F8"         # Key: F8
  when KEY_F9              then return "F9"         # Key: F9
  when KEY_F10             then return "F10"        # Key: F10
  when KEY_F11             then return "F11"        # Key: F11
  when KEY_F12             then return "F12"        # Key: F12
  when KEY_LEFT_SHIFT      then return "LSHIFT"     # Key: Shift left
  when KEY_LEFT_CONTROL    then return "LCTRL"      # Key: Control left
  when KEY_LEFT_ALT        then return "LALT"       # Key: Alt left
  when KEY_LEFT_SUPER      then return "WIN"        # Key: Super left
  when KEY_RIGHT_SHIFT     then return "RSHIFT"     # Key: Shift right
  when KEY_RIGHT_CONTROL   then return "RCTRL"      # Key: Control right
  when KEY_RIGHT_ALT       then return "ALTGR"      # Key: Alt right
  when KEY_RIGHT_SUPER     then return "RSUPER"     # Key: Super right
  when KEY_KB_MENU         then return "KBMENU"     # Key: KB menu
  when KEY_KP_0            then return "KP0"        # Key: Keypad 0
  when KEY_KP_1            then return "KP1"        # Key: Keypad 1
  when KEY_KP_2            then return "KP2"        # Key: Keypad 2
  when KEY_KP_3            then return "KP3"        # Key: Keypad 3
  when KEY_KP_4            then return "KP4"        # Key: Keypad 4
  when KEY_KP_5            then return "KP5"        # Key: Keypad 5
  when KEY_KP_6            then return "KP6"        # Key: Keypad 6
  when KEY_KP_7            then return "KP7"        # Key: Keypad 7
  when KEY_KP_8            then return "KP8"        # Key: Keypad 8
  when KEY_KP_9            then return "KP9"        # Key: Keypad 9
  when KEY_KP_DECIMAL      then return "KPDEC"      # Key: Keypad .
  when KEY_KP_DIVIDE       then return "KPDIV"      # Key: Keypad /
  when KEY_KP_MULTIPLY     then return "KPMUL"      # Key: Keypad *
  when KEY_KP_SUBTRACT     then return "KPSUB"      # Key: Keypad -
  when KEY_KP_ADD          then return "KPADD"      # Key: Keypad +
  when KEY_KP_ENTER        then return "KPENTER"    # Key: Keypad Enter
  when KEY_KP_EQUAL        then return "KPEQU"      # Key: Keypad =
  else return "";
  end
end

# Draw keyboard key
def guiKeyboardKey(bounds, key)
  if key == KEY_NULL
    DrawRectangleLinesEx(bounds, 2.0, LIGHTGRAY)
  else
    if IsKeyDown(key)
      DrawRectangleLinesEx(bounds, 2.0, MAROON)
      DrawText(getKeyText(key), bounds.x + 4, bounds.y + 4, 10, MAROON)
    else
      DrawRectangleLinesEx(bounds, 2.0, DARKGRAY)
      DrawText(getKeyText(key), bounds.x + 4, bounds.y + 4, 10, DARKGRAY)
    end
  end

  if CheckCollisionPointRec(GetMousePosition(), bounds)
    DrawRectangleRec(bounds, Fade(RED, 0.2))
    DrawRectangleLinesEx(bounds, 3.0, RED)
  end
end

until WindowShouldClose()
  key = GetKeyPressed()  # Get pressed keycode
  if key > 0
    TraceLog(LOG_INFO, "KEYBOARD TESTBED: KEY PRESSED:    %d", key)
  end

  ch = GetCharPressed()  # Get pressed char for text input, using OS mapping
  if ch > 0
    TraceLog(LOG_INFO,  "KEYBOARD TESTBED: CHAR PRESSED:   %c (%d)", ch, ch)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("KEYBOARD LAYOUT: ENG-US", 26, 38, 20, LIGHTGRAY)

    # Keyboard line 01 - 15 keys
    # ESC, F1, F2, F3, F4, F5, F6, F7, F8, F9, F10, F11, F12, IMP, CLOSE
    recOffsetX = 0
    line01KeyWidths.each.with_index do |keywidth,i|
      guiKeyboardKey(Rectangle.new( keyboardOffset.x + recOffsetX,
                                    keyboardOffset.y,
                                    keywidth,
                                    30.0 ),
                     line01Keys[i])
      recOffsetX += keywidth + KEY_REC_SPACING
    end

    # Keyboard line 02 - 15 keys
    # `, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, -, =, BACKSPACE, DEL
    recOffsetX = 0
    line02KeyWidths.each.with_index do |keywidth,i|
      guiKeyboardKey(Rectangle.new( keyboardOffset.x + recOffsetX,
                                    keyboardOffset.y + 30 + KEY_REC_SPACING,
                                    keywidth,
                                    38.0 ),
                     line02Keys[i])
      recOffsetX += keywidth + KEY_REC_SPACING
    end

    # Keyboard line 03 - 15 keys
    # TAB, Q, W, E, R, T, Y, U, I, O, P, [, ], \, INS
    recOffsetX = 0
    line03KeyWidths.each.with_index do |keywidth,i|
      guiKeyboardKey(Rectangle.new( keyboardOffset.x + recOffsetX,
                                    keyboardOffset.y + 30 + 38 + (KEY_REC_SPACING * 2),
                                    keywidth,
                                    38.0 ),
                     line03Keys[i])
      recOffsetX += keywidth + KEY_REC_SPACING
    end

    # Keyboard line 04 - 14 keys
    # MAYUS, A, S, D, F, G, H, J, K, L, ;, ', ENTER, REPAG
    recOffsetX = 0
    line04KeyWidths.each.with_index do |keywidth,i|
      guiKeyboardKey(Rectangle.new( keyboardOffset.x + recOffsetX,
                                    keyboardOffset.y + 30 + (38 * 2) + (KEY_REC_SPACING * 3),
                                    keywidth,
                                    38.0 ),
                     line04Keys[i])
      recOffsetX += keywidth + KEY_REC_SPACING
    end

    # Keyboard line 05 - 14 keys
    # LSHIFT, Z, X, C, V, B, N, M, ,, ., /, RSHIFT, UP, AVPAG
    recOffsetX = 0
    line05KeyWidths.each.with_index do |keywidth,i|
      guiKeyboardKey(Rectangle.new( keyboardOffset.x + recOffsetX,
                                    keyboardOffset.y + 30 + (38 * 3) + (KEY_REC_SPACING * 4),
                                    keywidth,
                                    38.0 ),
                     line05Keys[i])
      recOffsetX += keywidth + KEY_REC_SPACING
    end

    # Keyboard line 06 - 11 keys
    # LCTRL, WIN, LALT, SPACE, ALTGR, \, FN, RCTRL, LEFT, DOWN, RIGHT
    recOffsetX = 0
    line06KeyWidths.each.with_index do |keywidth,i|
      guiKeyboardKey(Rectangle.new( keyboardOffset.x + recOffsetX,
                                    keyboardOffset.y + 30 + (38 * 4) + (KEY_REC_SPACING * 5),
                                    keywidth,
                                    38.0 ),
                     line06Keys[i])
      recOffsetX += keywidth + KEY_REC_SPACING
    end
  end
end

CloseWindow()
