#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

# Movement constants
GRAVITY         =  32.0
MAX_SPEED       =  20.0
CROUCH_SPEED    =   5.0
JUMP_FORCE      =  12.0
MAX_ACCEL       = 150.0
# Grounded drag
FRICTION        =  0.86
# Increasing air drag, increases strafing speed
AIR_DRAG        =  0.98
# Responsiveness for turning movement direction to looked direction
CONTROL         = 15.0
CROUCH_HEIGHT   =  0.0
STAND_HEIGHT    =  1.0
BOTTOM_HEIGHT   =  0.5

NORMALIZE_INPUT = false

class Body
  attr_reader :position, :velocity, :dir
  attr_accessor :isGrounded

  def initialize
    @position = Vector3.new
    @velocity = Vector3.new
    @dir      = Vector3.new

    @isGrounded = false

    @input = Vector2.new
    @front = Vector3.new
    @right = Vector3.new
    @desiredDir = Vector3.new
    @hvel = Vector3.new
  end

  def update(rot, side, forward, jumpPressed, crouchHold)   
    @input.set( side.to_f, (-forward).to_f )

    if NORMALIZE_INPUT
      # Slow down diagonal movement
      if (side != 0) && (forward != 0)
        @input = Vector2Normalize(@input)
      end
    end

    delta = GetFrameTime()

    if !isGrounded
      @velocity.y -= GRAVITY * delta
    end

    if @isGrounded && jumpPressed
      @velocity.y = JUMP_FORCE
      @isGrounded = false

      # Sound can be played at this moment
      #SetSoundPitch(fxJump, 1.0 + (GetRandomValue(-100, 100)*0.001))
      #PlaySound(fxJump);
    end

    @front.set( Math.sin( rot), 0.0, Math.cos( rot) )
    @right.set( Math.cos(-rot), 0.0, Math.sin(-rot) )

    @desiredDir.set(
      @input.x * @right.x + @input.y * @front.x,
      0.0,
      @input.x * @right.z + @input.y * @front.z )
    @dir.copy @dir.lerp(@desiredDir, CONTROL * delta)

    decel = @isGrounded ? FRICTION : AIR_DRAG
    @hvel.set(
      @velocity.x * decel,
      0.0,
      @velocity.z * decel )

    hvelLength = @hvel.length  # Magnitude
    if hvelLength < (MAX_SPEED * 0.01)
      @hvel.set( 0.0, 0.0, 0.0 )
    end

    # This is what creates strafing
    speed = @hvel.dot_product(@dir)

    # Whenever the amount of acceleration to add is clamped by the maximum acceleration constant,
    # a Player can make the speed faster by bringing the direction closer to horizontal velocity angle
    # More info here: https://youtu.be/v3zT3Z5apaM?t=165
    maxSpeed = crouchHold ? CROUCH_SPEED : MAX_SPEED
    accel = Clamp(maxSpeed - speed, 0.0, MAX_ACCEL * delta)
    @hvel.x += @dir.x * accel
    @hvel.z += @dir.z * accel

    @velocity.x = @hvel.x
    @velocity.z = @hvel.z
    
    #@position.x += @velocity.x * delta
    #@position.y += @velocity.y * delta
    #@position.z += @velocity.z * delta
    @position += @velocity * delta

    # Fancy collision system against the floor
    if @position.y <= 0.0
      @position.y = 0.0
      @velocity.y = 0.0
      @isGrounded = true
    end
  end
end

$floorExtent = 25
$tileSize = 5.0
$tileColor1 = Color.new( 150, 200, 200, 255 )

$towerSize = Vector3.new( 16.0, 32.0, 16.0 )
$towerColor = Color.new( 150, 200, 200, 255 )
$towerPos = Vector3.new( 16.0, 16.0, 16.0 )

$spherePos = Vector3.new( 300.0, 300.0, 0.0 )
$sphereColor = Color.new( 255, 0, 0, 255 )

$planePos = Vector3.new
$planeSize = Vector2.new

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - 3d camera fps")

$sensitivity = Vector2.new( 0.001, 0.001 )
$player = Body.new
$lookRotation = Vector2.zero
$headTimer = 0
$walkLerp = 0.0
$headLerp = STAND_HEIGHT
$lean = Vector2.zero

$camera = Camera3D.new
$camera.position.set(
  $player.position.x,
  $player.position.y + (BOTTOM_HEIGHT + $headLerp),
  $player.position.z)

$camera.fovy       = 60.0
$camera.projection = CAMERA_PERSPECTIVE

$up = Vector3.new( 0.0, 1.0, 0.0 )
$targetOffset = Vector3.new( 0.0, 0.0, -1.0 )

def updateCameraFPS
  # Left and right
  yaw = $targetOffset.rotate_by_axis_angle($up, $lookRotation.x)

  # Clamp view up
  maxAngleUp = $up.angle(yaw)
  maxAngleUp -= 0.001   # Avoid numerical errors
  if -($lookRotation.y) > maxAngleUp
    $lookRotation.y = -maxAngleUp
  end

  # Clamp view down
  maxAngleDown = $up.negate.angle(yaw)
  maxAngleDown *= -1.0  # Downwards angle is negative
  maxAngleDown += 0.001  # Avoid numerical errors
  if -($lookRotation.y) < maxAngleDown
    $lookRotation.y = -maxAngleDown
  end

  # Up and down
  right = yaw.cross_product($up).normalize

  # Rotate view vector around right axis
  pitchAngle = -$lookRotation.y - $lean.y
  pitchAngle = Clamp(pitchAngle, -Math::PI/2 + 0.0001, Math::PI/2 - 0.0001)  # Clamp angle so it doesn't go past straight up or straight down

  pitch = yaw.rotate_by_axis_angle(right, pitchAngle)

  # Head animation
  # Rotate up direction around forward axis
  headSin = Math.sin($headTimer * Math::PI)
  headCos = Math.cos($headTimer * Math::PI)
  stepRotation = 0.01
  $camera.up.copy $up.rotate_by_axis_angle(pitch, headSin * stepRotation + $lean.x)

  # Camera BOB
  bobSide = 0.1
  bobUp = 0.15
  bobbing = right.scale(headSin * bobSide)
  bobbing.y = (headCos * bobUp).abs

  $camera.position.copy($camera.position + bobbing.scale($walkLerp))
  $camera.target.copy($camera.position + pitch)
end

updateCameraFPS()

DisableCursor()

SetTargetFPS(60)

def drawLevel
  # Floor tiles
  ((-$floorExtent)...$floorExtent).each do |y|
    ((-$floorExtent)...$floorExtent).each do |x|
      if ((y & 1) > 0) && ((x & 1) > 0)
        $planePos.set( x * $tileSize, 0.0, y * $tileSize )
        $planeSize.set( $tileSize, $tileSize )
        DrawPlane($planePos, $planeSize, $tileColor1)
      elsif ((y & 1) < 1) && ((x & 1) < 1)
        $planePos.set( x * $tileSize, 0.0, y * $tileSize )
        $planeSize.set( $tileSize, $tileSize )
        DrawPlane($planePos, $planeSize, LIGHTGRAY)
      end
    end
  end

  $towerPos.set( 16.0, 16.0, 16.0 )
  DrawCubeV($towerPos, $towerSize, $towerColor)
  DrawCubeWiresV($towerPos, $towerSize, DARKBLUE)

  $towerPos.x *= -1
  DrawCubeV($towerPos, $towerSize, $towerColor)
  DrawCubeWiresV($towerPos, $towerSize, DARKBLUE)

  $towerPos.z *= -1
  DrawCubeV($towerPos, $towerSize, $towerColor)
  DrawCubeWiresV($towerPos, $towerSize, DARKBLUE)

  $towerPos.x *= -1
  DrawCubeV($towerPos, $towerSize, $towerColor)
  DrawCubeWiresV($towerPos, $towerSize, DARKBLUE)

  # Red sun
  DrawSphere($spherePos, 100.0, $sphereColor)
end

player_xz = Vector2.new

until WindowShouldClose()
  UpdateCamera($camera, CAMERA_ORBITAL)

  mouseDelta = GetMouseDelta()
  $lookRotation.x -= mouseDelta.x * $sensitivity.x
  $lookRotation.y += mouseDelta.y * $sensitivity.y

  sideway = IsKeyDownInt(KEY_D) - IsKeyDownInt(KEY_A)
  forward = IsKeyDownInt(KEY_W) - IsKeyDownInt(KEY_S)
  crouching = IsKeyDown(KEY_LEFT_CONTROL)
  $player.update($lookRotation.x, sideway, forward, IsKeyPressed(KEY_SPACE), crouching)
  #printf("lookRotation = <%3.2f, %3.2f>\n", $lookRotation.x, $lookRotation.y)
  delta = GetFrameTime()
  $headLerp = Lerp($headLerp, (crouching ? CROUCH_HEIGHT : STAND_HEIGHT), 20.0 * delta)
  $camera.position.set(
    $player.position.x,
    $player.position.y + (BOTTOM_HEIGHT + $headLerp),
    $player.position.z)

  if $player.isGrounded && ((forward != 0) || (sideway != 0))
    $headTimer += delta * 3.0
    $walkLerp    = Lerp($walkLerp,    1.0, 10.0 * delta)
    $camera.fovy = Lerp($camera.fovy, 55.0, 5.0 * delta)
  else
    $walkLerp    = Lerp($walkLerp,    0.0, 10.0 * delta)
    $camera.fovy = Lerp($camera.fovy, 60.0, 5.0 * delta)
  end

  $lean.x = Lerp($lean.x, sideway*0.02,  10.0 * delta)
  $lean.y = Lerp($lean.y, forward*0.015, 10.0 * delta)

  updateCameraFPS()

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D($camera) do
      drawLevel()
    end

    DrawRectangle(5, 5, 330, 75, Fade(SKYBLUE, 0.5))
    DrawRectangleLines(5, 5, 330, 75, BLUE)

    DrawText("Camera controls:", 15, 15, 10, BLACK)
    DrawText("- Move keys: W, A, S, D, Space, Left-Ctrl", 15, 30, 10, BLACK)
    DrawText("- Look around: arrow keys or mouse", 15, 45, 10, BLACK)

    player_xz.set( $player.velocity.x, $player.velocity.z )
    DrawText("- Velocity Len: (%06.3f)" % player_xz.length, 15, 60, 10, BLACK)
  end
end

CloseWindow()
