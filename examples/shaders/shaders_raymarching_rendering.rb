#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_WINDOW_RESIZABLE)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - raymarching rendering");

camera = Camera3D.new
camera.position = Vector3.new( 2.5, 2.5, 3.0 )
camera.target   = Vector3.new( 0.0, 0.0, 0.7 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 65.0
camera.projection = CAMERA_PERSPECTIVE

shader = LoadShader(nil, File.join(SHADER_DIR, "raymarching.fs"))
raise "error loading shader" unless IsShaderValid(shader)

viewEyeLoc    = GetShaderLocation(shader, "viewEye")
viewCenterLoc = GetShaderLocation(shader, "viewCenter")
runTimeLoc    = GetShaderLocation(shader, "runTime")
resolutionLoc = GetShaderLocation(shader, "resolution")

resolution = [ screenWidth, screenHeight ].map(&:to_f)
SetShaderValue(shader, resolutionLoc, resolution, SHADER_UNIFORM_VEC2)

runTime = 0.0

DisableCursor()
SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FIRST_PERSON)

  cameraPos = [ camera.position.x, camera.position.y, camera.position.z ]
  cameraTarget = [ camera.target.x, camera.target.y, camera.target.z ]

  deltaTime = GetFrameTime()
  runTime += deltaTime

  SetShaderValue(shader, viewEyeLoc, cameraPos, SHADER_UNIFORM_VEC3);
  SetShaderValue(shader, viewCenterLoc, cameraTarget, SHADER_UNIFORM_VEC3);
  SetShaderValue(shader, runTimeLoc, runTime, SHADER_UNIFORM_FLOAT);

  if IsWindowResized()
    resolution = [ GetScreenWidth(), GetScreenHeight() ].map(&:to_f)
    SetShaderValue(shader, resolutionLoc, resolution, SHADER_UNIFORM_VEC2);
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shader) do
      DrawRectangle(0, 0, GetScreenWidth(), GetScreenHeight(), WHITE)
    end

    DrawText("(c) Raymarching shader by Iñigo Quilez. MIT License.",
             GetScreenWidth() - 280, GetScreenHeight() - 20, 10, BLACK)
  end
end

UnloadShader(shader)
CloseWindow()

