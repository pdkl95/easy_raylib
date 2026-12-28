#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450
splitWidth = screenWidth / 2

InitWindow(screenWidth, screenHeight, "raylib [textures] example - framebuffer rendering")

# Camera to look at the 3D world
subjectCamera = Camera3D.new
subjectCamera.position   = Vector3.new  5.0,  5.0,  5.0
subjectCamera.target     = Vector3.new  0.0,  0.0,  0.0
subjectCamera.up         = Vector3.new  0.0,  1.0,  0.0
subjectCamera.fovy       = 45.0
subjectCamera.projection = CAMERA_PERSPECTIVE

# Camera to observe the subject camera and 3D world
observerCamera = Camera3D.new
observerCamera.position   = Vector3.new 10.0, 10.0, 10.0
observerCamera.target     = Vector3.new  0.0,  0.0,  0.0
observerCamera.up         = Vector3.new  0.0,  1.0,  0.0
observerCamera.fovy       = 45.0
observerCamera.projection = CAMERA_PERSPECTIVE

# Set up render textures
observerTarget = LoadRenderTexture(splitWidth, screenHeight)
observerSource = Rectangle.new( 0.0, 0.0, observerTarget.texture.width.to_f, -observerTarget.texture.height.to_f )
observerDest = Rectangle.new( 0.0, 0.0, splitWidth.to_f, screenHeight.to_f )

subjectTarget = LoadRenderTexture(splitWidth, screenHeight)
subjectSource = Rectangle.new( 0.0, 0.0, subjectTarget.texture.width.to_f, -subjectTarget.texture.height )
subjectDest   = Rectangle.new( splitWidth.to_f, 0.0, splitWidth.to_f, screenHeight.to_f )
textureAspectRatio = subjectTarget.texture.width.to_f / subjectTarget.texture.height.to_f

# Rectangles for cropping render texture
captureSize = 128.0
cropSource = Rectangle.new(
  (subjectTarget.texture.width  - captureSize) / 2.0,
  (subjectTarget.texture.height - captureSize) / 2.0,
  captureSize,
  -captureSize)
cropDest = Rectangle.new(
  splitWidth + 20.0,
  20.0,
  captureSize,
  captureSize)

SetTargetFPS(60)
DisableCursor()

vec2zero = Vector2.zero
vec3zero = Vector3.zero

def drawCameraPrism(camera, aspect, color)
  length = camera.position.distance(camera.target)

  # Define the 4 corners of the camera's prism plane sliced at the target in Normalized Device Coordinates
  planeNDC = [
    Vector3.new( -1.0, -1.0, 1.0 ), # Bottom Left
    Vector3.new(  1.0, -1.0, 1.0 ), # Bottom Right
    Vector3.new(  1.0,  1.0, 1.0 ), # Top Right
    Vector3.new( -1.0,  1.0, 1.0 )  # Top Left
  ]

  # Build the matrices
  view = GetCameraMatrix(camera)
  proj = Matrix.perspective(camera.fovy * DEG2RAD, aspect, 0.05, length)
  # Combine view and projection so we can reverse the full camera transform
  viewProj = view * proj
  # Invert the view-projection matrix to unproject points from NDC space back into world space
  inverseViewProj = viewProj.invert

  # Transform the 4 plane corners from NDC into world space
  corners = Array.new(4) do |i|
    x = planeNDC[i].x
    y = planeNDC[i].y
    z = planeNDC[i].z

    # Multiply NDC position by the inverse view-projection matrix
    # This produces a homogeneous (x, y, z, w) position in world space
    vx = inverseViewProj.m0*x + inverseViewProj.m4*y + inverseViewProj.m8*z + inverseViewProj.m12
    vy = inverseViewProj.m1*x + inverseViewProj.m5*y + inverseViewProj.m9*z + inverseViewProj.m13
    vz = inverseViewProj.m2*x + inverseViewProj.m6*y + inverseViewProj.m10*z + inverseViewProj.m14
    vw = inverseViewProj.m3*x + inverseViewProj.m7*y + inverseViewProj.m11*z + inverseViewProj.m15

    Vector3.new( vx/vw, vy/vw, vz/vw )
  end

  # Draw the far plane sliced at the target
  DrawLine3D(corners[0], corners[1], color)
  DrawLine3D(corners[1], corners[2], color)
  DrawLine3D(corners[2], corners[3], color)
  DrawLine3D(corners[3], corners[0], color)

  # Draw the prism lines from the far plane to the camera position
  corners.each do |corner|
    DrawLine3D(camera.position, corner, color)
  end
end

until WindowShouldClose()
  UpdateCamera(observerCamera, CAMERA_FREE)
  UpdateCamera(subjectCamera, CAMERA_ORBITAL)

  if IsKeyPressed(KEY_R)
    observerCamera.target.copy vec3zero
  end

  # Build LHS observer view texture
  BeginTextureMode(observerTarget) do
    ClearBackground(RAYWHITE)

    BeginMode3D(observerCamera) do
      DrawGrid(10, 1.0)
      DrawCube(vec3zero, 2.0, 2.0, 2.0, GOLD)
      DrawCubeWires(vec3zero, 2.0, 2.0, 2.0, PINK)
      drawCameraPrism(subjectCamera, textureAspectRatio, GREEN)
    end

    DrawText("Observer View", 10, observerTarget.texture.height - 30, 20, BLACK)
    DrawText("WASD + Mouse to Move", 10, 10, 20, DARKGRAY)
    DrawText("Scroll to Zoom", 10, 30, 20, DARKGRAY)
    DrawText("R to Reset Observer Target", 10, 50, 20, DARKGRAY)
  end

  # Build RHS subject view texture
  BeginTextureMode(subjectTarget) do
    ClearBackground(RAYWHITE)

    BeginMode3D(subjectCamera) do
      DrawCube(vec3zero, 2.0, 2.0, 2.0, GOLD)
      DrawCubeWires(vec3zero, 2.0, 2.0, 2.0, PINK)
      DrawGrid(10, 1.0)
    end

    DrawRectangleLines(
      ((subjectTarget.texture.width  - captureSize)/2.0).to_i,
      ((subjectTarget.texture.height - captureSize)/2.0).to_i,
      captureSize,
      captureSize,
      GREEN)

    DrawText("Subject View", 10, subjectTarget.texture.height - 30, 20, BLACK)
  end

  BeginDrawing() do
    ClearBackground(BLACK)

    # Draw observer texture LHS
    DrawTexturePro(observerTarget.texture, observerSource, observerDest, vec2zero, 0.0, WHITE)

    # Draw subject texture RHS
    DrawTexturePro(subjectTarget.texture, subjectSource, subjectDest, vec2zero, 0.0, WHITE)

    # Draw the small crop overlay on top
    DrawTexturePro(subjectTarget.texture, cropSource, cropDest, vec2zero, 0.0, WHITE)
    DrawRectangleLinesEx(cropDest, 2, BLACK)

    # Draw split screen divider line
    DrawLine(splitWidth, 0, splitWidth, screenHeight, BLACK)
  end
end

UnloadRenderTexture(observerTarget)
UnloadRenderTexture(subjectTarget)

CloseWindow()
