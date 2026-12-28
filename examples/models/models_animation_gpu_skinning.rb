#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - animation gpu skinning")

camera = Camera3D.new
camera.position   = Vector3.new  5.0, 5.0, 5.0
camera.target     = Vector3.new  0.0, 1.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load gltf model
model = LoadModel(File.join(MODELS_DIR, "gltf/greenman.glb"))  # Load character model
position = Vector3.new( 0.0, 0.0, 0.0 )  # Set model position

# Load skinning shader
# WARNING: GPU skinning must be enabled in raylib with a compilation flag,
# if not enabled, CPU skinning will be used instead
skinningShader = LoadShader(File.join(SHADER_DIR, "skinning.vs"),
                            File.join(SHADER_DIR, "skinning.fs"))
model.materials[1].shader = skinningShader

# Load gltf model animations
animCount = 0.to_mut
anims = LoadModelAnimations(File.join(MODELS_DIR, "gltf/greenman.glb"), animCount)

# Animation playing variables
animIndex = 0         # Current animation playing
animCurrentFrame = 0  # Current animation frame

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Select current animation
  if IsKeyPressed(KEY_RIGHT)
    animIndex = (animIndex + 1)%animCount
  elsif IsKeyPressed(KEY_LEFT)
    animIndex = (animIndex + animCount - 1)%animCount
  end

  # Update model animation
  animCurrentFrame = (animCurrentFrame + 1)%anims[animIndex].keyframeCount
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

CloseWindow()
