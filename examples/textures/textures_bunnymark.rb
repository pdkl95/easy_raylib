#!/usr/bin/env ruby

if RubyVM.const_defined?(:YJIT)
  RubyVM::YJIT.enable
  if RubyVM::YJIT.enabled?
    puts "Successfully enabled YJIT"
  else
    puts "WARNING: YJIT is not enabled! This will be slow!"
  end
end

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

MAX_BUNNIES = 80000

# This is the maximum amount of elements (quads) per batch
# NOTE: This value is defined in [rlgl] module and can be changed there
# RUBY NOTE: The constant that defines the real value in rlgl -
#            RL_DEFAULT_BATCH_BUFFER_ELEMENTS - is exposed as
#            a ruby const.
#MAX_BATCH_ELEMENTS = 8192
MAX_BATCH_ELEMENTS = RL_DEFAULT_BATCH_BUFFER_ELEMENTS

screenWidth  = 800
screenHeight = 450

class Bunny
  attr_reader :position, :speed, :color
  def initialize
    @position = Vector2.new
    @speed    = Vector2.new
    @color    = Color.new
  end
end

InitWindow(screenWidth, screenHeight, "raylib [] example - ")

texBunny = LoadTexture(File.join(RESOURCES_DIR, "raybunny.png"))

bunnies = Array.new(MAX_BUNNIES) { Bunny.new }

bunniesCount = 0
paused = false

# NOT setting a fixed framerate
#SetTargetFPS(60)

until WindowShouldClose()
  if IsMouseButtonDown(MOUSE_BUTTON_LEFT)
    # Create more bunnies
    mouse = GetMousePosition()
    100.times do
      if bunniesCount < MAX_BUNNIES
        bunnies[bunniesCount].position.x = mouse.x
        bunnies[bunniesCount].position.y = mouse.y
        bunnies[bunniesCount].speed.x = GetRandomValue(-250, 250)
        bunnies[bunniesCount].speed.y = GetRandomValue(-250, 250)
        bunnies[bunniesCount].color.set(
          GetRandomValue(50, 240),
          GetRandomValue(80, 240),
          GetRandomValue(100, 240),
          255
        )
        bunniesCount += 1
      end
    end
  end

  paused = !paused if IsKeyPressed(KEY_P)

  unless paused
    # Update bunnies
    bunnies.each do |bunny|
      bunny.position.x += bunny.speed.x * GetFrameTime()
      bunny.position.y += bunny.speed.y * GetFrameTime()

      if (((bunny.position.x + texBunny.width.to_f/2) > GetScreenWidth()) ||
          ((bunny.position.x + texBunny.width/2) < 0))
        bunny.speed.x *= -1
      end
      if (((bunny.position.y + texBunny.height.to_f/2) > GetScreenHeight()) ||
          ((bunny.position.y + texBunny.height.to_f/2 - 40) < 0))
        bunny.speed.y *= -1
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    bunnies.each.with_index do |bunny,i|
      break if i >= bunniesCount

      # NOTE: When internal batch buffer limit is reached (MAX_BATCH_ELEMENTS),
      # a draw call is launched and buffer starts being filled again;
      # before issuing a draw call, updated vertex data from internal CPU buffer is send to GPU...
      # Process of sending data is costly and it could happen that GPU data has not been completely
      # processed for drawing while new data is tried to be sent (updating current in-use buffers)
      # it could generates a stall and consequently a frame drop, limiting the number of drawn bunnies
      DrawTexture(texBunny, bunny.position.x, bunny.position.y, bunny.color)
    end

    DrawRectangle(0, 0, screenWidth, 40, BLACK)
    DrawText("bunnies: %i" % bunniesCount, 120, 10, 20, GREEN)
    DrawText("batched draw calls: %i" % (1 + bunniesCount/MAX_BATCH_ELEMENTS), 320, 10, 20, MAROON)

    DrawFPS(10, 10)
  end
end

UnloadTexture(texBunny)
CloseWindow()
