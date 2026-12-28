#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

require_relative '../lib/reasings'

FONT_SIZE = 20

D_STEP      =    20.0
D_STEP_FINE =     2.0
D_MIN       =     1.0
D_MAX       = 10000.0

class EasingFunc
  attr_reader :name
  def initialize(name, method)
    @name = name
    @method = method
  end

  def call(*args)
    @method.call(*args)
  end
end

def NoEase(t, b, c, d)
  # Hack to avoid compiler warning (about unused variables)
  #float burn = t + b + c + d;
  #d += burn;

  b
end

easings = [
  { name: "EaseLinearNone",   func: :EaseLinearNone },
  { name: "EaseLinearIn",     func: :EaseLinearIn },
  { name: "EaseLinearOut",    func: :EaseLinearOut },
  { name: "EaseLinearInOut",  func: :EaseLinearInOut },
  { name: "EaseSineIn",       func: :EaseSineIn },
  { name: "EaseSineOut",      func: :EaseSineOut },
  { name: "EaseSineInOut",    func: :EaseSineInOut },
  { name: "EaseCircIn",       func: :EaseCircIn },
  { name: "EaseCircOut",      func: :EaseCircOut },
  { name: "EaseCircInOut",    func: :EaseCircInOut },
  { name: "EaseCubicIn",      func: :EaseCubicIn },
  { name: "EaseCubicOut",     func: :EaseCubicOut },
  { name: "EaseCubicInOut",   func: :EaseCubicInOut },
  { name: "EaseQuadIn",       func: :EaseQuadIn },
  { name: "EaseQuadOut",      func: :EaseQuadOut },
  { name: "EaseQuadInOut",    func: :EaseQuadInOut },
  { name: "EaseExpoIn",       func: :EaseExpoIn },
  { name: "EaseExpoOut",      func: :EaseExpoOut },
  { name: "EaseExpoInOut",    func: :EaseExpoInOut },
  { name: "EaseBackIn",       func: :EaseBackIn },
  { name: "EaseBackOut",      func: :EaseBackOut },
  { name: "EaseBackInOut",    func: :EaseBackInOut },
  { name: "EaseBounceOut",    func: :EaseBounceOut },
  { name: "EaseBounceIn",     func: :EaseBounceIn },
  { name: "EaseBounceInOut",  func: :EaseBounceInOut },
  { name: "EaseElasticIn",    func: :EaseElasticIn },
  { name: "EaseElasticOut",   func: :EaseElasticOut },
  { name: "EaseElasticInOut", func: :EaseElasticInOut },
  { name: "None",             func: :NoEase }
].map do |opt|
  EasingFunc.new( opt[:name], method(opt[:func]) )
end

EASING_NONE = easings.length - 1

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - easings testbed")

ballPosition = Vector2.new( 100.0, 100.0 )

t = 0.0             # Current time (in any unit measure, but same unit as duration)
d = 300.0           # Total time it should take to complete (duration)
paused = true
boundedT = true     # If true, t will stop when d >= td,
                    # otherwise t will keep adding td to its value every loop

easingX = EASING_NONE  # Easing selected for x axis
easingY = EASING_NONE

SetTargetFPS(60)

until WindowShouldClose()
  boundedT = !boundedT if IsKeyPressed(KEY_T)

  # Choose easing for the X axis
  if IsKeyPressed(KEY_RIGHT)
    easingX += 1

    easingX = 0 if easingX > EASING_NONE

  elsif IsKeyPressed(KEY_LEFT)
    if easingX == 0
      easingX = EASING_NONE
    else
      easingX -= 1
    end
  end

  # Choose easing for the Y axis
  if IsKeyPressed(KEY_DOWN)
    easingY += 1
    easingY = 0 if easingY > EASING_NONE
  elsif IsKeyPressed(KEY_UP)
    if easingY == 0
      easingY = EASING_NONE
    else
      easingY -= 1
    end
  end

  # Change d (duration) value
  if IsKeyPressed(KEY_W) && (d < D_MAX - D_STEP)
    d += D_STEP
  elsif IsKeyPressed(KEY_Q) && (d > D_MIN + D_STEP)
    d -= D_STEP
  end

  if IsKeyDown(KEY_S) && (d < D_MAX - D_STEP_FINE)
    d += D_STEP_FINE
  elsif IsKeyDown(KEY_A) && (d > D_MIN + D_STEP_FINE)
    d -= D_STEP_FINE
  end

  # Play, pause and restart controls
  if (IsKeyPressed(KEY_SPACE) || IsKeyPressed(KEY_T) ||
      IsKeyPressed(KEY_RIGHT) || IsKeyPressed(KEY_LEFT) ||
      IsKeyPressed(KEY_DOWN) || IsKeyPressed(KEY_UP) ||
      IsKeyPressed(KEY_W) || IsKeyPressed(KEY_Q) ||
      IsKeyDown(KEY_S)  || IsKeyDown(KEY_A) ||
      (IsKeyPressed(KEY_ENTER) && (boundedT == true) && (t >= d)))
    t = 0.0
    ballPosition.x = 100.0
    ballPosition.y = 100.0
    paused = true
  end

  paused = !paused if IsKeyPressed(KEY_ENTER)

  # Movement computation
  if !paused && ((boundedT && t < d) || !boundedT)
    ballPosition.x = easings[easingX].call(t, 100.0, 700.0 - 170.0, d)
    ballPosition.y = easings[easingY].call(t, 100.0, 400.0 - 170.0, d)
    t += 1.0
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw information text
    DrawText("Easing x: %s" % easings[easingX].name, 20, FONT_SIZE, FONT_SIZE, LIGHTGRAY)
    DrawText("Easing y: %s" % easings[easingY].name, 20, FONT_SIZE*2, FONT_SIZE, LIGHTGRAY)
    DrawText("t (%s) = %.2f d = %.2f" % [ (boundedT == true) ? 'b' : 'u', t, d ], 20, FONT_SIZE*3, FONT_SIZE, LIGHTGRAY)

    # Draw instructions text
    DrawText("Use ENTER to play or pause movement, use SPACE to restart", 20, GetScreenHeight() - FONT_SIZE*2, FONT_SIZE, LIGHTGRAY)
    DrawText("Use Q and W or A and S keys to change duration", 20, GetScreenHeight() - FONT_SIZE*3, FONT_SIZE, LIGHTGRAY)
    DrawText("Use LEFT or RIGHT keys to choose easing for the x axis", 20, GetScreenHeight() - FONT_SIZE*4, FONT_SIZE, LIGHTGRAY)
    DrawText("Use UP or DOWN keys to choose easing for the y axis", 20, GetScreenHeight() - FONT_SIZE*5, FONT_SIZE, LIGHTGRAY)

    # Draw ball
    DrawCircleV(ballPosition, 16.0, MAROON)
  end
end

CloseWindow()
