#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - models loading")

camera = Camera3D.new
camera.position   = Vector3.new  50.0, 50.0, 50.0
camera.target     = Vector3.new   0.0, 12.0,  0.0
camera.up         = Vector3.new   0.0,  1.0,  0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

model = LoadModel(File.join(MODELS_DIR, "obj/castle.obj"))              # Load model
texture = LoadTexture(File.join(MODELS_DIR, "obj/castle_diffuse.png"))  # Load model texture
model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture         # Set map diffuse texture

position = Vector3.new( 0.0, 0.0, 0.0 )        # Set model position

bounds = GetMeshBoundingBox(model.meshes[0])   # Set model bounds

# NOTE: bounds are calculated from the original size of the model,
# if model is scaled on drawing, bounds must be also scaled

selected = false    # Selected object flag

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Load new models/textures on drag&drop
  if IsFileDropped()
    droppedFiles = LoadDroppedFiles()

    if droppedFiles.count == 1  # Only support one file dropped
      if (IsFileExtension(droppedFiles.paths[0], ".obj")  ||
          IsFileExtension(droppedFiles.paths[0], ".gltf") ||
          IsFileExtension(droppedFiles.paths[0], ".glb")  ||
          IsFileExtension(droppedFiles.paths[0], ".vox")  ||
          IsFileExtension(droppedFiles.paths[0], ".iqm")  ||
          IsFileExtension(droppedFiles.paths[0], ".m3d"))  # Model file formats supported
        UnloadModel(model)                         #  Unload previous model
        model = LoadModel(droppedFiles.paths[0])   # Load new model
        model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture  # Set current map diffuse texture

        bounds = GetMeshBoundingBox(model.meshes[0])

        # Move camera position from target enough distance to visualize model properly
        camera.position.x = bounds.max.x + 10.0
        camera.position.y = bounds.max.y + 10.0
        camera.position.z = bounds.max.z + 10.0
      elsif IsFileExtension(droppedFiles.paths[0], ".png")  # Texture file formats supported
        # Unload current model texture and load new one
        UnloadTexture(texture)
        texture = LoadTexture(droppedFiles.paths[0])
        model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture
      end
    end

    UnloadDroppedFiles(droppedFiles)    # Unload filepaths from memory
  end

  # Select model on mouse click
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    # Check collision between ray and box
    if GetRayCollisionBox(GetScreenToWorldRay(GetMousePosition(), camera), bounds).hit
      selected = !selected
    else
      selected = false
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(model, position, 1.0, WHITE)        # Draw 3d model with texture

      DrawGrid(20, 10.0)         # Draw a grid

      if selected
        DrawBoundingBox(bounds, GREEN)   # Draw selection box
      end
    end

    DrawText("Drag & drop model to load mesh/texture.", 10, GetScreenHeight() - 20, 10, DARKGRAY)
    if selected
      DrawText("MODEL SELECTED", GetScreenWidth() - 110, 10, 10, GREEN)
    end

    DrawText("(c) Castle 3D model by Alberto Cano", screenWidth - 200, screenHeight - 20, 10, GRAY)

    DrawFPS(10, 10)
  end
end

UnloadTexture(texture)
UnloadModel(model)

CloseWindow()
