#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

BUFFER_SIZE =  4096
SAMPLE_RATE = 44100

IDLE    = 0
ATTACK  = 1
DECAY   = 2
SUSTAIN = 3
RELEASE = 4

class Envelope
  attr_accessor :attackTime, :decayTime, :sustainLevel,
                :releaseTime, :currentValue, :state

  def initialize
    @attackTime   = 1.0.to_mut
    @decayTime    = 1.0.to_mut
    @sustainLevel = 0.5.to_mut
    @releaseTime  = 1.0.to_mut
    @currentValue = 0.0
    @state        = IDLE
  end

  def update!
    # Calculate the time delta for ONE sample (1/44100)
    sampleTime = 1.0 / SAMPLE_RATE

    case @state
    when ATTACK
      @currentValue += (1.0 / @attackTime) * sampleTime
      if @currentValue >= 1.0
        @currentValue = 1.0
        @state = DECAY
      end

    when DECAY
      @currentValue -= ((1.0 - @sustainLevel) / @decayTime) * sampleTime
      if @currentValue <= @sustainLevel
        @currentValue = @sustainLevel
        @state = SUSTAIN
      end

    when SUSTAIN
      @currentValue = @sustainLevel

    when RELEASE
      @currentValue -= (@sustainLevel / @releaseTime) * sampleTime
      if @currentValue <= 0.001  # Use a small threshold to avoid infinite tail
        @currentValue = 0.0
        @state = IDLE
      end
    end
  end

  def drawADSRGraph(bounds)
    DrawRectangleRec(bounds, Fade(LIGHTGRAY, 0.3))
    DrawRectangleLinesEx(bounds, 1, GRAY)

    # Fixed visual width for sustain stage since it's an amplitude not a time value
    sustainWidth = 1.0

    # Total time to visualize (sum of A, D, R + a padding for Sustain)
    totalTime = @attackTime + @decayTime + sustainWidth + @releaseTime

    scaleX = bounds.width / totalTime
    scaleY = bounds.height

    start   = Vector2.new( bounds.x,
                           bounds.y + bounds.height )
    peak    = Vector2.new( start.x + (@attackTime * scaleX),
                           bounds.y )
    sustain = Vector2.new( peak.x + (@decayTime * scaleX),
                           bounds.y + (1.0 - @sustainLevel) * scaleY )
    rel     = Vector2.new( sustain.x + (sustainWidth * scaleX),
                           sustain.y )
    vend    = Vector2.new( rel.x + (@releaseTime * scaleX),
                           bounds.y + bounds.height )

    DrawLineV(start,   peak,  SKYBLUE)
    DrawLineV(peak, sustain,     BLUE)
    DrawLineV(sustain,  rel, DARKBLUE)
    DrawLineV(rel,     vend,   ORANGE)

    DrawText("ADSR Visualizer", bounds.x, bounds.y - 20, 10, DARKGRAY)
  end
end

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [audio] example - amp envelope")

InitAudioDevice()

# Set the number of samples the stream will keep in memory at a time to BUFFER_SIZE
SetAudioStreamBufferSizeDefault(BUFFER_SIZE)
buffer = CArray::Float.create(BUFFER_SIZE)

# Init raw audio stream (sample rate: 44100, sample size: 32bit-float, channels: 1-mono)
stream = LoadAudioStream(SAMPLE_RATE, 32, 1)

# Init Phase
audioTime = 0.0

env = Envelope.new

SetTargetFPS(60)

attack_bounds  = Rectangle.new( 100,  60, 400,  30 )
decay_bounds   = Rectangle.new( 100, 100, 400,  30 )
sustain_bounds = Rectangle.new( 100, 140, 400,  30 )
release_bounds = Rectangle.new( 100, 180, 400,  30 )

graph_bounds   = Rectangle.new( 100, 250, 400, 100 )
frequency = 440

until WindowShouldClose()
  env.state = ATTACK if IsKeyPressed(KEY_SPACE)

  env.state = RELEASE if IsKeyReleased(KEY_SPACE) && (env.state != IDLE)

  if IsAudioStreamProcessed(stream)
    if (env.state != IDLE) || (env.currentValue > 0.0)
      BUFFER_SIZE.times do |i|
        env.update!

        buffer[i] = env.currentValue * Math.sin(2.0 * Math::PI * frequency * audioTime)
        audioTime += 1.0 / SAMPLE_RATE
      end
    else
      # Clear buffer if silent to avoid looping noise
      BUFFER_SIZE.times do |i|
        buffer[i] = 0.0
      end
      audioTime = 0.0
    end

    UpdateAudioStream(stream, buffer, BUFFER_SIZE)
  end

  unless IsAudioStreamPlaying(stream)
    PlayAudioStream(stream)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    GuiSliderBar(attack_bounds,  "Attack (s)",  "%2.2fs" % env.attackTime,   env.attackTime,   0.1, 3.0)
    GuiSliderBar(decay_bounds,   "Decay (s)",   "%2.2fs" % env.decayTime,    env.decayTime,    0.1, 3.0)
    GuiSliderBar(sustain_bounds, "Sustain",     "%2.2f"  % env.sustainLevel, env.sustainLevel, 0.0, 1.0)
    GuiSliderBar(release_bounds, "Release (s)", "%2.2fs" % env.releaseTime,  env.releaseTime,  0.1, 3.0)

    env.drawADSRGraph(graph_bounds)

    DrawCircleV(Vector2.new( 520, 350 - (env.currentValue * 100) ), 5, MAROON)
    DrawText("Current Gain: %2.2f" % env.currentValue, 535, 345 - (env.currentValue * 100), 10, MAROON)

    DrawText("Press SPACE to PLAY the sound!", 200, 400, 20, LIGHTGRAY)
  end
end

UnloadAudioStream(stream)
CloseAudioDevice()

CloseWindow()
