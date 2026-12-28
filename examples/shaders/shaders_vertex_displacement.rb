#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

require_relative '../lib/rlights'

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - vertex displacement")

# set up camera
camera = Camera3D.new
camera.position = Vector3.new(20.0, 5.0, -20.0)
camera.target = Vector3.new(0.0, 0.0, 0.0)
camera.up = Vector3.new(0.0, 1.0, 0.0)
camera.fovy = 60.0
camera.projection = CAMERA_PERSPECTIVE

shader = LoadShader(File.join(SHADER_DIR, "vertex_displacement.vs"),
                    File.join(SHADER_DIR, "vertex_displacement.fs"));

# Load perlin noise texture
perlinNoiseImage = GenImagePerlinNoise(512, 512, 0, 0, 1.0)
perlinNoiseMap = LoadTextureFromImage(perlinNoiseImage)
UnloadImage(perlinNoiseImage)

# Set shader uniform location
perlinNoiseMapLoc = GetShaderLocation(shader, "perlinNoiseMap")
rlEnableShader(shader.id)
rlActiveTextureSlot(1)
rlEnableTexture(perlinNoiseMap.id)
rlSetUniformSampler(perlinNoiseMapLoc, 1)

# Create a plane mesh and model
planeMesh = GenMeshPlane(50, 50, 50, 50)
planeModel = LoadModelFromMesh(planeMesh)
# Set plane model material
planeModel.materials[0].shader = shader

time = 0.0

SetTargetFPS(60)

vec3zero = Vector3.zero

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FREE)  # Update camera

  time += GetFrameTime()  # Update time variable
  SetShaderValue(shader, GetShaderLocation(shader, "time"), time, SHADER_UNIFORM_FLOAT)  # Send time value to shader

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      BeginShaderMode(shader) do
        # Draw plane model
        DrawModel(planeModel, vec3zero, 1.0, WHITE)
      end
    end

    DrawText("Vertex displacement", 10, 10, 20, DARKGRAY)
    DrawFPS(10, 40)
  end
end

UnloadShader(shader)
UnloadModel(planeModel);

CloseWindow()
