#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

STORAGE_DATA_FILE = "storage.data"

# NOTE: Storage positions must start with 0, directly related to file memory layout
STORAGE_POSITION_SCORE      = 0
STORAGE_POSITION_HISCORE    = 1

SIZEOF_INT = [1].pack("i").size

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - storage values")

score = 0
hiscore = 0
framesCounter = 0

SetTargetFPS(60)

# Save integer value to storage file (to defined position)
# NOTE: Storage positions is directly related to file memory layout (4 bytes each integer)
def SaveStorageValue(position, value)
  success = false
  fileData = LoadFileData(STORAGE_DATA_FILE, nil);

  dataValues = if fileData != nil
                 fileData.unpack('i*')
               else
                 []
               end

  dataValues[position] = value

  dataValues.map! do |x|
    x.nil? ? 0 : x
  end

  newFileData = dataValues.pack('i*')

  success = SaveFileData(STORAGE_DATA_FILE, newFileData, newFileData.bytesize)

  TraceLog(LOG_INFO, "FILEIO: [%s] Saved storage value: %i", STORAGE_DATA_FILE, value)

  success
end

# Load integer value from storage file (from defined position)
# NOTE: If requested position could not be found, value 0 is returned
def LoadStorageValue(position)
  value = 0
  fileData = LoadFileData(STORAGE_DATA_FILE, nil)

  if fileData != nil
    dataValues = fileData.unpack('i*')
    if dataValues.length < (position + 1)
      TraceLog(LOG_WARNING, "FILEIO: [%s] Failed to find storage position: %i", STORAGE_DATA_FILE, position)
    else
      value = dataValues[position]
    end

    UnloadFileData(fileData)

    TraceLog(LOG_INFO, "FILEIO: [%s] Loaded storage value: %i", STORAGE_DATA_FILE, value)
  end

  value
end

until WindowShouldClose()
  if IsKeyPressed(KEY_R)
    score = GetRandomValue(1000, 2000)
    hiscore = GetRandomValue(2000, 4000)
  end

  if IsKeyPressed(KEY_ENTER)
    SaveStorageValue(STORAGE_POSITION_SCORE, score)
    SaveStorageValue(STORAGE_POSITION_HISCORE, hiscore)
  elsif IsKeyPressed(KEY_SPACE)
    # NOTE: If requested position could not be found, value 0 is returned
    score = LoadStorageValue(STORAGE_POSITION_SCORE)
    hiscore = LoadStorageValue(STORAGE_POSITION_HISCORE)
  end

  framesCounter += 1

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText(TextFormat("SCORE: %i", score), 280, 130, 40, MAROON)
    DrawText("HI-SCORE: %i" % hiscore, 210, 200, 50, BLACK)

    DrawText("frames: %i" % framesCounter, 10, 10, 20, LIME)

    DrawText("Press R to generate random numbers", 220, 40, 20, LIGHTGRAY)
    DrawText("Press ENTER to SAVE values", 250, 310, 20, LIGHTGRAY)
    DrawText("Press SPACE to LOAD values", 252, 350, 20, LIGHTGRAY)
  end
end

CloseWindow()
