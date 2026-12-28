#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_BALLS = 5000

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - ball physics")

class Ball
  attr_accessor :position, :speed, :prevPosition, :radius, :friction, :elasticity, :color, :grabbed

  def initialize
    @position     = Vector2.new
    @speed        = Vector2.new
    ### speed as a vector should be velocity?!
    @prevPosition = Vector2.zero
    @color        = Color.new
    @radius       = 40
    @friction     = 0.99
    @elasticity   = 0.9
    @grabbed      = false
  end
end

first_ball = Ball.new
first_ball.position.x = GetScreenWidth() / 2.0
first_ball.position.y = GetScreenHeight() / 2.0
first_ball.speed.set( 200, 200 )
first_ball.color = BLUE

balls = [ first_ball ]

grabbedBall = nil
pressOffset = Vector2.zero

gravity = 100

windowPosition = GetWindowPosition()

SetTargetFPS(60)

until WindowShouldClose()
  delta = GetFrameTime()
  mousePos = GetMousePosition()

  # Checks if a ball was grabbed
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    balls.reverse_each do |ball|
      pressOffset.x = mousePos.x - ball.position.x
      pressOffset.y = mousePos.y - ball.position.y

      # If the distance between the ball position and the mouse press position
      # is less than or equal to the ball radius, the event occurred inside the ball
      if pressOffset.hypot <= ball.radius
        ball.grabbed = true
        grabbedBall = ball
        break
      end
    end
  end

  # Releases any ball the was grabbed
  if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
    if grabbedBall
      grabbedBall.grabbed = false
      grabbedBall = nil
    end
  end

  # Creates a new ball
  if IsMouseButtonPressed(MOUSE_BUTTON_RIGHT) || (IsKeyDown(KEY_LEFT_CONTROL) && IsMouseButtonDown(MOUSE_BUTTON_RIGHT))
    if balls.length < MAX_BALLS
      b = Ball.new
      b.position.copy mousePos
      b.speed.set(
        GetRandomValue(-300, 300).to_f,
        GetRandomValue(-300, 300).to_f
      )
      b.radius = 20.0 + GetRandomValue(0, 30).to_f
      b.color.set(
        GetRandomValue(0, 255),
        GetRandomValue(0, 255),
        GetRandomValue(0, 255),
        255
      )

      balls << b
    end
  end


  # Get window position change for shaking
  windowPositionDelta = windowPosition - GetWindowPosition()

  if windowPositionDelta.length > 5.0
    balls.each do |ball|
      if !ball.grabbed
        ball.speed = ball.speed + windowPositionDelta.scale(10.0)
      end
    end
  end

  # Shake balls
  if IsMouseButtonPressed(MOUSE_BUTTON_MIDDLE)
    balls.each do |ball|
      unless ball.grabbed
        ball.speed.x = GetRandomValue(-2000, 2000)
        ball.speed.y = GetRandomValue(-2000, 2000)
      end
    end
  end

  # Changes gravity
  gravity += GetMouseWheelMove() * 5

  balls.each do |ball|
    if ball.grabbed
      # Ball repositioning using the mouse position
      ball.position = mousePos - pressOffset

      # While the ball is grabbed, recalculates its velocity
      ball.speed = (ball.position - ball.prevPosition) / delta

      ball.prevPosition = ball.position
      next
    end

    # The ball is not grabbed

    # Ball repositioning using the velocity
    ball.position += ball.speed * delta

    # Does the ball hit the screen right boundary?
    if (ball.position.x + ball.radius) >= screenWidth
      ball.position.x = screenWidth - ball.radius  # Ball repositioning
      ball.speed.x = -ball.speed.x * ball.elasticity  # Elasticity makes the ball lose 10% of its velocity on hit

      # Does the ball hit the screen left boundary?
    elsif (ball.position.x - ball.radius) <= 0
      ball.position.x = ball.radius
      ball.speed.x = -ball.speed.x * ball.elasticity
    end

    # The same for y axis
    if (ball.position.y + ball.radius) >= screenHeight
      ball.position.y = screenHeight - ball.radius
      ball.speed.y = -ball.speed.y*ball.elasticity
    elsif (ball.position.y - ball.radius) <= 0
      ball.position.y = ball.radius
      ball.speed.y = -ball.speed.y * ball.elasticity
    end

    # Friction makes the ball lose 1% of its velocity each frame
    ball.speed.x = ball.speed.x * ball.friction
    # Gravity affects only the y axis
    ball.speed.y = ball.speed.y * ball.friction + gravity
  end

  windowPosition.copy GetWindowPosition()

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    balls.each do |ball|
      DrawCircleV(ball.position, ball.radius, ball.color)
      DrawCircleLinesV(ball.position, ball.radius, BLACK)
    end
 
    DrawText("grab a ball by pressing with the mouse and throw it by releasing", 10, 10, 10, DARKGRAY)
    DrawText("right click to create new balls (keep left control pressed to create a lot)", 10, 30, 10, DARKGRAY)
    DrawText("use mouse wheel to change gravity", 10, 50, 10, DARKGRAY)
    DrawText("middle click to shake", 10, 70, 10, DARKGRAY)
    DrawText("BALL COUNT: %d" % balls.length, 10, GetScreenHeight() - 70, 20, BLACK)
    DrawText("GRAVITY: %.2f" % gravity, 10, GetScreenHeight() - 40, 20, BLACK)
  end
end

CloseWindow()
