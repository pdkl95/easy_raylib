#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_POINTS = 10000000
MIN_POINTS = 1000

RAND_MAX = 0x7fffffff

screenWidth  = 800
screenHeight = 450

# Generate a spherical point cloud
def genMeshPoints(numPoints)
  mesh = Mesh.new
  mesh.triangleCount = 1
  mesh.vertexCount = numPoints
  mesh.vertices = CArray::Float.create(numPoints * 3)
  mesh.colors = CArray::UnsignedChar.create(numPoints * 4)

  # REF: https://en.wikipedia.org/wiki/Spherical_coordinate_system
  numPoints.times do |i|
    theta = (Math::PI * rand(RAND_MAX))/RAND_MAX.to_f
    phi = (2.0 * Math::PI * rand(RAND_MAX))/RAND_MAX.to_f
    r = (10.0 * rand(RAND_MAX))/RAND_MAX.to_f

    mesh.vertices[i*3 + 0] = r * Math.sin(theta) * Math.cos(phi)
    mesh.vertices[i*3 + 1] = r * Math.sin(theta) * Math.sin(phi)
    mesh.vertices[i*3 + 2] = r * Math.cos(theta)

    color = ColorFromHSV(r * 360.0, 1.0, 1.0)

    mesh.colors[i*4 + 0] = color.r
    mesh.colors[i*4 + 1] = color.g
    mesh.colors[i*4 + 2] = color.b
    mesh.colors[i*4 + 3] = color.a
  end

  # Upload mesh data from CPU (RAM) to GPU (VRAM) memory
  UploadMesh(mesh, false)

  mesh
end

# Draw a model points
# WARNING: OpenGL ES 2.0 does not support point mode drawing
def drawModelPoints(model, position, scale, tint)
  rlEnablePointMode()
  rlDisableBackfaceCulling()

  DrawModel(model, position, scale, tint)

  rlEnableBackfaceCulling()
  rlDisablePointMode()
end

# Draw a model points
# WARNING: OpenGL ES 2.0 does not support point mode drawing
def drawModelPointsEx(model, position, rotationAxis, rotationAngle, scale, tint)
  rlEnablePointMode()
  rlDisableBackfaceCulling()

  DrawModelEx(model, position, rotationAxis, rotationAngle, scale, tint)

  rlEnableBackfaceCulling()
  rlDisablePointMode()
end

InitWindow(screenWidth, screenHeight, "raylib [models] example - point rendering")

camera = Camera3D.new
camera.position   = Vector3.new  3.0, 3.0, 3.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

position = Vector3.new( 0.0, 0.0, 0.0 )
useDrawModelPoints = true
numPointsChanged = false
numPoints = 1000

mesh = genMeshPoints(numPoints)
model = LoadModelFromMesh(mesh)

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  useDrawModelPoints = !useDrawModelPoints if IsKeyPressed(KEY_SPACE)
  if IsKeyPressed(KEY_UP)
    numPoints = (numPoints*10 > MAX_POINTS)? MAX_POINTS : numPoints*10
    numPointsChanged = true
  end

  if IsKeyPressed(KEY_DOWN)
    numPoints = (numPoints/10 < MIN_POINTS)? MIN_POINTS : numPoints/10
            numPointsChanged = true
  end

  # Upload a different point cloud size
  if numPointsChanged
    UnloadModel(model)
    mesh = genMeshPoints(numPoints)
    model = LoadModelFromMesh(mesh)
    numPointsChanged = false
  end

  BeginDrawing() do
    ClearBackground(BLACK)

    BeginMode3D(camera) do
      # The new method only uploads the points once to the GPU
      if useDrawModelPoints
        drawModelPoints(model, position, 1.0, WHITE)
      else
        # The old method must continually draw the "points" (lines)
        numPoints.times do |i|
          pos = Vector3.new(
            mesh.vertices[i*3 + 0],
            mesh.vertices[i*3 + 1],
            mesh.vertices[i*3 + 2]
          )
          color = Color.new(
            mesh.colors[i*4 + 0],
            mesh.colors[i*4 + 1],
            mesh.colors[i*4 + 2],
            mesh.colors[i*4 + 3]
          )

          DrawPoint3D(pos, color);
        end
      end

      # Draw a unit sphere for reference
      DrawSphereWires(position, 1.0, 10, 10, YELLOW)
    end

    # Draw UI text
    DrawText("Point Count: %d" % numPoints, 10, screenHeight - 50, 40, WHITE)
    DrawText("UP - Increase points", 10, 40, 20, WHITE)
    DrawText("DOWN - Decrease points", 10, 70, 20, WHITE)
    DrawText("SPACE - Drawing function", 10, 100, 20, WHITE)

    if useDrawModelPoints
      DrawText("Using: DrawModelPoints()", 10, 130, 20, GREEN)
    else
      DrawText("Using: DrawPoint3D()", 10, 130, 20, RED)
    end

    DrawFPS(10, 10)
  end
end

CloseWindow()
