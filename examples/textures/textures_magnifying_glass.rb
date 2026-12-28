#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - magnifying glass")

bunny   = LoadTexture(File.join(RESOURCES_DIR, "raybunny.png"))
parrots = LoadTexture(File.join(RESOURCES_DIR, "parrots.png"))

# Use image draw to generate a mask texture instead of loading it from a file.
circle = GenImageColor(256, 256, BLANK)
ImageDrawCircle(circle, 128, 128, 128, WHITE)
mask = LoadTextureFromImage(circle)  # Copy the mask image from RAM to VRAM
UnloadImage(circle) # Unload the image from RAM

magnifiedWorld = LoadRenderTexture(256, 256)

camera = Camera2D.new
# Set magnifying glass zoom
camera.zoom = 2
# Offset by half the size of the magnifying glass to counteract drawing the texture centered on the mouse position
camera.offset = Vector2.new(128, 128)

SetTargetFPS(60)

until WindowShouldClose()
  mPos = GetMousePosition()
  camera.target = mPos

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw the normal version of the world
    DrawTexture(parrots, 144, 33, WHITE)
    DrawText("Use the magnifying glass to find hidden bunnies!", 154, 6, 20, BLACK)

    BeginTextureMode(magnifiedWorld) do
      ClearBackground(RAYWHITE)

      BeginMode2D(camera) do
        # Draw the same things in the magnified world as were in the normal version
        DrawTexture(parrots, 144, 33, WHITE)
        DrawText("Use the magnifying glass to find hidden bunnies!", 154, 6, 20, BLACK)

        # Draw bunnies only in the magnified world.
        # BLEND_MULTIPLIED lets them take on the color of the image below them.
        BeginBlendMode(BLEND_MULTIPLIED) do
          DrawTexture(bunny, 250, 350, WHITE)
          DrawTexture(bunny, 500, 100, WHITE)
          DrawTexture(bunny, 420, 300, WHITE)
          DrawTexture(bunny, 650, 10, WHITE)
        end
      end

      # Mask the magnifying glass view texture to a circle
      # To make the mask affect only alpha, a CUSTOM blend mode is used with SEPARATE color/alpha functions
      BeginBlendMode(BLEND_CUSTOM_SEPARATE) do
        # C: Color, A: Alpha, s: source (texture to draw), d: destination (texture drawn to)
        #   glSrcRGB: RL_ZERO      - Cs * 0 = 0  - discard source rgb because we don't want to draw our texture's colors at all
        #   glDstRGB: RL_ONE       - Cd * 1 = Cd - use destination colors unmodified
        #   glSrcAlpha: RL_ONE     - As * 1 = As - use source alpha unmodified
        #   glDstAlpha: RL_ZERO    - Ad * 0 = 0  - discard destination alpha
        #   glEqRGB: RL_FUNC_ADD   - Cs(0) + Cd = Cd - destination color is unmodified
        #   glEqAlpha: RL_FUNC_ADD - As + Ad(0) = As - destination alpha is set to source alpha
        rlSetBlendFactorsSeparate(RL_ZERO, RL_ONE, RL_ONE, RL_ZERO, RL_FUNC_ADD, RL_FUNC_ADD)
        DrawTexture(mask, 0, 0, WHITE)
      end
    end

    # Draw magnifiedWorld to screen, centered on cursor
    DrawTextureRec(magnifiedWorld.texture, Rectangle.new(0, 0, 256, -256), Vector2.new(mPos.x - 128, mPos.y - 128), WHITE)

    # Draw the outer ring of the magnifying glass
    DrawRing(mPos, 126, 130, 0, 360, 64, BLACK)

    # Draw floating specular highlight on the glass
    rx = mPos.x / 800
    ry = mPos.y / 800
    DrawCircle((mPos.x - 64*rx).to_i - 32, (mPos.y - 64*ry).to_i - 32, 4, ColorAlpha(WHITE, 0.5))

  end
end

UnloadTexture(parrots)
UnloadTexture(bunny)
UnloadTexture(mask)
UnloadRenderTexture(magnifiedWorld)

CloseWindow()
