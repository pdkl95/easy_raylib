#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

G = 400
PLAYER_JUMP_SPD = 350.0
PLAYER_HOR_SPD  = 200.0

class Player
  attr_reader :position, :reset_position, :rect
  attr_accessor :speed, :canJump

  def initialize
    @position = Vector2.new
    @reset_position = Vector2.new
    @rect = Rectangle.new( 0, 0, 40.0, 40.0 )
  end

  def reset!
    position.copy(reset_position)
  end

  def update(envItems, delta)
    if IsKeyDown(KEY_LEFT)
      self.position.x -= PLAYER_HOR_SPD * delta
    end

    if IsKeyDown(KEY_RIGHT)
      self.position.x += PLAYER_HOR_SPD * delta
    end

    if IsKeyDown(KEY_SPACE) && canJump
        self.speed = -PLAYER_JUMP_SPD
        self.canJump = false
    end

    hitObstacle = false

    envItems.each do |ei|
      if (ei.blocking &&
          ei.rect.x <= position.x &&
          (ei.rect.x + ei.rect.width) >= position.x &&
          ei.rect.y >= position.y &&
          ei.rect.y <= position.y + speed*delta)
        hitObstacle = true
        self.speed = 0.0
        position.y = ei.rect.y
        break
      end
    end

    if !hitObstacle
      position.y += speed * delta
      self.speed += G * delta
      self.canJump = false
    else
      self.canJump = true
    end
  end
end

class EnvItem
  attr_accessor :rect, :blocking, :color

  def initialize(rect_args, init_blocking, init_color)
    @rect = Rectangle.new(rect_args)
    @blocking = init_blocking
    @color    = init_color
  end
end

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 2d camera platformer")

player = Player.new
player.reset_position.set( 400, 280 )
player.speed = 0
player.canJump = false

player.reset!

envItems = [
  [[   0,   0, 1000, 400 ], 0, LIGHTGRAY],
  [[   0, 400, 1000, 200 ], 1, GRAY],
  [[ 300, 200,  400,  10 ], 1, GRAY],
  [[ 250, 300,  100,  10 ], 1, GRAY],
  [[ 650, 300,  100,  10 ], 1, GRAY]
].map { |args| EnvItem.new(*args) }

camera = Camera2D.new
camera.target = player.position
camera.offset = Vector2.new( screenWidth/2.0, screenHeight/2.0 )
camera.rotation = 0.0
camera.zoom = 1.0

def camera.setup_ivars
    # for updateCameraCenterSmoothFollow
    @minSpeed = 30
    @minEffectLength = 10
    @fractionSpeed = 0.8

    # for updateCameraEvenOutOnLanding
    @evenOutSpeed = 700;
    @eveningOut = false
    @evenOutTarget = 0.0

    # for updateCameraPlayerBoundsPush
    @bbox = Vector2.new( 0.2, 0.2 )
    @screen_bbox_min = Vector2.new
    @screen_bbox_max = Vector2.new  
end
camera.setup_ivars

def camera.min(a,b)
  if a < b then a else b end
end

def camera.max(a,b)
  if a > b then a else b end
end

def camera.updateCameraCenter(player, envItems, delta, width, height)
  offset.x =  width/2.0
  offset.y = height/2.0

  target.x = player.position.x
  target.y = player.position.y
end

def camera.updateCameraCenterInsideMap(player, envItems, delta, width, height)
  offset.x = width/2.0
  offset.y = height/2.0

  target.x = player.position.x
  target.y = player.position.y

  minX =  1000
  minY =  1000
  maxX = -1000
  maxY = -1000

  envItems.each do |ei|
    minX = min(ei.rect.x, minX)
    maxX = max(ei.rect.x + ei.rect.width, maxX)
    minY = min(ei.rect.y, minY)
    maxY = max(ei.rect.y + ei.rect.height, maxY)
  end

  max = GetWorldToScreen2D(Vector2.new( maxX, maxY ), self)
  min = GetWorldToScreen2D(Vector2.new( minX, minY ), self)

  if max.x < width
    offset.x = width - (max.x - width.to_f/2)
  end
  if max.y < height
    offset.y = height - (max.y - height.to_f/2)
  end
  if min.x > 0
    offset.x = width.to_f/2 - min.x
  end
  if min.y > 0
    offset.y = height.to_f/2 - min.y
  end
end

def camera.updateCameraCenterSmoothFollow(player, envItems, delta, width, height)
  offset.x = width/2.0
  offset.y = height/2.0

  diff = player.position - target
  length = diff.length

  if length > @minEffectLength
    speed = max(@fractionSpeed * length, @minSpeed)
    self.target += diff.scale(speed * delta / length)
  end
end

def camera.updateCameraEvenOutOnLanding(player, envItems, delta, width, height)
  offset.x = width/2.0
  offset.y = height/2.0

  target.x = player.position.x

  if @eveningOut
    if @evenOutTarget > target.y
      target.y += @evenOutSpeed * delta

      if target.y > @evenOutTarget
        target.y = @evenOutTarget
        @eveningOut = false
      end
    else
      target.y -= @evenOutSpeed * delta

      if target.y < @evenOutTarget
        target.y = @evenOutTarget
        @eveningOut = false
      end
    end
  else
    if player.canJump && (player.speed == 0) && (player.position.y != target.y)
      @eveningOut = true
      @evenOutTarget = player.position.y
    end
  end
end

def camera.updateCameraPlayerBoundsPush(player, envItems, delta, width, height)
  @screen_bbox_min.x = (1 - @bbox.x) * 0.5 * width
  @screen_bbox_min.y = (1 - @bbox.y) * 0.5 * height
  bboxWorldMin = screen_to_world_2d(@screen_bbox_min)

  @screen_bbox_max.x = (1 + @bbox.x) * 0.5 * width
  @screen_bbox_max.y = (1 + @bbox.y) * 0.5 * height
  bboxWorldMax = screen_to_world_2d(@screen_bbox_max)

  self.offset = @screen_bbox_min.dup

  if player.position.x < bboxWorldMin.x
    target.x = player.position.x
  end
  if player.position.y < bboxWorldMin.y
    target.y = player.position.y
  end
  if player.position.x > bboxWorldMax.x
    target.x = bboxWorldMin.x + (player.position.x - bboxWorldMax.x)
  end
  if player.position.y > bboxWorldMax.y
    target.y = bboxWorldMin.y + (player.position.y - bboxWorldMax.y)
  end
end

cameraUpdaters = [
  :updateCameraCenter,
  :updateCameraCenterInsideMap,
  :updateCameraCenterSmoothFollow,
  :updateCameraEvenOutOnLanding,
  :updateCameraPlayerBoundsPush
]

cameraOption = 0
cameraUpdatersLength = cameraUpdaters.length

cameraDescriptions = [
  "Follow player center",
  "Follow player center, but clamp to map edges",
  "Follow player center; smoothed",
  "Follow player center horizontally; update player center vertically after landing",
  "Player push camera on getting too close to screen edge"
]

SetTargetFPS(60)

until WindowShouldClose()
  deltaTime = GetFrameTime()

  player.update envItems, deltaTime

  camera.zoom += GetMouseWheelMove().to_f * 0.05

  if camera.zoom > 3.0
    camera.zoom = 3.0
  elsif camera.zoom < 0.25
    camera.zoom = 0.25
  end

  if IsKeyPressed(KEY_R)
    camera.zoom = 1.0
    player.reset!
  end

  if IsKeyPressed(KEY_C)
    cameraOption = (cameraOption + 1) % cameraUpdatersLength
  end

  camera.send cameraUpdaters[cameraOption], player, envItems, deltaTime, screenWidth, screenHeight

  BeginDrawing() do
    ClearBackground(LIGHTGRAY)

    BeginMode2D(camera) do
      envItems.each do |ei|
        DrawRectangleRec(ei.rect, ei.color)
      end

      player.rect.x = player.position.x - 20
      player.rect.y = player.position.y - 40
      DrawRectangleRec(player.rect, RED)

      DrawCircleV(player.position, 5.0, GOLD)
    end

    DrawText("Controls:", 20, 20, 10, BLACK)
    DrawText("- Right/Left to move", 40, 40, 10, DARKGRAY)
    DrawText("- Space to jump", 40, 60, 10, DARKGRAY)
    DrawText("- Mouse Wheel to Zoom in-out", 40, 80, 10, DARKGRAY)
    DrawText("- R to reset position + zoom", 40, 100, 10, DARKGRAY)
    DrawText("- C to change camera mode", 40, 120, 10, DARKGRAY)
    DrawText("Current camera mode:", 20, 140, 10, BLACK)
    DrawText(cameraDescriptions[cameraOption], 40, 160, 10, DARKGRAY)
  end
end

CloseWindow()
