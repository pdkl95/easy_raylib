#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

MAX_CIRCLES = 64

$screenWidth  = 800
$screenHeight = 450

class CircleWave
  attr_reader :position, :color
  attr_accessor :radius, :alpha, :speed

  COLORS = [ ORANGE, RED, GOLD, LIME, BLUE, VIOLET, BROWN, LIGHTGRAY,
             PINK, YELLOW, GREEN, SKYBLUE, PURPLE, BEIGE ]

  def initialize
    @position = Vector2.new
    reset!
  end

  def reset!
    @alpha = 0.0
    @radius = GetRandomValue(10, 40).to_f
    @position.x = GetRandomValue(@radius, $screenWidth - @radius)
    @position.y = GetRandomValue(@radius, $screenHeight - @radius)
    @color = COLORS.sample
    @speed = GetRandomValue(1, 100).to_f / 2000.0 
  end
end


InitWindow($screenWidth, $screenHeight, "raylib [audio] example - module playing")

InitAudioDevice()


# Creates some circles for visual effect
circles = Array.new(MAX_CIRCLES) { CircleWave.new }

music = LoadMusicStream(File.join(RESOURCES_DIR, "mini1111.xm"))
music.looping = false
pitch = 1.0

PlayMusicStream(music)

timePlayed = 0.0
pause = false

SetTargetFPS(60)

until WindowShouldClose()
  UpdateMusicStream(music)  # Update music buffer with new stream data

  # Restart music playing (stop and play)
  if IsKeyPressed(KEY_SPACE)
    StopMusicStream(music)
    PlayMusicStream(music)
    pause = false
  end

  # Pause/Resume music playing
  if IsKeyPressed(KEY_P)
    pause = !pause

    if pause
      PauseMusicStream(music)
    else
      ResumeMusicStream(music)
    end
  end

  if IsKeyDown(KEY_DOWN)
    pitch -= 0.01
  elsif IsKeyDown(KEY_UP)
    pitch += 0.01
  end

  SetMusicPitch(music, pitch)

  # Get timePlayed scaled to bar dimensions
  timePlayed = GetMusicTimePlayed(music) / GetMusicTimeLength(music) * ($screenWidth - 40)

  # Color circles animation
  (MAX_CIRCLES - 1).downto(0) do |i|
    break if pause
    c = circles[i]
    c.alpha += c.speed
    c.radius += c.speed * 10.0

    if c.alpha > 1.0
      c.speed *= -1
    end

    if c.alpha <= 0.0
      c.reset!
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    (MAX_CIRCLES - 1).downto(0) do |i|
      c = circles[i]
      DrawCircleV(c.position, c.radius, Fade(c.color, c.alpha))
    end

    # Draw time bar
    DrawRectangle(20, $screenHeight - 20 - 12, $screenWidth - 40, 12, LIGHTGRAY)
    DrawRectangle(20, $screenHeight - 20 - 12, timePlayed, 12, MAROON)
    DrawRectangleLines(20, $screenHeight - 20 - 12, $screenWidth - 40, 12, GRAY)

    # Draw help instructions
    DrawRectangle(20, 20, 425, 145, WHITE)
    DrawRectangleLines(20, 20, 425, 145, GRAY)
    DrawText("PRESS SPACE TO RESTART MUSIC", 40, 40, 20, BLACK)
    DrawText("PRESS P TO PAUSE/RESUME", 40, 70, 20, BLACK)
    DrawText("PRESS UP/DOWN TO CHANGE SPEED", 40, 100, 20, BLACK)
    DrawText("SPEED: %f" % pitch, 40, 130, 20, MAROON)
  end
end

UnloadMusicStream(music)

CloseAudioDevice()

CloseWindow()
