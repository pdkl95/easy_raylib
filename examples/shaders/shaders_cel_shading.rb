#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

require_relative '../lib/rlights'

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - cell shading");

camera = Camera3D.new
camera.position = Vector3.new( 9.0, 6.0, 9.0 )
camera.target   = Vector3.new( 0.0, 1.0, 0.0 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 45.0
camera.projection = CAMERA_PERSPECTIVE

model = LoadModel(File.join(MODELS_DIR, "old_car_new.glb"))

celShader = LoadShader(File.join(SHADER_DIR, "cel.vs"),
                       File.join(SHADER_DIR, "cel.fs"))
raise "error loading shader" unless IsShaderValid(celShader)

celShader.locs[SHADER_LOC_VECTOR_VIEW] = GetShaderLocation(celShader, "viewPos")
#celShader.locs[SHADER_LOC_MATRIX_MODEL] = GetShaderLocation(celShader, "matModel")

defaultShader = model.materials[0].shader
model.materials[0].shader = celShader

numBands = 10.0
numBandsLoc = GetShaderLocation(celShader, "numBands")
SetShaderValue(celShader, numBandsLoc, numBands, SHADER_UNIFORM_FLOAT)

outlineShader = LoadShader(File.join(SHADER_DIR, "outline_hull.vs"),
                           File.join(SHADER_DIR, "outline_hull.fs"))
outlineThicknessLoc = GetShaderLocation(outlineShader, "outlineThickness")

v3zero = Vector3.zero

lights = [
  Light.new(Light::LIGHT_DIRECTIONAL, Vector3.new(50.0, 50.0, 50.0), v3zero, WHITE, celShader)
]

celEnabled = true
outlineEnabled = true

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  SetShaderValue(celShader, celShader.locs[SHADER_LOC_VECTOR_VIEW], camera.position, SHADER_UNIFORM_VEC3)

  if IsKeyPressed(KEY_Z)
    celEnabled = !celEnabled
    if celEnabled
      model.materials[0].shader = celShader
    else
      model.materials[0].shader = defaultShader
    end
  end

  outlineEnabled = !outlineEnabled if IsKeyPressed(KEY_C)

  if IsKeyPressed(KEY_E) || IsKeyPressedRepeat(KEY_E)
    numBands = Clamp(numBands + 1.0, 2.0, 20.0)
  end
  if IsKeyPressed(KEY_Q) || IsKeyPressedRepeat(KEY_Q)
    numBands = Clamp(numBands - 1.0, 2.0, 20.0)
  end
  SetShaderValue(celShader, numBandsLoc, numBands, SHADER_UNIFORM_FLOAT)

  t = GetTime()
  lights[0].position.set( Math.sin(-t * 0.3) * 5.0,
                          5.0,
                          Math.cos(-t * 0.3) * 5.0)

  lights.each do |light|
    light.update!(celShader)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      if outlineEnabled
        thickness = 0.005
        SetShaderValue(outlineShader, outlineThicknessLoc, thickness, SHADER_UNIFORM_FLOAT)

        rlSetCullFace(RL_CULL_FACE_FRONT)

        model.materials[0].shader = outlineShader

        DrawModel(model, v3zero, 0.75, WHITE)

        if celEnabled
          model.materials[0].shader = celShader
        else
          model.materials[0].shader = defaultShader
        end

        rlSetCullFace(RL_CULL_FACE_BACK)
      end

      DrawModel(model, v3zero, 0.75, WHITE)
      DrawSphereEx(lights[0].position, 0.2, 50, 50, YELLOW)
      DrawGrid(10, 10.0)
    end

    DrawFPS(10, 10)
    DrawText("Cel: %s  [Z]" % (celEnabled ? "ON" : "OFF"), 10, 65, 20,
             celEnabled ? DARKGREEN : DARKGRAY)
    DrawText("Outline: %s  [C]" % (outlineEnabled ? "ON" : "OFF"), 10, 90, 20,
             outlineEnabled ? DARKGREEN : DARKGRAY);
    DrawText("Bands: %.0f  [Q/E]" % numBands, 10, 115, 20, DARKGRAY);
  end
end

UnloadModel(model)
UnloadShader(celShader)
UnloadShader(outlineShader)
CloseWindow()

