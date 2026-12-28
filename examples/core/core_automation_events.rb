#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

GRAVITY = 400
PLAYER_JUMP_SPD = 350.0
PLAYER_HOR_SPD  = 200.0

MAX_ENVIRONMENT_ELEMENTS = 5

class Player
  attr_reader :position
  attr_accessor :speed, :canJump

  def initialize
    @position = Vector2.new 400, 220
    @speed = 0.0
    @canJump = false
  end
end

class EnvElement
  attr_reader :rect, :color
  attr_accessor :blocking

  def initialize(rec_params, blocking, color)
    @rect = Rectangle.new rec_params
    @blocking = blocking
    @color = color.dup
  end
end

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [] example - ")

player = Player.new

# Define environment elements (platforms)
envElements = [
  [[ 0, 0, 1000, 400 ], 0, LIGHTGRAY ],
  [[ 0, 400, 1000, 200 ], 1, GRAY ],
  [[ 300, 200, 400, 10 ], 1, GRAY ],
  [[ 250, 300, 100, 10 ], 1, GRAY ],
  [[ 650, 300, 100, 10 ], 1, GRAY ]
].map do |params|
  EnvElement.new *params
end

# Define camera
camera = Camera2D.new(
  target:   player.position,
  offset:   Vector2.new( screenWidth/2.0, screenHeight/2.0 ),
  rotation: 0.0,
  zoom:     1.0
)

# Automation events
aelist = LoadAutomationEventList(0)  # Initialize list of automation events to record new events
SetAutomationEventList(aelist)
eventRecording = false
eventPlaying = false

frameCounter = 0
playFrameCounter = 0
currentPlayFrame = 0

SetTargetFPS(60)

ev_tri = [
  Vector2.new( 20, 155 + 10 ),
  Vector2.new( 20, 155 + 30 ),
  Vector2.new( 40, 155 + 20 )
]

until WindowShouldClose()
  deltaTime = 0.015  #GetFrameTime()

  # Dropped files logic
  #----------------------------------------------------------------------------------
  if IsFileDropped()
    droppedFiles = LoadDroppedFiles()

    # Supports loading .rgs style files (text or binary) and .png style palette images
    if IsFileExtension(droppedFiles.paths[0], ".txt;.rae")
      UnloadAutomationEventList(aelist)
      aelist = LoadAutomationEventList(droppedFiles.paths[0])

      eventRecording = false

      # Reset scene state to play
      eventPlaying = true
      playFrameCounter = 0
      currentPlayFrame = 0

      player.position.set( 400, 280 )
      player.speed = 0
      player.canJump = false

      camera.target.copy player.position
      camera.offset.set( screenWidth/2.0, screenHeight/2.0 )
      camera.rotation = 0.0
      camera.zoom = 1.0
    end

    UnloadDroppedFiles(droppedFiles)   # Unload filepaths from memory
  end
  #----------------------------------------------------------------------------------

  # Update player
  #----------------------------------------------------------------------------------
  player.position.x -= PLAYER_HOR_SPD*deltaTime if IsKeyDown(KEY_LEFT)
  player.position.x += PLAYER_HOR_SPD*deltaTime if IsKeyDown(KEY_RIGHT)
  if IsKeyDown(KEY_SPACE) && player.canJump
    player.speed = -PLAYER_JUMP_SPD
    player.canJump = false
  end

  hitObstacle = false
  MAX_ENVIRONMENT_ELEMENTS.times do |i|
    element = envElements[i]
    p = player.position
    if (element.blocking &&
        (element.rect.x <= p.x) &&
        ((element.rect.x + element.rect.width) >= p.x) &&
        (element.rect.y >= p.y) &&
        (element.rect.y <= (p.y + player.speed*deltaTime)))
      hitObstacle = true
      player.speed = 0.0
      p.y = element.rect.y
    end
  end

  if !hitObstacle
    player.position.y += player.speed * deltaTime
    player.speed += GRAVITY * deltaTime
    player.canJump = false
  else
    player.canJump = true
  end

  if IsKeyPressed(KEY_R)
    # Reset game state
    player.position.set( 400, 280 )
    player.speed = 0.0
    player.canJump = false

    camera.target.copy player.position
    camera.offset.set( screenWidth/2.0, screenHeight/2.0 )
    camera.rotation = 0.0
    camera.zoom = 1.0
  end
  #----------------------------------------------------------------------------------

  # Events playing
  # NOTE: Logic must be before Camera update because it depends on mouse-wheel value,
  # that can be set by the played event... but some other inputs could be affected
  #----------------------------------------------------------------------------------
  if eventPlaying
    # NOTE: Multiple events could be executed in a single frame
    while playFrameCounter == aelist.events[currentPlayFrame].frame
      PlayAutomationEvent(aelist.events[currentPlayFrame])
      currentPlayFrame += 1

      if currentPlayFrame == aelist.count
        eventPlaying = false
        currentPlayFrame = 0
        playFrameCounter = 0

        TraceLog(LOG_INFO, "FINISH PLAYING!")
        break
      end
    end

    playFrameCounter += 1
  end
  #----------------------------------------------------------------------------------

  # Update camera
  #----------------------------------------------------------------------------------
  camera.target = player.position
  camera.offset.set( screenWidth/2.0, screenHeight/2.0 )
  minX = 1000
  minY = 1000
  maxX = -1000
  maxY = -1000

  # WARNING: On event replay, mouse-wheel internal value is set
  camera.zoom += GetMouseWheelMove().to_f * 0.05
  if camera.zoom > 3.0
    camera.zoom = 3.0
  elsif camera.zoom < 0.25
    camera.zoom = 0.25
  end

  MAX_ENVIRONMENT_ELEMENTS.times do |i|
    element = envElements[i]
    minX = [ element.rect.x, minX ].min
    maxX = [ element.rect.x + element.rect.width, maxX ].max
    minY = [ element.rect.y, minY ].min
    maxY = [ element.rect.y + element.rect.height, maxY ].max
  end

  max = GetWorldToScreen2D(Vector2.new( maxX, maxY ), camera)
  min = GetWorldToScreen2D(Vector2.new( minX, minY ), camera)

  if max.x < screenWidth
    camera.offset.x = screenWidth - (max.x - screenWidth.to_f/2)
  end
  if max.y < screenHeight
    camera.offset.y = screenHeight - (max.y - screenHeight.to_f/2)
  end
  if min.x > 0
    camera.offset.x = screenWidth.to_f/2 - min.x
  end
  if min.y > 0
    camera.offset.y = screenHeight.to_f/2 - min.y
  end
  #----------------------------------------------------------------------------------

  # Events management
  if IsKeyPressed(KEY_S)    # Toggle events recording
    if !eventPlaying
      if eventRecording
        StopAutomationEventRecording()
        eventRecording = false

        ExportAutomationEventList(aelist, "automation.rae")

        TraceLog(LOG_INFO, "RECORDED FRAMES: %i", aelist.count)
      else
        SetAutomationEventBaseFrame(180)
        StartAutomationEventRecording()
        eventRecording = true
      end
    end
  elsif IsKeyPressed(KEY_A)  # Toggle events playing (WARNING: Starts next frame)
    if !eventRecording && (aelist.count > 0)
      # Reset scene state to play
      eventPlaying = true
      playFrameCounter = 0
      currentPlayFrame = 0

      player.position.set( 400, 280 )
      player.speed = 0
      player.canJump = false

      camera.target.copy player.position
      camera.offset.set( screenWidth/2.0, screenHeight/2.0 )
      camera.rotation = 0.0
      camera.zoom = 1.0
    end
  end

  if eventRecording || eventPlaying
    frameCounter += 1
  else
    frameCounter = 0
  end
  #----------------------------------------------------------------------------------

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode2D(camera) do
      # Draw environment elements
      MAX_ENVIRONMENT_ELEMENTS.times do |i|
        DrawRectangleRec(envElements[i].rect, envElements[i].color)
      end

      # Draw player rectangle
      DrawRectangleRec(Rectangle.new( player.position.x - 20, player.position.y - 40, 40, 40 ), RED)
    end

    # Draw game controls
    DrawRectangle(10, 10, 290, 145, Fade(SKYBLUE, 0.5))
    DrawRectangleLines(10, 10, 290, 145, Fade(BLUE, 0.8))

    DrawText("Controls:", 20, 20, 10, BLACK)
    DrawText("- RIGHT | LEFT: Player movement", 30, 40, 10, DARKGRAY)
    DrawText("- SPACE: Player jump", 30, 60, 10, DARKGRAY)
    DrawText("- R: Reset game state", 30, 80, 10, DARKGRAY)

    DrawText("- S: START/STOP RECORDING INPUT EVENTS", 30, 110, 10, BLACK)
    DrawText("- A: REPLAY LAST RECORDED INPUT EVENTS", 30, 130, 10, BLACK)

    # Draw automation events recording indicator
    if eventRecording
      DrawRectangle(10, 160, 290, 30, Fade(RED, 0.3))
      DrawRectangleLines(10, 160, 290, 30, Fade(MAROON, 0.8))
      DrawCircle(30, 175, 10, MAROON)

      if ((frameCounter / 15) % 2) == 1
        DrawText("RECORDING EVENTS... [%i]" % aelist.count, 50, 170, 10, MAROON)
      elsif eventPlaying
        DrawRectangle(10, 160, 290, 30, Fade(LIME, 0.3))
        DrawRectangleLines(10, 160, 290, 30, Fade(DARKGREEN, 0.8))
        DrawTriangle(*ev_tri, DARKGREEN)

        if ((frameCounter / 15) % 2) == 1
          DrawText("PLAYING RECORDED EVENTS... [%i]" % currentPlayFrame, 50, 170, 10, DARKGREEN)
        end
      end
    end
  end
end

CloseWindow()
