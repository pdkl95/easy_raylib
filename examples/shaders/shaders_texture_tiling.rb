#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - texture tiling")

shader = LoadShader(0, File.join(SHADER_DIR, ".fs"))

# Define the camera to look into our 3d world
camera = Camera3D.new
camera.position   = Vector3.new( 4.0, 4.0, 4.0 )   # Camera position
camera.target     = Vector3.new( 0.0, 0.5, 0.0 )   # Camera looking at point
camera.up         = Vector3.new( 0.0, 1.0, 0.0 )      # Camera up vector (rotation towards target)
camera.fovy       = 45.0                              # Camera field-of-view Y
camera.projection = CAMERA_PERSPECTIVE                # Camera projection type

# Load a cube model
cube = GenMeshCube(1.0, 1.0, 1.0)
model = LoadModelFromMesh(cube)

# Load a texture and assign to cube model
texture = LoadTexture(File.join(RESOURCES_DIR, "cubicmap_atlas.png"))
model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture

# Set the texture tiling using a shader
tiling = [ 3.0, 3.0 ]
shader = LoadShader(0, File.join(SHADER_DIR, "tiling.fs"))
SetTextureWrap(texture, TEXTURE_WRAP_REPEAT)
SetShaderValue(shader, GetShaderLocation(shader, "tiling"), tiling, SHADER_UNIFORM_VEC2)
model.materials[0].shader = shader

DisableCursor();                    # Limit cursor to relative movement inside the window

SetTargetFPS(60)

model_scale = Vector3.new( 0.0, 0.0, 0.0 )
z_target = Vector3.new( 0.0, 0.5, 0.0 )

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FREE)

  if IsKeyPressed("Z".ord)
    camera.target = z_target
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      BeginShaderMode(shader) do
        DrawModel(model, model_scale, 2.0, WHITE)
      end

      DrawGrid(10, 1.0)
    end

    DrawText("Use mouse to rotate the camera", 10, 10, 20, DARKGRAY)
  end
end

UnloadModel(model)
UnloadShader(shader)
UnloadTexture(texture)

CloseWindow()
