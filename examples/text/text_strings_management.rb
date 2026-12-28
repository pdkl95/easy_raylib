#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_TEXT_LENGTH    = 100
MAX_TEXT_PARTICLES = 100
FONT_SIZE          =  30

screenWidth  = 800
screenHeight = 450

class TextParticle
  class << self
    def particleCount
      @particleCount ||= 0
    end

    def particleCount=(value)
      @particleCount = value
    end

    def particles
      @particles ||= Array.new(MAX_TEXT_PARTICLES) { new }
    end

    def find_particle_index(tp)
      particles.each.with_index do |i,index|
        return index if tp == i
      end
      -1
    end

    def create(text, x, y, color)
      tp = particles[particleCount]
      TextParticle.particleCount += 1 if TextParticle.particleCount < MAX_TEXT_PARTICLES

      tp.rect.x = x
      tp.rect.y = y
      tp.vel.set(
        GetRandomValue(-200, 200).to_f,
        GetRandomValue(-200, 200).to_f
      )
      tp.color.copy(color)
      tp.text = text

      tp
    end

    def prepareFirst(text)
      TextParticle.particleCount = 0
      create(text, 
             GetScreenWidth()/2.0,
             GetScreenHeight()/2.0,
             RAYWHITE)
    end

    def realocate(particlePos)
      ((particlePos+1)..(particleCount)).each do |i|
        particles[i-1].copy particles[i]
      end
      TextParticle.particleCount -= 1
    end

    def random_color
      Color.new(
        GetRandomValue(0, 255),
        GetRandomValue(0, 255),
        GetRandomValue(0, 255),
        255)
    end
  end

  attr_reader :text, :rect, :vel, :ppos, :color
  attr_accessor :padding, :borderWidth, :friction, :elasticity, :grabbed

  def initialize
    @rect  = Rectangle.new
    @vel   = Vector2.new
    @ppos  = Vector2.zero
    @color = Color.new

    @padding     = 5.0
    @borderWidth = 5.0
    @friction    = 0.99
    @elasticity  = 0.9
    @grabbed     = false
    @text        = ""
  end

  def copy(other)
    @rect.copy(other.rect)
    @vel.copy(other.vel)
    @ppos.copy(other.ppos)
    @color.copy(other.color)    

    @padding     = other.padding
    @borderWidth = other.borderWidth
    @friction    = other.friction
    @elasticity  = other.elasticity
    @grabbed     = other.grabbed
    @text        = other.text
  end

  def text=(value)
    @text = value
    update_rect_size!
    @text
  end

  def update_rect_size!
    rect.width = MeasureText(text, FONT_SIZE) + (padding * 2)
    rect.height = FONT_SIZE + (padding * 2)
  end

  def slice(particlePos, sliceLength)
    length = TextLength(text)

    if (length > 1) && ((TextParticle.particleCount + length) < MAX_TEXT_PARTICLES)
      i = 0
      while i < length
        newtext = if sliceLength == 1
                      "%c" % text[i]
                    else
                      TextSubtext(text, i, sliceLength)
                    end

        TextParticle.create(
          newtext,
          rect.x + i * rect.width / length,
          rect.y,
          TextParticle.random_color)

        i += sliceLength
      end

      TextParticle.realocate(particlePos)
    end
  end

  def sliceByChar(charToSlice)
    tokenCount = 0.to_mut
    tokens = TextSplit(text, charToSlice, tokenCount)

    if tokenCount > 1
      textLength = TextLength(text)

      textLength.times do |i|
        if text[i].ord == charToSlice
          TextParticle.create(
            "%c" % charToSlice,
            rect.x,
            rect.y,
            TextParticle.random_color)
        end
      end

      tokenCount.times do |i|
        tokenLength = TextLength(tokens[i])
        next if tokenLength < 1
        TextParticle.create(
          "%s" % tokens[i],
          rect.x + i * rect.width / tokenLength,
          rect.y,
          TextParticle.random_color)
      end

      if (tokenCount > 0)
        TextParticle.realocate(0)
      end
    end
  end

  def shatter!(particlePos)
    slice(particlePos, 1)
  end

  def glue(target)
    p1 = TextParticle.find_particle_index(self)
    p2 = TextParticle.find_particle_index(target)

    if (p1 == -1) || (p2 == -1)
      return nil
    end

    tp = TextParticle.create(
      "%s%s" % [text, target.text],
      rect.x,
      rect.y,
      RAYWHITE)
    tp.grabbed = true
    self.grabbed = false

    if p1 < p2
      TextParticle.realocate(p2)
      TextParticle.realocate(p1)
    else
      TextParticle.realocate(p1)
      TextParticle.realocate(p2)
    end

    tp
  end
end

InitWindow(screenWidth, screenHeight, "raylib [text] example - strings management")

grabbedTextParticle = nil
pressOffset = Vector2.zero

TextParticle.prepareFirst("raylib => fun videogames programming!")

SetTargetFPS(60)

draw_tp_rect = Rectangle.new

char_upper_range = (('A'.ord)..('Z'.ord))
char_lower_range = (('a'.ord)..('z'.ord))

until WindowShouldClose()
  delta = GetFrameTime()
  mousePos = GetMousePosition()

  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    TextParticle.particles.each do |tp|
      pressOffset.x = mousePos.x - tp.rect.x
      pressOffset.y = mousePos.y - tp.rect.y
      if CheckCollisionPointRec(mousePos, tp.rect)
        tp.grabbed = true
        grabbedTextParticle = tp
        break
      end
    end
  end

  if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
    if grabbedTextParticle != nil
      grabbedTextParticle.grabbed = false
      grabbedTextParticle = nil
    end
  end

  if IsMouseButtonPressed(MOUSE_BUTTON_RIGHT)
    TextParticle.particles.each.with_index do |tp,i|
      if CheckCollisionPointRec(mousePos, tp.rect)
        if IsKeyDown(KEY_LEFT_SHIFT)
          tp.shatter!(i)
        else
          tp.slice(i, TextLength(tp.text) / 2)
        end

        break
      end
    end
  end

  if IsMouseButtonPressed(MOUSE_BUTTON_MIDDLE)
    TextParticle.particles.each do |tp|
      unless tp.grabbed
        tp.vel.set(
          GetRandomValue(-2000, 2000).to_f,
          GetRandomValue(-2000, 2000).to_f
        )
      end
    end
  end

  if IsKeyPressed(KEY_ONE)
    TextParticle.prepareFirst "raylib => fun videogames programming!"
  end
  if IsKeyPressed(KEY_TWO)
    TextParticle.prepareFirst TextToUpper("raylib => fun videogames programming!")
  end
  if IsKeyPressed(KEY_THREE)
    TextParticle.prepareFirst TextToLower("raylib => fun videogames programming!")
  end
  if IsKeyPressed(KEY_FOUR)
    TextParticle.prepareFirst TextToPascal("raylib_fun_videogames_programming")
  end
  if IsKeyPressed(KEY_FIVE)
    TextParticle.prepareFirst TextToSnake("RaylibFunVideogamesProgramming")
  end
  if IsKeyPressed(KEY_SIX)
    TextParticle.prepareFirst TextToCamel("raylib_fun_videogames_programming")
  end

  charPressed = GetCharPressed()
  if (char_upper_range.include?(charPressed) || char_lower_range.include?(charPressed)) && (TextParticle.particleCount == 1)
    TextParticle.particles.first.sliceByChar(charPressed)
  end


  TextParticle.particles.each do |tp|
    if !tp.grabbed
      tp.rect.x += tp.vel.x * delta
      tp.rect.y += tp.vel.y * delta

      if (tp.rect.x + tp.rect.width) >= screenWidth
        tp.rect.x = screenWidth - tp.rect.width
        tp.vel.x  = -tp.vel.x * tp.elasticity
      elsif tp.rect.x <= 0
        tp.rect.x = 0.0
        tp.vel.x  = -tp.vel.x * tp.elasticity
      end

      if (tp.rect.y + tp.rect.height) >= screenHeight
        tp.rect.y = screenHeight - tp.rect.height
        tp.vel.y  = -tp.vel.y * tp.elasticity
      elsif tp.rect.y <= 0
        tp.rect.y = 0.0
        tp.vel.y  = -tp.vel.y * tp.elasticity
      end

      tp.vel.x = tp.vel.x * tp.friction
      tp.vel.y = tp.vel.y * tp.friction

    else
      tp.rect.x = mousePos.x - pressOffset.x;
      tp.rect.y = mousePos.y - pressOffset.y;

      tp.vel.x = (tp.rect.x - tp.ppos.x) / delta;
      tp.vel.y = (tp.rect.y - tp.ppos.y) / delta;
      tp.ppos.x = tp.rect.x;
      tp.ppos.y = tp.rect.y;

      if IsKeyDown(KEY_LEFT_CONTROL)
        TextParticle.particles.each do |tp|
          if grabbedTextParticle
            if tp != grabbedTextParticle && grabbedTextParticle.grabbed
              if CheckCollisionRecs(grabbedTextParticle.rect, tp.rect)
                grabbedTextParticle.glue(tp)
                grabbedTextParticle = TextParticle.particles[TextParticle.particleCount-1]
              end
            end
          end
        end
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    TextParticle.particles.each.with_index do |tp,i|
      break unless i < TextParticle.particleCount

      draw_tp_rect.set(
        tp.rect.x - tp.borderWidth,
        tp.rect.y - tp.borderWidth,
        tp.rect.width  + tp.borderWidth * 2,
        tp.rect.height + tp.borderWidth * 2
      )
      DrawRectangleRec(draw_tp_rect, BLACK)
      DrawRectangleRec(tp.rect, tp.color)
      DrawText(tp.text, (tp.rect.x + tp.padding).to_i, (tp.rect.y + tp.padding).to_i, FONT_SIZE, BLACK)
    end

    DrawText("grab a text particle by pressing with the mouse and throw it by releasing",
             10, 10, 10, DARKGRAY)
    DrawText("slice a text particle by pressing it with the mouse right button",
             10, 30, 10, DARKGRAY)
    DrawText("shatter a text particle keeping left shift pressed and pressing it with the mouse right button",
             10, 50, 10, DARKGRAY)
    DrawText("glue text particles by grabbing than and keeping left control pressed",
             10, 70, 10, DARKGRAY)
    DrawText("1 to 6 to reset",
             10, 90, 10, DARKGRAY)
    DrawText("when you have only one text particle, you can slice it by pressing a char",
             10, 110, 10, DARKGRAY)
    DrawText("TEXT PARTICLE COUNT: %d" % TextParticle.particleCount,
             10, GetScreenHeight() - 30, 20, BLACK)
  end
end

CloseWindow()
