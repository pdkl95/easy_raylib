#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

MAX_PARTICLES = 200

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - particles blending")

class Particle
  attr_accessor :position, :color, :alpha, :size, :rotation, :active

  def initialize
    @position = Vector2.zero
    @color = Color.new(
      GetRandomValue(0, 255),
      GetRandomValue(0, 255),
      GetRandomValue(0, 255),
      255 
    )
    @alpha = 1.0
    @size = GetRandomValue(1, 30).to_f / 20.0
    @rotation = GetRandomValue(0, 360).to_f
    @active = false
  end
end

mouseTail = Array.new(MAX_PARTICLES) { Particle.new }

gravity = 3.0

smoke = LoadTexture(File.join(RESOURCES_DIR, "spark_flame.png"))

blending = BLEND_ALPHA

SetTargetFPS(60)

until WindowShouldClose()
  # Activate one particle every frame and Update active particles
  # NOTE: Particles initial position should be mouse position when activated
  # NOTE: Particles fall down with gravity and rotation... and disappear after 2 seconds (alpha = 0)
  # NOTE: When a particle disappears, active = false and it can be reused
  mouseTail.each do |particle|
    unless particle.active
      particle.active = true
      particle.alpha = 1.0
      particle.position = GetMousePosition()
      break
    end
  end

  mouseTail.each do |particle|
    if particle.active
      particle.position.y += gravity / 2
      particle.alpha -= 0.005

      if particle.alpha <= 0.0
        particle.active = false
      end
      particle.rotation += 2.0
    end
  end

  if IsKeyPressed(KEY_SPACE)
    if (blending == BLEND_ALPHA)
      blending = BLEND_ADDITIVE;
    else
      blending = BLEND_ALPHA
    end
  end


  BeginDrawing() do
    ClearBackground(DARKGRAY)

    BeginBlendMode(blending) do
      # Draw active particles
      mouseTail.each do |particle|
        if particle.active
          DrawTexturePro(smoke,
                         Rectangle.new(0.0, 0.0, smoke.width, smoke.height),
                         Rectangle.new(particle.position.x,
                                       particle.position.y,
                                       smoke.width * particle.size,
                                       smoke.height * particle.size),
                         Vector2.new((smoke.width * particle.size / 2.0),
                                     (smoke.height * particle.size / 2.0) ),
                         particle.rotation,
                         Fade(particle.color, particle.alpha))
        end
      end
    end

    DrawText("PRESS SPACE to CHANGE BLENDING MODE", 180, 20, 20, BLACK)

    if blending == BLEND_ALPHA
      DrawText("ALPHA BLENDING", 290, screenHeight - 40, 20, BLACK)
    else
      DrawText("ADDITIVE BLENDING", 280, screenHeight - 40, 20, RAYWHITE)
    end
  end
end

CloseWindow()
