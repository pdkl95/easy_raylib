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

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - basic lighting");

camera = Camera3D.new
camera.position = Vector3.new( 2.0, 4.0, 6.0 )
camera.target   = Vector3.new( 0.0, 0.5, 0.0 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 45.0
camera.projection = CAMERA_PERSPECTIVE

shader = LoadShader(File.join(SHADER_DIR, "lighting.vs"),
                    File.join(SHADER_DIR, "lighting.fs"))
raise "error loading shader" unless IsShaderValid(shader)

shader.locs[SHADER_LOC_VECTOR_VIEW] = GetShaderLocation(shader, "viewPos")
shader.locs[SHADER_LOC_MATRIX_MODEL] = GetShaderLocation(shader, "matModel")

ambientLoc    = GetShaderLocation(shader, "ambient")

SetShaderValue(shader, ambientLoc, [ 0.1, 0.1, 0.1, 1.0 ], SHADER_UNIFORM_VEC4)

lights = [
  Light.new(Light::LIGHT_POINT, Vector3.new( -2,  1, -2 ), Vector3.zero, YELLOW, shader),
  Light.new(Light::LIGHT_POINT, Vector3.new(  2,  1,  2 ), Vector3.zero, RED,    shader),
  Light.new(Light::LIGHT_POINT, Vector3.new( -2,  1,  2 ), Vector3.zero, GREEN,  shader),
  Light.new(Light::LIGHT_POINT, Vector3.new(  2,  1, -2 ), Vector3.zero, BLUE,   shader)
]

SetTargetFPS(60)

v2_10 = Vector2.new 10.0, 10.0

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  SetShaderValue(shader, shader.locs[SHADER_LOC_VECTOR_VIEW], camera.position.to_a, SHADER_UNIFORM_VEC3)

  lights[0].enabled = !lights[0].enabled if IsKeyPressed(KEY_Y)
  lights[1].enabled = !lights[1].enabled if IsKeyPressed(KEY_R)
  lights[2].enabled = !lights[2].enabled if IsKeyPressed(KEY_G)
  lights[3].enabled = !lights[3].enabled if IsKeyPressed(KEY_B)

  lights.each do |light|
    light.update!(shader)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      BeginShaderMode(shader) do
        DrawPlane(Vector3.zero,  v2_10, WHITE)
        DrawCube(Vector3.zero, 2.0, 4.0, 2.0, WHITE)
      end

      lights.each do |light|
        if light.enabled
          DrawSphereEx(light.position, 0.2, 8, 8, light.color)
        else
          DrawSphereWires(light.position, 0.2, 8, 8, ColorAlpha(light.color, 0.3))
        end
      end
    end

   DrawFPS(10, 10)

   DrawText("Use keys [Y][R][G][B] to toggle lights", 10, 40, 20, DARKGRAY)
  end
end

UnloadShader(shader)
CloseWindow()

