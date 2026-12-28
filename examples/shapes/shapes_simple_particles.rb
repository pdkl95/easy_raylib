#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RAND_MAX = 0x7fffffff

MAX_PARTICLES = 3000
#MAX_PARTICLES = 5

class Particle
  TYPES = [
    :water,
    :smoke,
    :fire
  ]

  RADIUS = {
    water: 5.0,
    smoke: 7.0,
    fire:  10.0
  }

  COLOR = {
    water: BLUE,
    smoke: GRAY,
    fire:  YELLOW
  }

  attr_reader :position, :velocity, :color
  attr_accessor :type, :radius, :lifeTime, :alive

  def initialize
    @type = TYPES.first
    @position = Vector2.new
    @velocity = Vector2.new
    @radius = 1.0
    @color = BLACK.dup
    @lifeTime = 0.0
    @alive = false
  end
end

class ParticleSystemWithEmitter
  attr_reader :head, :tail, :buffer, :position
  attr_accessor :emission_rate, :current_type

  def initialize(screen_width, screen_height)
    @screen_size = Vector2.new(screen_width, screen_height)
    @position = Vector2.new(screen_width/2.0, screen_height/2.0)

    @emission_rate = -1
    @current_type = Particle::TYPES.first

    @head = 0
    @tail = 0

    @buffer = Array.new(MAX_PARTICLES) { Particle.new }
  end

  def current_type_name
    @current_type.upcase
  end

  def use_next_type
    idx = Particle::TYPES.index(@current_type)
    idx += 1
    idx = 0 if idx >= Particle::TYPES.length
    @current_type = Particle::TYPES[idx]
  end

  def use_prev_type
    idx = Particle::TYPES.index(@current_type)
    idx -= 1
    idx = Particle::TYPES.length if idx >= Particle::TYPES.length
    @current_type = Particle::TYPES[idx]
  end

  def emit!
    # check if buffer full
    return if ((@head + 1) % MAX_PARTICLES) == @tail
    # Add new particle to the head position and advance head
    newParticle = @buffer[@head]
    @head = (@head + 1) % MAX_PARTICLES

    # Fill particle properties
    newParticle.position.copy @position
    newParticle.alive = true
    newParticle.lifeTime = 0.0
    newParticle.type = @current_type
    newParticle.radius = Particle::RADIUS[@current_type]
    newParticle.color.copy Particle::COLOR[@current_type]

    speed = rand(10)/5.0
    speed /= 10.0 if @current_type == :fire

    direction = rand(360).to_f
    newParticle.velocity.set(
      speed * Math.cos(direction * DEG2RAD),
      speed * Math.sin(direction * DEG2RAD)
    )
  end

  def update!
    i = @tail
    while i != @head
      p = @buffer[i]

      # Update particle life and positions
      p.lifeTime += 1.0/60.0  # 60 FPS -> 1/60 seconds per frame

      case p.type
      when :water
        p.position.x += p.velocity.x
        p.velocity.y += 0.2   # Gravity
        p.position.y += p.velocity.y

      when :smoke
        p.position.x += p.velocity.x
        p.velocity.y -= 0.05   # Upwards
        p.position.y += p.velocity.y
        p.radius += 0.5        # Increment radius: smoke expands
        p.color.a -= 4         # Decrement alpha: smoke fades

        # If alpha transparent, particle dies
        if p.color.a < 4
          p.alive = false
        end

      when :fire
        # Add a little horizontal oscillation to fire particles
        p.position.x += p.velocity.x + Math.cos(p.lifeTime * 215.0)
        p.velocity.y -= 0.05   # Upwards
        p.position.y += p.velocity.y
        p.radius -= 0.15       # Decrement radius: fire shrinks
        p.color.g -= 3         # Decrement green: fire turns reddish starting from yellow

        # If radius too small, particle dies
        if p.radius <= 0.02
          p.alive = false
        end
      end
      
      center = p.position
      radius = p.radius

      if ((center.x < -radius) || (center.x > (@screen_size.x + radius)) ||
          (center.y < -radius) || (center.y > (@screen_size.y + radius)))
        p.alive = false
      end

      i = (i + 1) % MAX_PARTICLES
    end

    # Update circular buffer: advance tail over dead particles
    while (@tail != @head) && !@buffer[@tail].alive
      @tail = (@tail + 1) % MAX_PARTICLES
    end
  end

  def draw
    i = @tail
    while i != @head
      particle = buffer[i]
      if particle.alive
        DrawCircleV(particle.position,
                    particle.radius,
                    particle.color)
      end
      i = (i + 1) % MAX_PARTICLES
    end
  end
end


screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - simple particles")

emitter = ParticleSystemWithEmitter.new( screenWidth, screenHeight )

SetTargetFPS(60)

until WindowShouldClose()
  # Emit new particles: when emissionRate is 1, emit every frame
  if emitter.emission_rate < 0
    if (rand(RAND_MAX).remainder(-emitter.emission_rate)) == 0
      emitter.emit!
    end

  else
    0.upto(emitter.emission_rate) do |i|
      emitter.emit!
    end
  end

  # Update the parameters of each particle
  emitter.update!

  # Change Particle Emission Rate (UP/DOWN arrows)
  if IsKeyPressed(KEY_UP)
    emitter.emission_rate += 1
  end

  if IsKeyPressed(KEY_DOWN)
    emitter.emission_rate -= 1
  end

  # Change Particle Type (LEFT/RIGHT arrows)
  emitter.use_next_type if IsKeyPressed(KEY_RIGHT)
  emitter.use_prev_type if IsKeyPressed(KEY_LEFT)


  if IsMouseButtonDown(MOUSE_LEFT_BUTTON)
    emitter.position.copy GetMousePosition()
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Call the function with a loop to draw all particles
    emitter.draw

    # Draw UI and Instructions
    DrawRectangle(5, 5, 315, 75, Fade(SKYBLUE, 0.5))
    DrawRectangleLines(5, 5, 315, 75, BLUE)

    DrawText("CONTROLS:", 15, 15, 10, BLACK)
    DrawText("UP/DOWN: Change Particle Emission Rate", 15, 35, 10, BLACK)
    DrawText("LEFT/RIGHT: Change Particle Type (Water, Smoke, Fire)", 15, 55, 10, BLACK)

    if emitter.emission_rate < 0
      DrawText("Particles every %d frames | Type: %s" % [-emitter.emission_rate, emitter.current_type_name], 15, 95, 10, DARKGRAY)
    else
      DrawText("%d Particles per frame | Type: %s" % [emitter.emission_rate + 1, emitter.current_type_name], 15, 95, 10, DARKGRAY)
    end

    DrawFPS(screenWidth - 80, 10)
  end
end

CloseWindow()
