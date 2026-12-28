#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - simple mask")

# Define the camera to look into our 3d world
camera = Camera3D.new
camera.position   = Vector3.new( 0.0, 1.0, 2.0 )    # Camera position
camera.target     = Vector3.new( 0.0, 0.0, 0.0 )    # Camera looking at point
camera.up         = Vector3.new( 0.0, 1.0, 0.0 )    # Camera up vector (rotation towards target)
camera.fovy       = 45.0                            # Camera field-of-view Y
camera.projection = CAMERA_PERSPECTIVE              # Camera projection type

# Define our three models to show the shader on
torus = GenMeshTorus(0.3, 1, 16, 32)
model1 = LoadModelFromMesh(torus)

cube = GenMeshCube(0.8, 0.8, 0.8)
model2 = LoadModelFromMesh(cube)

# Generate model to be shaded just to see the gaps in the other two
sphere = GenMeshSphere(1, 16, 16)
model3 = LoadModelFromMesh(sphere)

# Load the shader
shader = LoadShader(0, File.join(SHADER_DIR, "mask.fs"))

# Load and apply the diffuse texture (colour map)
texDiffuse = LoadTexture(File.join(RESOURCES_DIR, "plasma.png"))
model1.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texDiffuse
model2.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texDiffuse

# Using MATERIAL_MAP_EMISSION as a spare slot to use for 2nd texture
# NOTE: Don't use MATERIAL_MAP_IRRADIANCE, MATERIAL_MAP_PREFILTER or
# MATERIAL_MAP_CUBEMAP as they are bound as cube maps
texMask = LoadTexture(File.join(RESOURCES_DIR, "mask.png"))
model1.materials[0].maps[MATERIAL_MAP_EMISSION].texture = texMask
model2.materials[0].maps[MATERIAL_MAP_EMISSION].texture = texMask
shader.locs[SHADER_LOC_MAP_EMISSION] = GetShaderLocation(shader, "mask")

# Frame is incremented each frame to animate the shader
shaderFrame = GetShaderLocation(shader, "frame")

# Apply the shader to the two models
model1.materials[0].shader = shader
model2.materials[0].shader = shader

framesCounter = 0
rotation = Vector3.zero     # Model rotation angles

DisableCursor();     # Limit cursor to relative movement inside the window
SetTargetFPS(60)

m1pos = Vector3.new( 0.5, 0.0, 0.0 )

m2pos = Vector3.new( -0.5, 0.0, 0.0 )
m2rot = Vector3.new( 1.0, 1.0, 0.0 )
m2scl = Vector3.new( 1.0, 1.0, 1.0 )

m3pos = Vector3.new( 0.0, 0.0, -1.5 )

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FIRST_PERSON)

  framesCounter += 1
  rotation.x += 0.01
  rotation.y += 0.005
  rotation.z -= 0.0025

  # Send frames counter to shader for animation
  SetShaderValue(shader, shaderFrame, framesCounter, SHADER_UNIFORM_INT)

  # Rotate one of the models
  model1.transform = MatrixRotateXYZ(rotation)

  BeginDrawing() do
    ClearBackground(DARKBLUE)

    BeginMode3D(camera) do
      DrawModel(model1, m1pos, 1, WHITE)
      DrawModelEx(model2, m2pos, m2rot, 50, m2scl, WHITE)
      DrawModel(model3, m3pos, 1, WHITE)
      DrawGrid(10, 1.0)
    end

    frametext = "Frame: %i" % framesCounter
    DrawRectangle(16, 698, MeasureText(frametext, 20) + 8, 42, BLUE)
    DrawText(frametext, 20, 700, 20, WHITE)

    DrawFPS(10, 10)
  end
end

UnloadModel(model1)
UnloadModel(model2)
UnloadModel(model3)

UnloadTexture(texDiffuse)
UnloadTexture(texMask)

UnloadShader(shader)

CloseWindow()
