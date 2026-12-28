#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - first person maze")

camera = Camera3D.new
camera.position   = Vector3.new  0.2, 0.4, 0.2
camera.target     = Vector3.new  0.185, 0.4, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

imMap = LoadImage(File.join(RESOURCES_DIR, "cubicmap.png"))   # Load cubicmap image (RAM)
cubicmap = LoadTextureFromImage(imMap)    # Convert image to texture to display (VRAM)
mesh = GenMeshCubicmap(imMap, Vector3.new( 1.0, 1.0, 1.0 ))
model = LoadModelFromMesh(mesh)

# NOTE: By default each cube is mapped to one part of texture atlas
texture = LoadTexture(File.join(RESOURCES_DIR, "cubicmap_atlas.png"))    # Load map texture
model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture    # Set map diffuse texture

# Get map image data to be used for collision detection
mapPixels = LoadImageColors(imMap)
UnloadImage(imMap)             # Unload image from RAM

mapPosition = Vector3.new( -16.0, 0.0, -8.0 )  # Set model position

DisableCursor()    # Limit cursor to relative movement inside the window

SetTargetFPS(60)

until WindowShouldClose()
  oldCamPos = camera.position.dup   # Store old camera position

  UpdateCamera(camera, CAMERA_FIRST_PERSON)

  # Check player collision (we simplify to 2D collision detection)
  playerPos = Vector2.new( camera.position.x, camera.position.z )
  playerRadius = 0.1  # Collision radius (player is modelled as a cilinder for collision)

  playerCellX = (playerPos.x - mapPosition.x + 0.5).to_i
  playerCellY = (playerPos.y - mapPosition.z + 0.5).to_i

  # Out-of-limits security check
  if playerCellX < 0
    playerCellX = 0
  elsif playerCellX >= cubicmap.width
    playerCellX = cubicmap.width - 1
  end

  if playerCellY < 0
    playerCellY = 0
  elsif playerCellY >= cubicmap.height
    playerCellY = cubicmap.height - 1
  end

  # Check map collisions using image data and player position against surrounding cells only
  (playerCellY - 1).upto(playerCellY + 1) do |y|
    # Avoid map accessing out of bounds
    if (y >= 0) && (y < cubicmap.height)
      (playerCellX - 1).upto(playerCellX + 1) do |x|
        # NOTE: Collision: Only checking R channel for white pixel
        if (((x >= 0) && (x < cubicmap.width)) &&
            (mapPixels[y*cubicmap.width + x].r == 255) &&
            (CheckCollisionCircleRec(playerPos, playerRadius,
                                     Rectangle.new( mapPosition.x - 0.5 + x*1.0,
                                                    mapPosition.z - 0.5 + y*1.0,
                                                    1.0,
                                                    1.0 ))))
          # Collision detected, reset camera position
          camera.position.copy( oldCamPos )
        end
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(model, mapPosition, 1.0, WHITE)  # Draw maze map
    end

    DrawTextureEx(cubicmap, Vector2.new( GetScreenWidth() - cubicmap.width*4.0 - 20, 20.0 ), 0.0, 4.0, WHITE)
    DrawRectangleLines(GetScreenWidth() - cubicmap.width*4 - 20, 20, cubicmap.width*4, cubicmap.height*4, GREEN)

    # Draw player position radar
    DrawRectangle(GetScreenWidth() - cubicmap.width*4 - 20 + playerCellX*4, 20 + playerCellY*4, 4, 4, RED)

    DrawFPS(10, 10)
  end
end

UnloadImageColors(mapPixels)

UnloadTexture(cubicmap)
UnloadTexture(texture)
UnloadModel(model)

CloseWindow()
