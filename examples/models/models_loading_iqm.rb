#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - loading igm")

camera = Camera3D.new
camera.position   = Vector3.new  10.0, 10.0, 10.0
camera.target     = Vector3.new  0.0, 4.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

model = LoadModel(File.join(MODELS_DIR, "iqm/guy.iqm"))                # Load the animated model mesh and basic data
texture = LoadTexture(File.join(MODELS_DIR, "iqm/guytex.png"))         # Load model texture and set material
SetMaterialTexture(model.materials[0], MATERIAL_MAP_DIFFUSE, texture)  # Set model material map texture
position = Vector3.new( 0.0, 0.0, 0.0 )  # Set model position

# Load animation data
animCount = 0.to_mut
anims = LoadModelAnimations(File.join(MODELS_DIR, "iqm/guyanim.iqm"), animCount)

# Animation playing variables
animIndex = 0           # Current animation playing
animCurrentFrame = 0.0  # Current animation frame (supporting interpolated frames)

SetTargetFPS(60)

model_rot_axis = Vector3.new( 1.0, 0.0, 0.0 )
model_scale    = Vector3.one

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Play animation when spacebar is held down
  animCurrentFrame += 1.0
  UpdateModelAnimation(model, anims[0], animCurrentFrame)
  if animCurrentFrame >= anims[0].keyframeCount
    animCurrentFrame = 0
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModelEx(model, position, model_rot_axis, -90.0, model_scale, WHITE)

      DrawGrid(10, 1.0)
    end

    DrawText(TextFormat("Current animation: %s", anims[animIndex].name), 10, 10, 20, MAROON)
    DrawText("(c) Guy IQM 3D model by @culacant", screenWidth - 200, screenHeight - 20, 10, GRAY)
  end
end

UnloadTexture(texture)
UnloadModelAnimations(anims, animCount)
UnloadModel(model)

CloseWindow()
