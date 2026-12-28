#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

require_relative '../lib/rlights'

MAX_VOX_FILES = 4

screenWidth  = 800
screenHeight = 450

voxFileNames = [
  "vox/chr_knight.vox",
  "vox/chr_sword.vox",
  "vox/monu9.vox",
  "vox/fez.vox"
]

InitWindow(screenWidth, screenHeight, "raylib [models] example - loading vox")

camera = Camera3D.new
camera.position   = Vector3.new  10.0, 10.0, 10.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

models = []

voxFileNames.each do |filename|
  # Load VOX file and measure time
  t0 = GetTime() * 1000.0
  model = LoadModel(File.join(MODELS_DIR, filename))
  t1 = GetTime() * 1000.0

  TraceLog(LOG_INFO, TextFormat("[%s] Model file loaded in %.3f ms", filename, t1 - t0))

  # Compute model translation matrix to center model on draw position (0, 0 , 0)
  bb = GetModelBoundingBox(model)
  center = Vector3.zero
  center.x = bb.min.x + (((bb.max.x - bb.min.x)/2))
  center.z = bb.min.z + (((bb.max.z - bb.min.z)/2))

  matTranslate = MatrixTranslate(-center.x, 0, -center.z)
  model.transform = matTranslate

  models << model
end

currentModel = 0
modelpos = Vector3.zero
camerarot = Vector3.zero

# Load voxel shader
shader = LoadShader(File.join(SHADER_DIR, "voxel_lighting.vs"),
                    File.join(SHADER_DIR, "voxel_lighting.fs"))

# Get some required shader locations
shader.locs[SHADER_LOC_VECTOR_VIEW] = GetShaderLocation(shader, "viewPos")
# NOTE: "matModel" location name is automatically assigned on shader loading,
# no need to get the location again if using that uniform name
#shader.locs[SHADER_LOC_MATRIX_MODEL] = GetShaderLocation(shader, "matModel")

# Ambient light level (some basic lighting)
ambientLoc = GetShaderLocation(shader, "ambient")
SetShaderValue(shader, ambientLoc, [ 0.1, 0.1, 0.1, 1.0 ], SHADER_UNIFORM_VEC4)

# Assign out lighting shader to model
MAX_VOX_FILES.times do |i|
  models[i].materialCount.times do |j|
    models[i].materials[j].shader = shader
  end
end

# Create lights
lights = [
  Light.new(Light::POINT, Vector3.new( -20, 20, -20 ), Vector3.zero, GRAY, shader),
  Light.new(Light::POINT, Vector3.new( 20, -20,  20 ), Vector3.zero, GRAY, shader),
  Light.new(Light::POINT, Vector3.new(-20,  20,  20 ), Vector3.zero, GRAY, shader),
  Light.new(Light::POINT, Vector3.new( 20, -20, -20 ), Vector3.zero, GRAY, shader)
]

SetTargetFPS(60)

until WindowShouldClose()
  if IsMouseButtonDown(MOUSE_BUTTON_MIDDLE)
    mouseDelta = GetMouseDelta();
    camerarot.x = mouseDelta.x * 0.05
    camerarot.y = mouseDelta.y * 0.05
  else
    camerarot.x = 0
    camerarot.y = 0
  end

  # Update camere movement, custom controls
  UpdateCameraPro(camera,
            Vector3.new( (IsKeyDownInt(KEY_W) || IsKeyDownInt(KEY_UP))*0.1 - (IsKeyDownInt(KEY_S) || IsKeyDownInt(KEY_DOWN))*0.1, # Move forward-backward
                         (IsKeyDownInt(KEY_D) || IsKeyDownInt(KEY_RIGHT))*0.1 - (IsKeyDownInt(KEY_A) || IsKeyDownInt(KEY_LEFT))*0.1, # Move right-left
                       0.0 ), # Move up-down
            camerarot, # Camera rotation
            GetMouseWheelMove() * -2.0) # Move to target (zoom)

  # Cycle between models on mouse click
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    currentModel = (currentModel + 1) % MAX_VOX_FILES
  end

  # Update the shader with the camera view vector (points towards { 0.0f, 0.0f, 0.0f })
  SetShaderValue(shader, shader.locs[SHADER_LOC_VECTOR_VIEW], camera.position, SHADER_UNIFORM_VEC3)

  # Update light values (actually, only enable/disable them)
  lights.each do |light|
    light.update!(shader)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw 3D model
    BeginMode3D(camera) do
      DrawModel(models[currentModel], modelpos, 1.0, WHITE)
      DrawGrid(10, 1.0)

      # Draw spheres to show where the lights are
      lights.each do |light|
        if light.enabled
          DrawSphereEx(light.position, 0.2, 8, 8, light.color)
        else
          DrawSphereWires(light.position, 0.2, 8, 8, ColorAlpha(light.color, 0.3))
        end
      end
    end

    # Display info
    DrawRectangle(10, 40, 340, 70, Fade(SKYBLUE, 0.5))
    DrawRectangleLines(10, 40, 340, 70, Fade(DARKBLUE, 0.5))
    DrawText("- MOUSE LEFT BUTTON: CYCLE VOX MODELS", 20, 50, 10, BLUE)
    DrawText("- MOUSE MIDDLE BUTTON: ZOOM OR ROTATE CAMERA", 20, 70, 10, BLUE)
    DrawText("- UP-DOWN-LEFT-RIGHT KEYS: MOVE CAMERA", 20, 90, 10, BLUE)
    DrawText(TextFormat("VOX model file: %s", GetFileName(voxFileNames[currentModel])), 10, 10, 20, GRAY)
  end
end

models.each do |model|
  UnloadModel(model)
end

CloseWindow()
