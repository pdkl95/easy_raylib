#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

WORLD_SIZE = 8   # Size of our voxel world (8x8x8 cubes)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - basic voxel")

DisableCursor()  # Lock mouse to window center

camera = Camera3D.new
camera.position   = Vector3.new  -2.0, 0.0, -2.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Create a cube model
cubeMesh = GenMeshCube(1.0, 1.0, 1.0)      # Create a unit cube mesh
cubeModel = LoadModelFromMesh(cubeMesh)       # Convert mesh to a model
cubeModel.materials[0].maps[MATERIAL_MAP_DIFFUSE].color = BEIGE

# Initialize voxel world - fill with voxels
voxels = Array.new(WORLD_SIZE) {
  Array.new(WORLD_SIZE) {
    Array.new(WORLD_SIZE) { true }
  }
}

SetTargetFPS(60)

closestVoxelPosition = Vector3.new( -1, -1, -1 )

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FIRST_PERSON)

  # Handle voxel removal with mouse click
  # This method is quite inefficient. Ray marching through the voxel grid using DDA would be faster, but more complex.
  if IsMouseButtonPressed(MOUSE_LEFT_BUTTON)
    # Cast a ray from the screen center (where crosshair would be)
    screenCenter = Vector2.new( GetScreenWidth()/2.0, GetScreenHeight()/2.0 )
    ray = GetScreenToWorldRay(screenCenter, camera)

    # Check ray collision with all voxels
    closestDistance = 99999.0
    closestVoxelPosition.set( -1, -1, -1 )
    voxelFound = false
    WORLD_SIZE.times do |x|
      WORLD_SIZE.times do |y|
        WORLD_SIZE.times do |z|
          if !voxels[x][y][z]
            next # Skip empty voxels
          end

          # Build a bounding box for this voxel
          position = Vector3.new( x, y, z )
          box = BoundingBox.new(
            Vector3.new( position.x - 0.5, position.y - 0.5, position.z - 0.5 ),
            Vector3.new( position.x + 0.5, position.y + 0.5, position.z + 0.5 )
          )

          # Check ray-box collision
          collision = GetRayCollisionBox(ray, box)
          if collision.hit && (collision.distance < closestDistance)
            closestDistance = collision.distance
            closestVoxelPosition.set( x, y, z )
            voxelFound = true
          end
        end
      end
    end

    # Remove the closest voxel if one was hit
    if voxelFound
      voxels[closestVoxelPosition.x.to_i][closestVoxelPosition.y.to_i][closestVoxelPosition.z.to_i] = false
    end
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawGrid(10, 1.0)

      # Draw all voxels
      WORLD_SIZE.times do |x|
        WORLD_SIZE.times do |y|
          WORLD_SIZE.times do |z|
            next unless voxels[x][y][z]

            position = Vector3.new( x, y, z )
            DrawModel(cubeModel, position, 1.0, BEIGE)
            DrawCubeWires(position, 1.0, 1.0, 1.0, BLACK)
          end
        end
      end
    end

    # Draw reference point for raycasting to delete blocks
    DrawCircle(GetScreenWidth()/2, GetScreenHeight()/2, 4, RED)

    DrawText("Left-click a voxel to remove it!", 10, 10, 20, DARKGRAY)
    DrawText("WASD to move, mouse to look around", 10, 35, 10, GRAY)
  end
end

UnloadModel(cubeModel)
CloseWindow()
