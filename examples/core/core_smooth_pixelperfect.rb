#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

virtualScreenWidth = 160
virtualScreenHeight = 90

virtualRatio = screenWidth.to_f / virtualScreenWidth.to_f

InitWindow(screenWidth, screenHeight, "raylib [core] example - smooth pixelperfect")

worldSpaceCamera = Camera2D.new  # Game world camera
worldSpaceCamera.zoom = 1.0

screenSpaceCamera = Camera2D.new # Smoothing camera
screenSpaceCamera.zoom = 1.0

# Load render texture to draw all our objects
target = LoadRenderTexture(virtualScreenWidth, virtualScreenHeight)

rec01 = Rectangle.new( 70.0, 35.0, 20.0, 20.0 )
rec02 = Rectangle.new( 90.0, 55.0, 30.0, 10.0 )
rec03 = Rectangle.new( 80.0, 65.0, 15.0, 25.0 )

# The target's height is flipped (in the source Rectangle), due to OpenGL reasons
sourceRec = Rectangle.new( 0.0, 0.0, target.texture.width, -target.texture.height )
destRec = Rectangle.new( (screenWidth - screenWidth/1.25)/2.0, (screenHeight - screenHeight/1.25)/2.0, screenWidth/1.25, screenHeight/1.25  )

origin = Vector2.new( 0.0, 0.0 )

rotation = 0.0

cameraX = 0.0
cameraY = 0.0

smoothOn = true
overscan = false

SetTargetFPS(60)

until WindowShouldClose()
  rotation += 60.0 * GetFrameTime()   # Rotate the rectangles, 60 degrees per second

  # Make the camera move to demonstrate the effect
  cameraX = (Math.sin(GetTime()) * 50.0) - 10.0
  cameraY = Math.cos(GetTime()) * 30.0

  # Set the camera's target to the values computed above
  screenSpaceCamera.target = Vector2.new( cameraX, cameraY )

  # Round worldSpace coordinates, keep decimals into screenSpace coordinates
  worldSpaceCamera.target.x = screenSpaceCamera.target.x.truncate
  screenSpaceCamera.target.x -= worldSpaceCamera.target.x
  screenSpaceCamera.target.x *= virtualRatio

  worldSpaceCamera.target.y = screenSpaceCamera.target.y.truncate
  screenSpaceCamera.target.y -= worldSpaceCamera.target.y
  screenSpaceCamera.target.y *= virtualRatio

  smoothOn = !smoothOn if IsKeyPressed(KEY_S)
  overscan = !overscan if IsKeyPressed(KEY_O)

  if overscan
    destRec = Rectangle.new( -virtualRatio, -virtualRatio, screenWidth + (virtualRatio*2), screenHeight + (virtualRatio*2) )
  else
    destRec = Rectangle.new( (screenWidth - screenWidth/1.25)/2.0, (screenHeight - screenHeight/1.25)/2.0, screenWidth/1.25, screenHeight/1.25 )
  end


  BeginTextureMode(target) do
    ClearBackground(RAYWHITE)

    BeginMode2D(worldSpaceCamera) do
      DrawRectanglePro(rec01, origin, rotation, BLACK)
      DrawRectanglePro(rec02, origin, -rotation, RED)
      DrawRectanglePro(rec03, origin, rotation + 45.0, BLUE)
    end
  end

  BeginDrawing() do
    ClearBackground(LIGHTGRAY)

    if smoothOn
      BeginMode2D(screenSpaceCamera) do
        DrawTexturePro(target.texture, sourceRec, destRec, origin, 0.0, WHITE)
      end
    else
      DrawTexturePro(target.texture, sourceRec, destRec, origin, 0.0, WHITE)
    end

    DrawText("Screen resolution: %ix%i" % [screenWidth, screenHeight], 10, 10, 20, DARKBLUE)
    DrawText("World resolution: %ix%i" % [virtualScreenWidth, virtualScreenHeight], 10, 40, 20, DARKGREEN)
    DrawFPS(GetScreenWidth() - 95, 10)
  end
end

UnloadRenderTexture(target)

CloseWindow()
