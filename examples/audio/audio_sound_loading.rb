#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [audio] example - sound loading")

InitAudioDevice()

fxWav = LoadSound(File.join(RESOURCES_DIR, "sound.wav"))
fxOgg = LoadSound(File.join(RESOURCES_DIR, "target.ogg"))

SetTargetFPS(60)

until WindowShouldClose()
  PlaySound(fxWav) if IsKeyPressed(KEY_SPACE)
  PlaySound(fxOgg) if IsKeyPressed(KEY_ENTER)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Press SPACE to PLAY the WAV sound!", 200, 180, 20, LIGHTGRAY)
    DrawText("Press ENTER to PLAY the OGG sound!", 200, 220, 20, LIGHTGRAY)
  end
end

UnloadSound(fxWav)
UnloadSound(fxOgg)

CloseAudioDevice()

CloseWindow()
