#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

BUFFER_SIZE = 4096
SAMPLE_RATE = 44100

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [audio] example - raw stream")

InitAudioDevice();

SetAudioStreamBufferSizeDefault(BUFFER_SIZE)

buffer = Array.new(BUFFER_SIZE) { 0.0 }

stream = LoadAudioStream(SAMPLE_RATE, 32, 1);
pan = 0.0
SetAudioStreamPan(stream, pan)
PlayAudioStream(stream)

sineFrequency = 440
newSineFrequency = 440
sineIndex = 0
sineStartTime = 0.0

SetTargetFPS(30)

startPos = Vector2.new
endPos   = Vector2.new

while !WindowShouldClose()
  if IsKeyDown(KEY_UP)
    newSineFrequency += 10
    newSineFrequency = 12500 if newSineFrequency > 12500
  end

  if IsKeyDown(KEY_DOWN)
    newSineFrequency -= 10;
    newSineFrequency = 20 if newSineFrequency < 20
  end

  if IsKeyDown(KEY_LEFT)
    pan -= 0.01
    pan = -1.0 if pan < -1.0
    SetAudioStreamPan(stream, pan)
  end

  if IsKeyDown(KEY_RIGHT)
    pan += 0.01
    pan = 1.0 if pan > 1.0
    SetAudioStreamPan(stream, pan)
  end

  if IsAudioStreamProcessed(stream)
    (0...BUFFER_SIZE).each do |i|
      wavelength = SAMPLE_RATE / sineFrequency
      buffer[i] = Math.sin( 2.0 * Math::PI * sineIndex / wavelength )
      sineIndex += 1
                   
      if sineIndex >= wavelength
        sineFrequency = newSineFrequency
        sineIndex = 0
        sineStartTime = GetTime()
      end
    end

    UpdateAudioStream(stream, buffer, BUFFER_SIZE)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("sine frequency: %i" % sineFrequency, screenWidth - 220, 10, 20, RED)
    DrawText("pan: %.2f" % pan, screenWidth - 220, 30, 20, RED)
    DrawText("Up/down to change frequency", 10, 10, 20, DARKGRAY)
    DrawText("Left/right to pan", 10, 30, 20, DARKGRAY)

    windowStart = (GetTime() - sineStartTime) * SAMPLE_RATE
    windowSize = 0.1 * SAMPLE_RATE
    wavelength = SAMPLE_RATE / sineFrequency

    (0..screenWidth).each do |i|
      t0 = windowStart + i * windowSize / screenWidth
      t1 = windowStart + (i + 1) * windowSize / screenWidth
      startPos.set(    i, 250 + 50 * Math.sin(2 * Math::PI * t0 / wavelength) )
      endPos.set(  i + 1, 250 + 50 * Math.sin(2 * Math::PI * t1 / wavelength) )
      DrawLineV(startPos, endPos, RED)
    end
  end
end

UnloadAudioStream(stream)
CloseAudioDevice()
CloseWindow()

