#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - rotating cube");

camera = Camera3D.new
camera.position   = Vector3.new  0.0, 3.0, 3.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

model = LoadModelFromMesh(GenMeshCube(1.0, 1.0, 1.0))
img = LoadImage(File.join(RESOURCES_DIR, "cubicmap_atlas.png"))
crop = ImageFromImage(img, Rectangle.new(0, img.height/2.0, img.width/2.0, img.height/2.0))
texture = LoadTextureFromImage(crop)
UnloadImage(img)
UnloadImage(crop)

model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture

rotation = 0.0

SetTargetFPS(60)

position = Vector3.zero
rotationAxis = Vector3.new( 0.5, 1.0, 0.9 )
scale = Vector3.one

until WindowShouldClose()
  rotation += 1.0

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModelEx(model, position, rotationAxis, rotation, scale, WHITE) 
      DrawGrid(10, 1.0)
    end

    DrawFPS(10, 10)
  end
end

UnloadTexture(texture)
UnloadModel(model)

CloseWindow()

