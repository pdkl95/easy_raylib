#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

require_relative '../lib/reasings'

RECS_WIDTH          = 50
RECS_HEIGHT         = 50

MAX_RECS_X          = 800/RECS_WIDTH
MAX_RECS_Y          = 450/RECS_HEIGHT
TOTAL_RECS          = MAX_RECS_X*MAX_RECS_Y
PLAY_TIME_IN_FRAMES = 240                 # At 60 fps = 4 seconds

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - easings rectangle")

recs = Array.new(TOTAL_RECS) { Rectangle.new }

MAX_RECS_Y.times do |y|
  MAX_RECS_X.times do |x|
    recs[y*MAX_RECS_X + x].x = RECS_WIDTH/2.0 + RECS_WIDTH*x
    recs[y*MAX_RECS_X + x].y = RECS_HEIGHT/2.0 + RECS_HEIGHT*y
    recs[y*MAX_RECS_X + x].width = RECS_WIDTH
    recs[y*MAX_RECS_X + x].height = RECS_HEIGHT
  end
end

rotation = 0.0
framesCounter = 0
state = 0              # Rectangles animation state: 0-Playing, 1-Finished

SetTargetFPS(60)

until WindowShouldClose()
  case state
  when 0
    framesCounter += 1

    recs.each do |rec|
      rec.height = EaseCircOut(framesCounter.to_f, RECS_HEIGHT, -RECS_HEIGHT, PLAY_TIME_IN_FRAMES)
      rec.width  = EaseCircOut(framesCounter.to_f, RECS_WIDTH,  -RECS_WIDTH,  PLAY_TIME_IN_FRAMES)

      rec.height = 0 if rec.height < 0
      rec.width  = 0 if rec.width  < 0

      # Finish playing
      state = 1 if (rec.height == 0) && (rec.width == 0)

      rotation = EaseLinearIn(framesCounter.to_f, 0.0, 360.0, PLAY_TIME_IN_FRAMES)
    end

  when 1
    if IsKeyPressed(KEY_SPACE)
      # When animation has finished, press space to restart
      framesCounter = 0

      recs.each do |rec|
        rec.height = RECS_HEIGHT
        rec.width  = RECS_WIDTH
      end

      state = 0
    end
  end

  framesCounter = 0 if IsKeyPressed(KEY_R)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if state == 0
      recs.each do |rec|
        DrawRectanglePro(rec, Vector2.new( rec.width/2, rec.height/2 ), rotation, RED)
      end
    elsif state == 1
      DrawText("PRESS [SPACE] TO PLAY AGAIN!", 240, 200, 20, GRAY)
    end
  end
end

CloseWindow()
