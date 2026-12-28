#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

MAX_SOUNDS = 10

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [audio] example - sound multi")

InitAudioDevice()

soundArray = Array.new(MAX_SOUNDS) { Sound.new }
currentSound = 0

# Load audio file into the first slot as the 'source' sound,
# this sound owns the sample data
soundArray[0] = LoadSound(File.join(RESOURCES_DIR, "sound.wav"))

# Load an alias of the sound into slots 1-9. These do not own the sound data, but can be played
1.upto(MAX_SOUNDS - 1) do |i|
  soundArray[i] = LoadSoundAlias(soundArray[0])
end

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyPressed(KEY_SPACE)
    PlaySound(soundArray[currentSound])    # Play the next open sound slot
    currentSound += 1                      # Increment the sound slot

    # If the sound slot is out of bounds, go back to 0
    currentSound = 0 if currentSound >= MAX_SOUNDS

    # NOTE: Another approach would be to look at the list for the first sound
    # that is not playing and use that slot
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Press SPACE to PLAY a WAV sound!", 200, 180, 20, LIGHTGRAY)
  end
end

1.upto(MAX_SOUNDS - 1) do |i|
  UnloadSoundAlias(soundArray[i])
end

UnloadSound(soundArray[0])  # Unload source sound data

CloseAudioDevice()

CloseWindow()
