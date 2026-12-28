#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

require_relative '../lib/rlights'

#MAX_INSTANCES = 10000
MAX_INSTANCES = 10000

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - mesh instancing")

camera = Camera3D.new
camera.position = Vector3.new( -125.0, 125.0, -125.0 )
camera.target   = Vector3.new( 0.0, 0.0, 0.7 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 45.0
camera.projection = CAMERA_PERSPECTIVE

cube = GenMeshCube(1.0, 1.0, 1.0)

transforms_rb = Array.new(MAX_INSTANCES) {
  translation = Matrix.translate(GetRandomValue(-50, 50).to_f,
                                 GetRandomValue(-50, 50).to_f,
                                 GetRandomValue(-50, 50).to_f)
  axis = Vector3.new( GetRandomValue(0, 360).to_f,
                      GetRandomValue(0, 360).to_f,
                      GetRandomValue(0, 360).to_f ).normalize
  angle = GetRandomValue(0, 180).to_f * DEG2RAD
  rotation = Matrix.rotate(axis, angle)

  rotation * translation
}
transforms = CArray::Matrix.create_from_array(transforms_rb)

shader = LoadShader(File.join(SHADER_DIR, "lighting_instancing.vs"),
                    File.join(SHADER_DIR, "lighting.fs"))
raise "error loading shader" unless IsShaderValid(shader)

shader.locs[SHADER_LOC_MATRIX_MVP] = GetShaderLocation(shader, "mvp")
shader.locs[SHADER_LOC_VECTOR_VIEW] = GetShaderLocation(shader, "viewPos")

ambientLoc = GetShaderLocation(shader, "ambient")
SetShaderValue(shader, ambientLoc, [ 0.2, 0.2, 0.2, 1.0 ], SHADER_UNIFORM_VEC4)

Light.new(Light::DIRECTIONAL, Vector3.new( 50.0, 50.0, 0.0 ), Vector3.zero, WHITE, shader)

matInstances = LoadMaterialDefault()
matInstances.shader = shader
matInstances.maps[MATERIAL_MAP_DIFFUSE].color = RED

matDefault = LoadMaterialDefault()
matDefault.maps[MATERIAL_MAP_DIFFUSE].color = BLUE

SetTargetFPS(60)

matrix_translate_neg10x = Matrix.translate(-10.0, 0.0, 0.0)
matrix_translate_10x    = Matrix.translate( 10.0, 0.0, 0.0)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  cameraPos = [ camera.position.x, camera.position.y, camera.position.z ]
  SetShaderValue(shader, shader.locs[SHADER_LOC_VECTOR_VIEW], cameraPos, SHADER_UNIFORM_VEC3)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawMesh(cube, matDefault, matrix_translate_neg10x)

      DrawMeshInstanced(cube, matInstances, transforms, MAX_INSTANCES - 1)

      DrawMesh(cube, matDefault, matrix_translate_10x)
    end

    DrawFPS(10, 10)
  end
end

UnloadShader(shader)
CloseWindow()

