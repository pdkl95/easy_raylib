#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - render texture")

# Define a render texture to render
renderTextureWidth = 300
renderTextureHeight = 300
target = LoadRenderTexture(renderTextureWidth, renderTextureHeight)

ballPosition = Vector2.new( renderTextureWidth/2.0, renderTextureHeight/2.0 )
ballSpeed = Vector2.new( 5.0, 4.0 )
ballRadius = 20

rotation = 0.0

SetTargetFPS(60)

until WindowShouldClose()
  # Ball movement logic
  ballPosition.x += ballSpeed.x
  ballPosition.y += ballSpeed.y

  # Check walls collision for bouncing
  if (ballPosition.x >= (renderTextureWidth - ballRadius)) || (ballPosition.x <= ballRadius)
    ballSpeed.x *= -1.0
  end
  if (ballPosition.y >= (renderTextureHeight - ballRadius)) || (ballPosition.y <= ballRadius)
    ballSpeed.y *= -1.0
  end

  # Render texture rotation
  rotation += 0.5

  # Draw our scene to the render texture
  BeginTextureMode(target) do
    ClearBackground(SKYBLUE)

    DrawRectangle(0, 0, 20, 20, RED)
    DrawCircleV(ballPosition, ballRadius, MAROON)
  end

  # Draw render texture to main framebuffer
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw our render texture with rotation applied
    # NOTE 1: We set the origin of the texture to the center of the render texture
    # NOTE 2: We flip vertically the texture setting negative source rectangle height
    DrawTexturePro(target.texture,
                   Rectangle.new( 0, 0, target.texture.width, -target.texture.height ),
                   Rectangle.new( screenWidth/2.0,
                                  screenHeight/2.0,
                                  target.texture.width,
                                  target.texture.height ),
                   Vector2.new( target.texture.width/2.0,
                                target.texture.height/2.0 ),
                   rotation, WHITE)

    DrawText("DRAWING BOUNCING BALL INSIDE RENDER TEXTURE!", 10, screenHeight - 40, 20, BLACK)

    DrawFPS(10, 10)
  end
end

CloseWindow()
