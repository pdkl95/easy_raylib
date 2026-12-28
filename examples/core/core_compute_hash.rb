#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - compute hash")

# UI controls variables
textInput = "The quick brown fox jumps over the lazy dog."
textBoxEditMode = false
btnComputeHashes = false.to_mut

# Data hash values
hashCRC32 = 0
hashMD5 = nil
*hashSHA1 = nil
hashSHA256 = nil

# Base64 encoded data
base64Text = nil
base64TextSize = 0.to_mut

SetTargetFPS(60)

def GetDataAsHexText(data, dataSize)
  if (data != nil) && (dataSize > 0) && (dataSize < ((128/8) - 1))
    case data
    when Integer
      data.to_s(16)
    when String
      data.bytes.map do |byte|
        "%X" % byte
      end.join('')
    end
  else
    "00000000"
  end
end


until WindowShouldClose()
  if btnComputeHashes
    textInputLen = textInput.length

    # Encode data to Base64 string (includes NULL terminator), memory must be MemFree()
    base64Text = EncodeDataBase64(textInput, textInputLen, base64TextSize)

    hashCRC32 = ComputeCRC32(textInput, textInputLen)     # Compute CRC32 hash code (4 bytes)
    hashMD5 = ComputeMD5(textInput, textInputLen)         # Compute MD5 hash code, returns static int[4] (16 bytes)
    hashSHA1 = ComputeSHA1(textInput, textInputLen)       # Compute SHA1 hash code, returns static int[5] (20 bytes)
    hashSHA256 = ComputeSHA256(textInput, textInputLen)   # Compute SHA256 hash code, returns static int[8] (32 bytes)
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    GuiSetStyle(DEFAULT, TEXT_SIZE, 20)
    GuiSetStyle(DEFAULT, TEXT_SPACING, 2)
    GuiLabel(Rectangle.new( 40, 26, 720, 32 ), "INPUT DATA (TEXT):")
    GuiSetStyle(DEFAULT, TEXT_SPACING, 1)
    GuiSetStyle(DEFAULT, TEXT_SIZE, 10)

    if GuiTextBox(Rectangle.new( 40, 64, 720, 32 ), textInput, 95, textBoxEditMode)
      textBoxEditMode = !textBoxEditMode
    end

    btnComputeHashes = GuiButton(Rectangle.new( 40, 64 + 40, 720, 32 ), "COMPUTE INPUT DATA HASHES")

    GuiSetStyle(DEFAULT, TEXT_SIZE, 20)
    GuiSetStyle(DEFAULT, TEXT_SPACING, 2)
    GuiLabel(Rectangle.new( 40, 160, 720, 32 ), "INPUT DATA HASH VALUES:")
    GuiSetStyle(DEFAULT, TEXT_SPACING, 1)
    GuiSetStyle(DEFAULT, TEXT_SIZE, 10)

    GuiSetStyle(TEXTBOX, TEXT_READONLY, 1)
    GuiLabel(Rectangle.new( 40, 200, 120, 32 ), "CRC32 [32 bit]:")
    GuiTextBox(Rectangle.new( 40 + 120, 200, 720 - 120, 32 ), GetDataAsHexText(hashCRC32, 1), 120, false)

    GuiLabel(Rectangle.new( 40, 200 + 36, 120, 32 ), "MD5 [128 bit]:")
    GuiTextBox(Rectangle.new( 40 + 120, 200 + 36, 720 - 120, 32 ), GetDataAsHexText(hashMD5, 4), 120, false)
    GuiLabel(Rectangle.new( 40, 200 + 36*2, 120, 32 ), "SHA1 [160 bit]:")
    GuiTextBox(Rectangle.new( 40 + 120, 200 + 36*2, 720 - 120, 32 ), GetDataAsHexText(hashSHA1, 5), 120, false)
    GuiLabel(Rectangle.new( 40, 200 + 36*3, 120, 32 ), "SHA256 [256 bit]:")
    GuiTextBox(Rectangle.new( 40 + 120, 200 + 36*3, 720 - 120, 32 ), GetDataAsHexText(hashSHA256, 8), 120, false)

    GuiSetState(STATE_FOCUSED)
    GuiLabel(Rectangle.new( 40, 200 + 36*5 - 30, 320, 32 ), "BONUS - BAS64 ENCODED STRING:")
    GuiSetState(STATE_NORMAL)
    GuiLabel(Rectangle.new( 40, 200 + 36*5, 120, 32 ), "BASE64 ENCODING:")
    GuiTextBox(Rectangle.new( 40 + 120, 200 + 36*5, 720 - 120, 32 ), base64Text, 120, false)
    GuiSetStyle(TEXTBOX, TEXT_READONLY, 0)
  end
end

CloseWindow()
