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
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - fog rendering");

camera = Camera3D.new
camera.position = Vector3.new( 2.0, 2.0, 6.0 )
camera.target   = Vector3.new( 0.0, 0.5, 0.0 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 45.0
camera.projection = CAMERA_PERSPECTIVE

modelA = LoadModelFromMesh(GenMeshTorus(0.4, 1.0, 16, 32))
modelB = LoadModelFromMesh(GenMeshCube(1.0, 1.0, 1.0))
modelC = LoadModelFromMesh(GenMeshSphere(0.5, 32, 32))

texture = LoadTexture(File.join(RESOURCES_DIR, "texel_checker.png"))

modelA.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture
modelB.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture
modelC.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture

shader = LoadShader(File.join(SHADER_DIR, "lighting.vs"),
                    File.join(SHADER_DIR, "fog.fs"))
raise "error loading shader" unless IsShaderValid(shader)

shader.locs[SHADER_LOC_MATRIX_MODEL] = GetShaderLocation(shader, "matModel")
shader.locs[SHADER_LOC_VECTOR_VIEW] = GetShaderLocation(shader, "viewPos")

ambient = Vector4.new(0.2, 0.2, 0.2, 1.0)
ambientLoc = GetShaderLocation(shader, "ambient")
SetShaderValue(shader, ambientLoc, ambient, SHADER_UNIFORM_VEC4)

fogColor = ColorNormalize(GRAY)
fogColorLoc = GetShaderLocation(shader, "fogColor")
SetShaderValue(shader, fogColorLoc, fogColor, SHADER_UNIFORM_VEC4)

fogDensity = 0.15
fogDensityLoc = GetShaderLocation(shader, "fogDensity")
SetShaderValue(shader, fogDensityLoc, fogDensity, SHADER_UNIFORM_FLOAT)

modelA.materials[0].shader = shader
modelB.materials[0].shader = shader
modelC.materials[0].shader = shader

Light.new(Light::LIGHT_POINT, Vector3.new(0, 2, 6), Vector3.zero, WHITE, shader)

SetTargetFPS(60)

modelApos = Vector3.zero
modelBpos = Vector3.new(-2.6, 0, 0)
modelCpos = Vector3.new( 2.6, 0, 0)

rot_X_mat = Matrix.rotateX(-0.025)
rot_Z_mat = Matrix.rotateZ(0.012)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  if IsKeyDown(KEY_UP)
    fogDensity += 0.001
    if fogDensity > 1.0
      fogDensity = 1.0
    end
  end

  if IsKeyDown(KEY_DOWN)
    fogDensity -= 0.001
    if fogDensity < 0.0
      fogDensity = 0.0
    end
  end

  SetShaderValue(shader, fogDensityLoc, fogDensity, SHADER_UNIFORM_FLOAT)

  modelA.transform = modelA.transform * rot_X_mat
  modelA.transform = modelA.transform * rot_Z_mat

  SetShaderValue(shader, shader.locs[SHADER_LOC_VECTOR_VIEW], camera.position, SHADER_UNIFORM_VEC3)


  BeginDrawing() do
    ClearBackground(GRAY)

    BeginMode3D(camera) do
      DrawModel(modelA, modelApos, 1.0, WHITE)
      DrawModel(modelB, modelBpos, 1.0, WHITE)
      DrawModel(modelC, modelCpos, 1.0, WHITE)

      (-20..20).step(2) do |i|
        pos = Vector3.new i, 0, 2
        DrawModel(modelA, pos, 1.0, WHITE)
      end
    end

    DrawText("Use KEY_UP/KEY_DOWN to change fog density [%.2f]" % fogDensity,
             10, 10, 20, RAYWHITE)
  end
end

UnloadModel(modelA)
UnloadModel(modelB)
UnloadModel(modelC)
UnloadTexture(texture)
UnloadShader(shader)

CloseWindow()

