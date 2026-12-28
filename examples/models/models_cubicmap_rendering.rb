#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - cubicmap rendering")

camera = Camera3D.new
camera.position   = Vector3.new  16.0, 14.0, 16.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

image = LoadImage(File.join(RESOURCES_DIR, "cubicmap.png"))      # Load cubicmap image (RAM)
cubicmap = LoadTextureFromImage(image)       # Convert image to texture to display (VRAM)

mesh = GenMeshCubicmap(image, Vector3.new( 1.0, 1.0, 1.0 ))
model = LoadModelFromMesh(mesh)

# NOTE: By default each cube is mapped to one part of texture atlas
texture = LoadTexture(File.join(RESOURCES_DIR, "cubicmap_atlas.png"))    # Load map texture
model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture    # Set map diffuse texture

mapPosition = Vector3.new( -16.0, 0.0, -8.0 )          # Set model position

UnloadImage(image)     # Unload cubesmap image from RAM, already uploaded to VRAM

pause = false     # Pause camera orbital rotation (and zoom)

SetTargetFPS(60)

until WindowShouldClose()
  pause = !pause if IsKeyPressed(KEY_P)

  UpdateCamera(camera, CAMERA_ORBITAL) if !pause

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(model, mapPosition, 1.0, WHITE)
    end

    DrawTextureEx(cubicmap, Vector2.new( screenWidth - cubicmap.width*4.0 - 20, 20.0 ), 0.0, 4.0, WHITE)
    DrawRectangleLines(screenWidth - cubicmap.width*4 - 20, 20, cubicmap.width*4, cubicmap.height*4, GREEN)

    DrawText("cubicmap image used to", 658, 90, 10, GRAY)
    DrawText("generate map 3d model", 658, 104, 10, GRAY)

    DrawFPS(10, 10)
  end
end

CloseWindow()
