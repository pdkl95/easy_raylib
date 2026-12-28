#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

unless Raylib::Config::GRAPHICS_API_OPENGL_33
  raise "OpenGL 3.3 required"
end
GLSL_VERSION = 330

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - vr simulator")

# VR device parameters definition
device = VrDeviceInfo.new(
  # Oculus Rift CV1 parameters for simulator
  hResolution: 2160,                 # Horizontal resolution in pixels
  vResolution: 1200,                 # Vertical resolution in pixels
  hScreenSize: 0.133793,             # Horizontal size in meters
  vScreenSize: 0.0669,               # Vertical size in meters
  eyeToScreenDistance: 0.041,        # Distance between eye and display in meters
  lensSeparationDistance: 0.07,      # Lens separation distance in meters
  interpupillaryDistance: 0.07,      # IPD (distance between pupils) in meters

  # NOTE: CV1 uses fresnel-hybrid-asymmetric lenses with specific compute shaders
  # Following parameters are just an approximation to CV1 distortion stereo rendering
  lensDistortionValues: [1.0,  0.22, 0.24, 0.0],  # Lens distortion constant parameters
  chromaAbCorrection: [0.996, -0.004, 1.014, 0.0 ]  # Chromatic aberration correction parameters
)

# Load VR stereo config for VR device parameteres (Oculus Rift CV1 parameters)
config = LoadVrStereoConfig(device)

# Distortion shader (uses device lens distortion and chroma)
distortion = LoadShader(0, File.join(SHADER_DIR, "distortion.fs"))
raise "failed to load shader distortion.fs" unless distortion.valid?

# Update distortion shader with lens and distortion-scale parameters
SetShaderValue(distortion, GetShaderLocation(distortion, "leftLensCenter"),
               config.leftLensCenter, SHADER_UNIFORM_VEC2)
SetShaderValue(distortion, GetShaderLocation(distortion, "rightLensCenter"),
               config.rightLensCenter, SHADER_UNIFORM_VEC2)
SetShaderValue(distortion, GetShaderLocation(distortion, "leftScreenCenter"),
               config.leftScreenCenter, SHADER_UNIFORM_VEC2)
SetShaderValue(distortion, GetShaderLocation(distortion, "rightScreenCenter"),
               config.rightScreenCenter, SHADER_UNIFORM_VEC2)

SetShaderValue(distortion, GetShaderLocation(distortion, "scale"),
               config.scale, SHADER_UNIFORM_VEC2)
SetShaderValue(distortion, GetShaderLocation(distortion, "scaleIn"),
               config.scaleIn, SHADER_UNIFORM_VEC2)
SetShaderValue(distortion, GetShaderLocation(distortion, "deviceWarpParam"),
               device.lensDistortionValues, SHADER_UNIFORM_VEC4)
SetShaderValue(distortion, GetShaderLocation(distortion, "chromaAbParam"),
               device.chromaAbCorrection, SHADER_UNIFORM_VEC4)

# Initialize framebuffer for stereo rendering
# NOTE: Screen size should match HMD aspect ratio
target = LoadRenderTexture(device.hResolution, device.vResolution)

# The target's height is flipped (in the source Rectangle), due to OpenGL reasons
sourceRec = Rectangle.new( 0.0, 0.0, target.texture.width, -target.texture.height )
destRec = Rectangle.new( 0.0, 0.0, GetScreenWidth(), GetScreenHeight() )

# Define the camera to look into our 3d world
camera = Camera3D.new
camera.position   = Vector3.new  5.0, 2.0, 5.0
camera.target     = Vector3.new  0.0, 2.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 60.0
camera.projection = CAMERA_PERSPECTIVE

cubePosition = Vector3.new( 0.0, 0.0, 0.0 )

DisableCursor()

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FIRST_PERSON)

  BeginTextureMode(target) do
    ClearBackground(RAYWHITE)

    BeginVrStereoMode(config) do
      BeginMode3D(camera) do
        DrawCube(cubePosition, 2.0, 2.0, 2.0, RED)
        DrawCubeWires(cubePosition, 2.0, 2.0, 2.0, MAROON)
        DrawGrid(40, 1.0)
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(distortion) do
      DrawTexturePro(target.texture, sourceRec, destRec, Vector2.zero, 0.0, WHITE)
    end

    DrawFPS(10, 10)
  end
end

UnloadVrStereoConfig(config)

UnloadRenderTexture(target)
UnloadShader(distortion)

CloseWindow()
