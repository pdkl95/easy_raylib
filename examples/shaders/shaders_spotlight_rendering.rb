#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")


MAX_SPOTS = 3        # NOTE: It must be the same as define in shader
MAX_STARS = 400

class Spot
  attr_reader :index, :position, :speed

  attr_accessor :inner, :radius

  attr_reader :positionLoc, :innerLoc, :radiusLoc

  def initialize(index, shader)
    @index = index
    @position = Vector2.new
    @speed = Vector2.new

    istr = "#{index}"
    posName = "spots[#{istr}].pos"
    innerName = "spots[#{istr}].inner"
    radiusName = "spots[#{istr}].radius"

    @positionLoc = GetShaderLocation(shader, posName)
    @innerLoc = GetShaderLocation(shader, innerName)
    @radiusLoc = GetShaderLocation(shader, radiusName)
  end
end

class Star
  attr_reader :position, :speed

  SIZE  = Vector2.new(2, 2)
  SPEED = Vector2.new(8, 8)

  def initialize
    @position = Vector2.new
    @speed = Vector2.new

    reset!
  end

  def reset!
    @position.set( GetScreenWidth()/2.0, GetScreenHeight()/2.0 )

    @speed.x = GetRandomValue(-1000, 1000).to_f / 100.0
    @speed.y = GetRandomValue(-1000, 1000).to_f / 100.0

    while (@speed.x.abs + @speed.y.abs) < 1
      @speed.x = GetRandomValue(-1000, 1000).to_f / 100.0
      @speed.y = GetRandomValue(-1000, 1000).to_f / 100.0
    end

    @position += @speed * SPEED
  end

  def update
    @position += @speed

    if ((@position.x < 0) || (@position.x > GetScreenWidth()) ||
        (@position.y < 0) || (@position.y > GetScreenHeight()))
      reset!
    end
  end
end

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - spotlight rendering")
HideCursor();

texRay = LoadTexture(File.join(RESOURCES_DIR, "raysan.png"))

stars = Array.new(MAX_STARS) { Star.new }

# Progress all the stars on, so they don't all start in the centre
(screenWidth/2).times do |m|
  stars.each(&:update)
end

frameCounter = 0

# Use default vert shader
shdrSpot = LoadShader(0, File.join(SHADER_DIR, "spotlight.fs"))

# Get the locations of spots in the shader
spots = Array.new(MAX_SPOTS) { |i| Spot.new(i, shdrSpot) }

# Tell the shader how wide the screen is so we can have
# a pitch black half and a dimly lit half
wLoc = GetShaderLocation(shdrSpot, "screenWidth")
sw = GetScreenWidth().to_f
SetShaderValue(shdrSpot, wLoc, sw, SHADER_UNIFORM_FLOAT)

# Randomize the locations and velocities of the spotlights
# and initialize the shader locations
spots.each.with_index do |spot,i|
  spot.position.x = GetRandomValue(64, screenWidth - 64).to_f
  spot.position.y = GetRandomValue(64, screenHeight - 64).to_f
  spot.speed.set( 0, 0 )

  while (spot.speed.x.abs + spot.speed.y.abs) < 2
    spot.speed.x = GetRandomValue(-400, 40) / 25.0
    spot.speed.y = GetRandomValue(-400, 40) / 25.0
  end

  spot.inner  = 28.0 * (i + 1)
  spot.radius = 48.0 * (i + 1)

  SetShaderValue(shdrSpot, spot.positionLoc, spot.position, SHADER_UNIFORM_VEC2)
  SetShaderValue(shdrSpot, spot.innerLoc,    spot.inner,    SHADER_UNIFORM_FLOAT)
  SetShaderValue(shdrSpot, spot.radiusLoc,   spot.radius,   SHADER_UNIFORM_FLOAT)
end

SetTargetFPS(60)

until WindowShouldClose()
  frameCounter += 1

  # Move the stars, resetting them if the go offscreen
  stars.each(&:update)

  # Update the spots, send them to the shader
  spots.each.with_index do |spot, i|
    if i == 0
       mp = GetMousePosition()
       spot.position.x = mp.x
       spot.position.y = screenHeight - mp.y
    else
      spot.position.x += spot.speed.x
      spot.position.y += spot.speed.y

      if spot.position.x < 64
        spot.speed.x = -spot.speed.x
      end
      if spot.position.x > (screenWidth - 64)
        spot.speed.x = -spot.speed.x
      end
      if spot.position.y < 64
        spot.speed.y = -spot.speed.y
      end
      if spot.position.y > (screenHeight - 64)
        spot.speed.y = -spot.speed.y
      end
    end

    SetShaderValue(shdrSpot, spot.positionLoc, spot.position, SHADER_UNIFORM_VEC2)
  end

  BeginDrawing() do
    ClearBackground(DARKBLUE)

    # Draw stars and bobs
    stars.each.with_index do |star,i|
      # Single pixel is just too small these days!
      DrawRectangleV(star.position, Star::SIZE, WHITE)
    end

    16.times do |i|
      DrawTexture(texRay,
                  ((screenWidth /2.0).to_i + Math.cos((frameCounter + i*8)/51.45)*(screenWidth /2.2) - 32),
                  ((screenHeight/2.0).to_i + Math.sin((frameCounter + i*8)/17.87)*(screenHeight/4.2)),
                  WHITE)
    end

    # Draw spot lights
    BeginShaderMode(shdrSpot) do
      # Instead of a blank rectangle you could render here
      # a render texture of the full screen used to do screen
      # scaling (slight adjustment to shader would be required
      # to actually pay attention to the colour!)
      DrawRectangle(0, 0, screenWidth, screenHeight, WHITE)
    end

    DrawFPS(10, 10)

    DrawText("Move the mouse!", 10, 30, 20, GREEN)
    DrawText("Pitch Black", (screenWidth*0.2), screenHeight/2, 20, GREEN)
    DrawText("Dark", (screenWidth*0.66), screenHeight/2, 20, GREEN)
  end
end

UnloadTexture(texRay)
UnloadShader(shdrSpot)

CloseWindow()
