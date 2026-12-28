#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - heightmap rendering")

camera = Camera3D.new
camera.position   = Vector3.new  10.0, 21.0, 18.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

image = LoadImage(File.join(RESOURCES_DIR, "heightmap.png"))     # Load heightmap image (RAM)
texture = LoadTextureFromImage(image)        # Convert image to texture (VRAM)

mesh = GenMeshHeightmap(image, Vector3.new( 16, 8, 16 )) # Generate heightmap mesh (RAM and VRAM)
model = LoadModelFromMesh(mesh)                          # Load model from generated mesh

model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture # Set map diffuse texture
mapPosition = Vector3.new( -8.0, 0.0, -8.0 )           # Define model position

UnloadImage(image)      # Unload heightmap image from RAM, already uploaded to VRAM

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(model, mapPosition, 1.0, RED)

      DrawGrid(20, 1.0)
    end

    DrawTexture(texture, screenWidth - texture.width - 20, 20, WHITE)
    DrawRectangleLines(screenWidth - texture.width - 20, 20, texture.width, texture.height, GREEN)

    DrawFPS(10, 10)
  end
end

UnloadTexture(texture)
UnloadModel(model)

CloseWindow()
