#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - loading m3d")

camera = Camera3D.new
camera.position   = Vector3.new  1.5, 1.5, 1.5
camera.target     = Vector3.new  0.0, 0.4, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load model
model = LoadModel(File.join(MODELS_DIR, "m3d/cesium_man.m3d"))  # Load the animated model mesh and basic data
position = Vector3.new( 0.0, 0.0, 0.0 ) # Set model position

# Load animation data
animCount = 0.to_mut
anims = LoadModelAnimations(File.join(MODELS_DIR, "m3d/cesium_man.m3d"), animCount)

# Animation playing variables
animIndex = 0            # Current animation playing
animCurrentFrame = 0.0   # Current animation frame (supporting interpolated frames)

SetTargetFPS(60)

# Draw model skeleton
def DrawModelSkeleton(skeleton, pose, scale, color)
  # Loop to (boneCount - 1) because the last one is a special "no bone" bone,
  # needed to workaround buggy models without a -1, a cube is always drawn at the origin
  (skeleton.boneCount - 1).times do |i|
    # Display the frame-pose skeleton
    DrawCube(pose[i].translation, scale*0.05, scale*0.05, scale*0.05, color)

    if skeleton.bones[i].parent >= 0
      DrawLine3D(pose[i].translation, pose[skeleton.bones[i].parent].translation, color)
    end
  end
end


until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Select current animation
  if IsKeyPressed(KEY_RIGHT)
    animIndex = (animIndex + 1) % animCount
  elsif IsKeyPressed(KEY_LEFT)
    animIndex = (animIndex + animCount - 1) % animCount
  end

  # Update model animation
  animCurrentFrame += 1.0
  if animCurrentFrame >= anims[animIndex].keyframeCount
    animCurrentFrame = 0.0
  end
  UpdateModelAnimation(model, anims[animIndex], animCurrentFrame)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      # Draw 3d model with texture
      if !IsKeyDown(KEY_SPACE)
        DrawModel(model, position, 1.0, WHITE)
      else
        # Draw the animated skeleton
        DrawModelSkeleton(model.skeleton, anims[animIndex].keyframePoses[animCurrentFrame], 1.0, RED)
      end

      DrawGrid(10, 1.0)
    end

    DrawText("Current animation: %s" % anims[animIndex].name, 10, 10, 20, LIGHTGRAY)
    DrawText("Press SPACE to draw skeleton", 10, 40, 20, MAROON)
    DrawText("(c) CesiumMan model by KhronosGroup", GetScreenWidth() - 210, GetScreenHeight() - 20, 10, GRAY)
  end
end

CloseWindow()
