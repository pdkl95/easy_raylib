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

SetConfigFlags(FLAG_MSAA_4X_HINT)      # Enable Multi Sampling Anti Aliasing 4x (if available)

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - model shader")

#/ Define the camera to look into our 3d world
camera = Camera3D.new
camera.position = Vector3.new( 4.0, 4.0, 4.0 )    # Camera position
camera.target = Vector3.new( 0.0, 1.0, -1.0 )     # Camera looking at point
camera.up = Vector3.new( 0.0, 1.0, 0.0 )          # Camera up vector (rotation towards target)
camera.fovy = 45.0                                # Camera field-of-view Y
camera.projection = CAMERA_PERSPECTIVE            # Camera projection type

model = LoadModel(File.join(MODELS_DIR, "watermill.obj"))                  # Load OBJ model
texture = LoadTexture(File.join(MODELS_DIR, "watermill_diffuse.png"))   # Load model texture

# Load shader for model
# NOTE: Defining 0 (NULL) for vertex shader forces usage of internal default vertex shader
shader = LoadShader(0, File.join(SHADER_DIR, "grayscale.fs"))

model.materials[0].shader = shader                # Set shader effect to 3d model
model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture  # Bind texture to model

position = Vector3.new( 0.0, 0.0, 0.0 )    # Set model position

DisableCursor()                    # Limit cursor to relative movement inside the window
SetTargetFPS(60)                   # Set our game to run at 60 frames-per-second

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FREE)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(model, position, 0.2, WHITE)   # Draw 3d model with texture

      DrawGrid(10, 1.0)     # Draw a grid
    end

    DrawText("(c) Watermill 3D model by Alberto Cano", screenWidth - 210, screenHeight - 20, 10, GRAY)

    DrawFPS(10, 10)
  end
end

UnloadShader(shader)
UnloadTexture(texture)
UnloadModel(model)

CloseWindow()
