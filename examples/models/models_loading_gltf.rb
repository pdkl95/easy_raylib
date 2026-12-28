#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - loading gltf")

camera = Camera3D.new
camera.position   = Vector3.new  6.0, 6.0, 6.0
camera.target     = Vector3.new  0.0, 2.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load model
model = LoadModel(File.join(MODELS_DIR, "gltf/robot.glb"))
position = Vector3.new( 0.0, 0.0, 0.0 )  # Set model world position

# Load model animations
animCount = 0.to_mut
anims = LoadModelAnimations(File.join(MODELS_DIR, "gltf/robot.glb"), animCount)

# Animation playing variables
animIndex = 0         # Current animation playing
animCurrentFrame = 0  # Current animation frame

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Select current animation
  if IsKeyPressed(KEY_RIGHT)
    animIndex = (animIndex + 1) % animCount
  elsif IsKeyPressed(KEY_LEFT)
    animIndex = (animIndex + animCount - 1) % animCount
  end

  # Update model animation
  animCurrentFrame = (animCurrentFrame + 1) % anims[animIndex].keyframeCount
  UpdateModelAnimation(model, anims[animIndex], animCurrentFrame)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(model, position, 1.0, WHITE)

      DrawGrid(10, 1.0)
    end

    DrawText("Current animation: %s" % anims[animIndex].name, 10, 40, 20, MAROON)
    DrawText("Use the LEFT/RIGHT keys to switch animation", 10, 10, 20, GRAY)
  end
end

UnloadModelAnimations(anims, animCount)
UnloadModel(model)

CloseWindow()
