#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

require_relative '../lib/reasings'

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - easings box")

# Box variables to be animated with easings
rec = Rectangle.new( GetScreenWidth()/2.0, -100, 100, 100 )
rotation = 0.0
alpha = 1.0

state = 0
framesCounter = 0

SetTargetFPS(60)

until WindowShouldClose()
  case state
  when 0
    # Move box down to center of screen
    framesCounter += 1

    # NOTE: Remember that 3rd parameter of easing function refers to
    # desired value variation, do not confuse it with expected final value!
    rec.y = EaseElasticOut(framesCounter.to_f, -100, GetScreenHeight()/2.0 + 100, 120)

    if framesCounter >= 120
      framesCounter = 0
      state = 1
    end

  when 1
    # Scale box to an horizontal bar
    framesCounter += 1

    rec.height = EaseBounceOut(framesCounter.to_f, 100, -90, 120)
    rec.width = EaseBounceOut(framesCounter.to_f, 100, GetScreenWidth().to_f, 120)

    if framesCounter >= 120
      framesCounter = 0
      state = 2
    end

  when 2
    # Rotate horizontal bar rectangle
    framesCounter += 1
    rotation = EaseQuadOut(framesCounter.to_f, 0.0, 270.0, 240)

    if framesCounter >= 240
      framesCounter = 0
      state = 3
    end

  when 3
    # Increase bar size to fill all screen
    framesCounter += 1
    rec.height = EaseCircOut(framesCounter.to_f, 10, GetScreenWidth().to_f, 120)

    if framesCounter >= 120
      framesCounter = 0
      state = 4
    end

  when 4
    # Fade out animation
    framesCounter += 1
    alpha = EaseSineOut(framesCounter.to_f, 1.0, -1.0, 160)

    if framesCounter >= 160
      framesCounter = 0
      state = 5
    end
  end

  # Reset animation at any moment
  if IsKeyPressed(KEY_SPACE)
    rec = Rectangle.new( GetScreenWidth()/2.0, -100, 100, 100 )
    rotation = 0.0
    alpha = 1.0
    state = 0
    framesCounter = 0
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawRectanglePro(rec, Vector2.new( rec.width/2, rec.height/2 ), rotation, Fade(BLACK, alpha))

    DrawText("PRESS [SPACE] TO RESET BOX ANIMATION!", 10, GetScreenHeight() - 25, 20, LIGHTGRAY)
  end
end

CloseWindow()
