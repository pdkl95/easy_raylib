#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

STR_MAX_SIZE          = 10000
TURTLE_STACK_MAX_SIZE = 50

screenWidth = 800
screenHeight = 450

class TurtleState
  attr_accessor :angle
  def origin
    @origin ||= Vector2.zero
  end

  def copy(other)
    origin.x = other.origin.x
    origin.y = other.origin.y
    self.angle = other.angle
  end
end

class PenroseLSystem
  attr_accessor :steps, :production, :ruleW, :ruleX, :ruleY, :ruleZ, :drawLength, :theta
  def initialize(drawLength)
    @drawLength = drawLength

    @theta = 36.0
    @steps = 0

    @ruleW = "YF++ZF4-XF[-YF4-WF]++"
    @ruleX = "+YF--ZF[3-WF--XF]+"
    @ruleY = "-WF++XF[+++YF++ZF]-"
    @ruleZ = "--YF++++WF[+ZF++++XF]--XF"

    @production = "[X]++[X]++[X]++[X]++[X]"

    #
    # NOTE: change from the original C version!
    #
    # pre-allocate as much as possible to avoid
    # allocating new copies each frame at 60 Hz
    #
    
    @screenCenter = Vector2.new
    @startPosWorld = Vector2.new
    @startPosScreen = Vector2.new
    @endPosScreen = Vector2.new

    @turtle = TurtleState.new

    @turtle_stack = Array.new(TURTLE_STACK_MAX_SIZE) { TurtleState.new }
    @turtle_top = -1

    @draw_color = Fade(BLACK, 0.2)
  end

  def push_turtle
    if @turtle_top < (TURTLE_STACK_MAX_SIZE - 1)
      @turtle_top += 1
      @turtle_stack[@turtle_top].copy(@turtle)
    else
      raise "TURTLE STACK OVERFLOW!"
    end
  end

  def pop_turtle
    if @turtle_top >= 0
      @turtle.copy(@turtle_stack[@turtle_top])
      @turtle_top -= 1
      @turtle
    else
      raise "TURTLE STACK UNDERFLOW!"
    end
  end

  def buildProductionStep
    newProduction = ''

    @production.each_char do |step|
      case step
      when 'W' then newProduction << ruleW
      when 'X' then newProduction << ruleX
      when 'Y' then newProduction << ruleY
      when 'Z' then newProduction << ruleZ
      else
        if step != 'F'
          newProduction << step
        end
      end
    end

    @production = newProduction

    @drawLength *= 0.5
  end

  def drawPenroseLSystem
    @screenCenter.x = GetScreenWidth() / 2.0
    @screenCenter.y = GetScreenHeight() / 2.0

    @turtle.origin.x = 0.0
    @turtle.origin.y = 0.0
    @turtle.angle = -90.0

    repeats = 1

    @steps += 12
    @steps = @production.length if @steps > @production.length

    @production.each_char.with_index do |step,index|
      break if index > @steps
      case step
      when 'F'
        repeats.times do
          @startPosWorld.copy(@turtle.origin)
          radAngle = DEG2RAD * @turtle.angle
          @turtle.origin.x += @drawLength * Math.cos(radAngle)
          @turtle.origin.y += @drawLength * Math.sin(radAngle)
          @startPosScreen.x = @startPosWorld.x + @screenCenter.x
          @startPosScreen.y = @startPosWorld.y + @screenCenter.y
          @endPosScreen.x = @turtle.origin.x + @screenCenter.x
          @endPosScreen.y = @turtle.origin.y + @screenCenter.y

          DrawLineEx(@startPosScreen, @endPosScreen, 2, @draw_color)
        end
        repeats = 1

      when '+'
        repeats.times do
          @turtle.angle += @theta
        end
        repeats = 1

      when '-'
        repeats.times do
          @turtle.angle -= @theta
        end
        repeats = 1

      when '['
        push_turtle()

      when ']'
        pop_turtle()

      when '0'..'9'
        repeats = step.ord - 48
      end
    end

    @turtle_top = -1
  end
end

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - penrose tile")

drawLength = 460.0
minGenerations = 0
maxGenerations = 4
generations = 0

ls = PenroseLSystem.new(drawLength * (generations.to_f / maxGenerations.to_f))
generations.times { ls.buildProductionStep() }

SetTargetFPS(60)

until WindowShouldClose()
  rebuild = false

  if IsKeyPressed(KEY_UP)
    if generations < maxGenerations
      generations += 1
      rebuild = true
    end
  elsif IsKeyPressed(KEY_DOWN)
    if generations > minGenerations
      generations -= 1
      if generations > 0
        rebuild = true
      end
    end    
  end

  if rebuild
    ls = PenroseLSystem.new(drawLength * (generations.to_f / maxGenerations.to_f))
    generations.times { ls.buildProductionStep() }    
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    ls.drawPenroseLSystem() if generations > 0

    DrawText("penrose l-system", 10, 10, 20, DARKGRAY)
    DrawText("press up or down to change generations", 10, 30, 20, DARKGRAY)
    DrawText("generations: %d" % generations, 10, 50, 20, DARKGRAY)
  end
end

CloseWindow()
