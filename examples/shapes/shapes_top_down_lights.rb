#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

# Custom Blend Modes
RLGL_SRC_ALPHA = 0x0302
RLGL_MIN       = 0x8007
RLGL_MAX       = 0x8008

MAX_BOXES      = 20
MAX_SHADOWS    = MAX_BOXES*3     # MAX_BOXES*3 - Each box can cast up to two shadow volumes for the edges it is away from, and one for the box itself
MAX_LIGHTS     = 16

class ShadowGeometry
  attr_reader :vertices
  def initialize
    @vertices = Array.new(4) { Vector2.zero }
  end
end

class LightInfo
  def self.lights
    @lights ||= Array.new(MAX_LIGHTS) { |i| LightInfo.new(i) }
  end

  attr_accessor :active, :dirty, :valid, :outerRadius, :mask
  attr_reader :lights_index, :position, :bounds, :shadows, :shadowCount

  def initialize(lights_index)
    @lights_index = lights_index
    @active = false
    @dirty = false
    @valid = false
    @outerRadius = 0.0
    @position = Vector2.new
    @mask = nil
    @bounds = Rectangle.new
    @shadows = Array.new(MAX_SHADOWS) { ShadowGeometry.new }
    @shadowCount = 0
  end

  def move(x, y)
    @dirty = true
    @position.set( x, y )
    @bounds.x = x - @outerRadius
    @bounds.y = y - @outerRadius
  end

  # Compute a shadow volume for the edge
  # It takes the edge and projects it back by the light radius and turns it into a quad
  def computeShadowVolumeForEdge(sp, ep)
    return if @shadowCount >= MAX_SHADOWS

    extension = @outerRadius * 2

    spVector = (sp - @position).normalize
    spProjection = sp + Vector2Scale(spVector, extension)

    epVector = (ep - @position).normalize
    epProjection = ep + Vector2Scale(epVector, extension)

    @shadows[@shadowCount].vertices[0].copy sp
    @shadows[@shadowCount].vertices[1].copy ep
    @shadows[@shadowCount].vertices[2].copy epProjection
    @shadows[@shadowCount].vertices[3].copy spProjection

    @shadowCount += 1
  end

  def update(boxes, count)
    return false if !@active || !@dirty

    @dirty = false
    @shadowCount = 0
    @valid = false

    count.times do |i|
      box = boxes[i]

      # Are we in a box? if so we are not valid
      return false if CheckCollisionPointRec(@position, box)

      # If this box is outside our bounds, we can skip it
      next if !CheckCollisionRecs(@bounds, box)

      # Check the edges that are on the same side we are, and cast shadow volumes out from them

      # Top
      sp = Vector2.new( box.x, box.y )
      ep = Vector2.new( box.x + box.width, box.y )

      if @position.y > ep.y
        computeShadowVolumeForEdge(sp, ep)
      end

      # Right
      sp = ep
      ep.y += box.height
      if @position.x < ep.x
        computeShadowVolumeForEdge(sp, ep)
      end

      # Bottom
      sp = ep
      ep.x -= box.width
      if @position.y < ep.y
        computeShadowVolumeForEdge(sp, ep)
      end

      # Left
      sp = ep
      ep.y -= box.height
      if @position.x > ep.x
        computeShadowVolumeForEdge(sp, ep)
      end

      # The box itself
      @shadows[@shadowCount].vertices[0].set( box.x,             box.y )
      @shadows[@shadowCount].vertices[1].set( box.x,             box.y + box.height )
      @shadows[@shadowCount].vertices[2].set( box.x + box.width, box.y + box.height )
      @shadows[@shadowCount].vertices[3].set( box.x + box.width, box.y )

      @shadowCount += 1
    end

    @valid = true

    drawLightMask

    true
  end

  def drawLightMask
    # Use the light mask
    BeginTextureMode(@mask) do
      ClearBackground(WHITE)

      # Force the blend mode to only set the alpha of the destination
      rlSetBlendFactors(RLGL_SRC_ALPHA, RLGL_SRC_ALPHA, RLGL_MIN)
      rlSetBlendMode(BLEND_CUSTOM)

      # If we are valid, then draw the light radius to the alpha mask
      if @valid
        DrawCircleGradient(@position, @outerRadius, ColorAlpha(WHITE, 0), WHITE)
      end

      rlDrawRenderBatchActive()

      # Cut out the shadows from the light radius by forcing the alpha to maximum
      rlSetBlendMode(BLEND_ALPHA)
      rlSetBlendFactors(RLGL_SRC_ALPHA, RLGL_SRC_ALPHA, RLGL_MAX)
      rlSetBlendMode(BLEND_CUSTOM)

      # Draw the shadows to the alpha mask
      shadowCount.times do |i|
        DrawTriangleFan(@shadows[i].vertices, @shadows[i].vertices.length, WHITE)
      end

      rlDrawRenderBatchActive()

      # Go back to normal blend mode
      rlSetBlendMode(BLEND_ALPHA)
    end
  end

  def setup(x, y, radius)
    @active = true
    @valid = false  # The light must prove it is valid
    @mask = LoadRenderTexture(GetScreenWidth(), GetScreenHeight());
    @outerRadius = radius
    @bounds.width = radius * 2
    @bounds.height = radius * 2

    move(x, y)

    # Force the render texture to have something in it
    drawLightMask
  end
end

def setupLight(slot, x, y, radius)
  light = LightInfo.lights[slot]
  light.setup(x, y, radius)
end

def setupBoxes
  boxes = Array.new(MAX_BOXES) { Rectangle.new }

  boxes[0].set(  150,  80, 40, 40 )
  boxes[1].set( 1200, 700, 40, 40 )
  boxes[2].set(  200, 600, 40, 40 )
  boxes[3].set( 1000,  50, 40, 40 )
  boxes[4].set(  500, 350, 40, 40 )

  5.upto(MAX_BOXES - 1) do |i|
    boxes[i].set(
      GetRandomValue(0,GetScreenWidth()).to_f,
      GetRandomValue(0,GetScreenHeight()).to_f,
      GetRandomValue(10,100).to_f,
      GetRandomValue(10,100).to_f
    )
  end

  [boxes, MAX_BOXES]
end

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - top down lights")

# Initialize our 'world' of boxes
boxes, boxCount = setupBoxes

# Create a checkerboard ground texture
img = GenImageChecked(64, 64, 32, 32, DARKBROWN, DARKGRAY)
backgroundTexture = LoadTextureFromImage(img)
UnloadImage(img)

# Create a global light mask to hold all the blended lights
lightMask = LoadRenderTexture(GetScreenWidth(), GetScreenHeight())

# Setup initial light
setupLight(0, 600, 400, 300)
nextLight = 1

showLines = false

SetTargetFPS(60)

vec2zero = Vector2.zero
screen_size_rec = Rectangle.new( 0, 0, GetScreenWidth(), GetScreenHeight() )
screen_size_neg_y_rec = Rectangle.new( 0, 0, GetScreenWidth(), -GetScreenHeight() )

imgseq = 0

until WindowShouldClose()
  # Drag light 0
  if IsMouseButtonDown(MOUSE_BUTTON_LEFT)
    LightInfo.lights[0].move(GetMousePosition().x, GetMousePosition().y)
  end

  # Make a new light
  if IsMouseButtonPressed(MOUSE_BUTTON_RIGHT) && (nextLight < MAX_LIGHTS)
    LightInfo.lights[nextLight].setup(GetMousePosition().x, GetMousePosition().y, 200)
    nextLight += 1
  end

  # Toggle debug info
  if IsKeyPressed(KEY_F1)
    showLines = !showLines
  end

  # Update the lights and keep track if any were dirty so we know if we need to update the master light mask
  dirtyLights = false
  LightInfo.lights.each do |light|
    if light.update(boxes, boxCount)
      dirtyLights = true
    end
  end

  # Update the light mask
  if dirtyLights
    # Build up the light mask
    BeginTextureMode(lightMask) do
      ClearBackground(BLACK)

      # Force the blend mode to only set the alpha of the destination
      rlSetBlendFactors(RLGL_SRC_ALPHA, RLGL_SRC_ALPHA, RLGL_MIN)
      rlSetBlendMode(BLEND_CUSTOM)

      # Merge in all the light masks
      LightInfo.lights.each do |light|
        if light.active
          DrawTextureRec(light.mask.texture,
                         screen_size_neg_y_rec,
                         vec2zero,
                         WHITE)
        end

        rlDrawRenderBatchActive()

      end

      # Go back to normal blend
      rlSetBlendMode(BLEND_ALPHA)
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw the tile background
    DrawTextureRec(backgroundTexture, screen_size_rec, vec2zero, WHITE)

    # Overlay the shadows from all the lights
    DrawTextureRec(lightMask.texture, screen_size_neg_y_rec, vec2zero, ColorAlpha(WHITE, showLines ? 0.75 : 1.0))

    # Draw the lights
    LightInfo.lights.each.with_index do |light,i|
      if light.active
        DrawCircle(light.position.x, light.position.y, 10, (i == 0) ? YELLOW : WHITE)
      end
    end

    if showLines
      LightInfo.lights[0].shadowCount.times do |s|
        DrawTriangleFan(LightInfo.lights[0].shadows[s].vertices, DARKPURPLE)
      end

      boxCount.times do |b|
        if CheckCollisionRecs(boxes[b],LightInfo.lights[0].bounds)
          DrawRectangleRec(boxes[b], PURPLE)

          DrawRectangleLines(boxes[b].x, boxes[b].y, boxes[b].width, boxes[b].height, DARKBLUE)
        end
      end

      DrawText("(F1) Hide Shadow Volumes", 10, 50, 10, GREEN)
    else
      DrawText("(F1) Show Shadow Volumes", 10, 50, 10, GREEN)
    end

    DrawFPS(screenWidth - 80, 10)
    DrawText("Drag to move light #1", 10, 10, 10, DARKGREEN)
    DrawText("Right click to add new light", 10, 30, 10, DARKGREEN)
  end
end

UnloadTexture(backgroundTexture)
UnloadRenderTexture(lightMask)

LightInfo.lights.each do |light|
  if light.active
    UnloadRenderTexture(light.mask) if light.mask
  end
end

CloseWindow()
