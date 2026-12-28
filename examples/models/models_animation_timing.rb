#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - animation timing")

camera = Camera3D.new
camera.position   = Vector3.new  6.0, 6.0, 6.0
camera.target     = Vector3.new  0.0, 2.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load model
model = LoadModel(File.join(MODELS_DIR, "gltf/robot.glb"))
position = Vector3.new( 0.0, 0.0, 0.0 ) # Set model world position

# Load model animations
animCount = 0.to_mut
anims = LoadModelAnimations(File.join(MODELS_DIR, "gltf/robot.glb"), animCount)

# Animation playing variables
animIndex = 10.to_mut        # Current animation playing
animCurrentFrame = 0.0       # Current animation frame (supporting interpolated frames)
animFrameSpeed = 0.5.to_mut  # Animation play speed
animPause = false            # Pause animation

# UI required variables
animNames = anims.map(&:name)
joinedAnimNames = TextJoin(animNames, animCount, ";")

dropdownEditMode = false.to_mut
animFrameProgress = 0.0.to_mut

SetTargetFPS(60)

dropdown_rec = Rectangle.new( 10, 10, 140, 24 )
slider_rec = Rectangle.new( 260, 10, 500, 24 )

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  if IsKeyPressed(KEY_P)
    animPause = !animPause
  end

  if !animPause && (animIndex < animCount)
    # Update model animation
    animCurrentFrame += animFrameSpeed
    if animCurrentFrame >= anims[animIndex].keyframeCount
      animCurrentFrame = 0.0
    end
    #puts "update: animIndex=#{animIndex} animCurrentFrame=#{animCurrentFrame}"
    #p anims[animIndex]
    UpdateModelAnimation(model, anims[animIndex], animCurrentFrame.to_i)
  end

  # NOTE: Animation and playing speed selected through UI

  # Update progressbar value with current frame
  animFrameProgress = animCurrentFrame.to_mut

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(model, position, 1.0, WHITE)

      DrawGrid(10, 1.0)
    end

    # Draw UI, select anim and playing speed
    GuiSetStyle(DROPDOWNBOX, DROPDOWN_ITEMS_SPACING, 1)
    if GuiDropdownBox(dropdown_rec, joinedAnimNames, animIndex, dropdownEditMode.to_bool)
      dropdownEditMode = !dropdownEditMode
    end

    #puts "anim = \"#{animNames[animIndex]}\" (#{animIndex})"

    GuiSlider(slider_rec, "FRAME SPEED: ", "x%.1f" % animFrameSpeed, animFrameSpeed, 0.1, 2.0)

    # Draw playing timeline with keyframes
    GuiLabel(Rectangle.new( 10, GetScreenHeight() - 64.0, GetScreenWidth() - 20.0, 24 ), "CURRENT FRAME: %.2f / %i" % [animFrameProgress, anims[animIndex].keyframeCount])
    GuiProgressBar(Rectangle.new( 10, GetScreenHeight() - 40.0, GetScreenWidth() - 20.0, 24 ), nil, nil, animFrameProgress, 0.0, anims[animIndex].keyframeCount)
    anims[animIndex].keyframeCount.times do |i|
      DrawRectangle(10 + (((GetScreenWidth() - 20).to_f/anims[animIndex].keyframeCount.to_f)*i.to_f).to_i, GetScreenHeight() - 40, 1, 24, BLUE)
    end
  end
end

UnloadModelAnimations(anims, animCount)
UnloadModel(model)

CloseWindow()
