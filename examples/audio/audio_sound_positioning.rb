#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [audio] example - ")

InitAudioDevice()

sound = LoadSound(File.join(RESOURCES_DIR, "coin.wav"))

camera = Camera3D.new(
  position: Vector3.new( 0, 5, 5 ),
  target: Vector3.new( 0, 0, 0 ),
  up: Vector3.new( 0, 1, 0 ),
  fovy: 60,
  projection: CAMERA_PERSPECTIVE
)

DisableCursor();

SetTargetFPS(60)

# Set sound 3d position
def SetSoundPosition(listener, sound, position,  maxDist)
  # Calculate direction vector and distance between listener and sound source
  direction = position - listener.position
  distance = direction.length

  # Apply logarithmic distance attenuation and clamp between 0-1
  attenuation = 1.0/(1.0 + (distance / maxDist))
  attenuation = Clamp(attenuation, 0.0, 1.0)

  # Calculate normalized vectors for spatial positioning
  normalizedDirection = direction.normalize
  forward = Vector3Normalize(listener.target - listener.position)
  right = Vector3Normalize(Vector3CrossProduct(listener.up, forward))

  # Reduce volume for sounds behind the listener
  dotProduct = Vector3DotProduct(forward, normalizedDirection)
  if dotProduct < 0.0
    attenuation *= (1.0 + dotProduct * 0.5)
  end

  # Set stereo panning based on sound position relative to listener
  pan = 0.5 + 0.5 * Vector3DotProduct(normalizedDirection, right)

  # Apply final sound properties
  SetSoundVolume(sound, attenuation)
  SetSoundPan(sound, pan)
end


until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FREE)

  th = GetTime().to_f

  spherePos = Vector3.new(
    5.0 * Math.cos(th),
    0.0,
    5.0 * Math.sin(th)
  )

  SetSoundPosition(camera, sound, spherePos, 1.0)

  PlaySound(sound) unless IsSoundPlaying(sound)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawGrid(10, 2)
      DrawSphere(spherePos, 0.5, RED)
    end
  end
end

UnloadSound(sound)
CloseAudioDevice()

CloseWindow()
