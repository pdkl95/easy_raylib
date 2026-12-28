#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [audio] example - music stream")

InitAudioDevice()

music = LoadMusicStream(File.join(RESOURCES_DIR, "country.mp3"))

PlayMusicStream(music)

timePlayed = 0.0        # Time played normalized [0.0f..1.0f]
pause = false           # Music playing paused

pan = 0.0               # Default audio pan center [-1.0f..1.0f]
SetMusicPan(music, pan)

volume = 0.8            # Default audio volume [0.0f..1.0f]
SetMusicVolume(music, volume)

SetTargetFPS(60)

until WindowShouldClose()
  UpdateMusicStream(music)   # Update music buffer with new stream data

  # Restart music playing (stop and play)
  if IsKeyPressed(KEY_SPACE)
    StopMusicStream(music)
    PlayMusicStream(music)
  end

  # Pause/Resume music playing
  if IsKeyPressed(KEY_P)
    pause = !pause
  end

  if pause
    PauseMusicStream(music)
  else
    ResumeMusicStream(music)
  end

  # Set audio pan
  if IsKeyDown(KEY_LEFT)
    pan -= 0.05
    pan = -1.0 if pan < -1.0
    SetMusicPan(music, pan)
  elsif IsKeyDown(KEY_RIGHT)
    pan += 0.05
    pan = 1.0 if pan > 1.0
    SetMusicPan(music, pan)
  end

  # Set audio volume
  if IsKeyDown(KEY_DOWN)
    volume -= 0.05
    volume = 0.0 if volume < 0.0
    SetMusicVolume(music, volume)
  elsif IsKeyDown(KEY_UP)
    volume += 0.05
    volume = 1.0 if volume > 1.0
    SetMusicVolume(music, volume)
  end

  # Get normalized time played for current music stream
  timePlayed = GetMusicTimePlayed(music) / GetMusicTimeLength(music)

  if timePlayed > 1.0
    # Make sure time played is no longer than music
    timePlayed = 1.0
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("MUSIC SHOULD BE PLAYING!", 255, 150, 20, LIGHTGRAY)

    DrawText("LEFT-RIGHT for PAN CONTROL", 320, 74, 10, DARKBLUE)
    DrawRectangle(300, 100, 200, 12, LIGHTGRAY)
    DrawRectangleLines(300, 100, 200, 12, GRAY)
    DrawRectangle(300 + (pan + 1.0)/2.0*200 - 5, 92, 10, 28, DARKGRAY)

    DrawRectangle(200, 200, 400, 12, LIGHTGRAY)
    DrawRectangle(200, 200, (timePlayed*400.0), 12, MAROON)
    DrawRectangleLines(200, 200, 400, 12, GRAY)

    DrawText("PRESS SPACE TO RESTART MUSIC", 215, 250, 20, LIGHTGRAY)
    DrawText("PRESS P TO PAUSE/RESUME MUSIC", 208, 280, 20, LIGHTGRAY)

    DrawText("UP-DOWN for VOLUME CONTROL", 320, 334, 10, DARKGREEN)
    DrawRectangle(300, 360, 200, 12, LIGHTGRAY)
    DrawRectangleLines(300, 360, 200, 12, GRAY)
    DrawRectangle(300 + volume*200 - 5, 352, 10, 28, DARKGRAY)
  end
end

UnloadMusicStream(music)

CloseAudioDevice()

CloseWindow()
