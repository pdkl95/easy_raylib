#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_WINDOW_RESIZABLE | FLAG_VSYNC_HINT)
InitWindow(screenWidth, screenHeight, "raylib [core] example - window letterbox")
SetWindowMinSize(320, 240)

gameScreenWidth  = 640
gameScreenHeight = 480

# Render texture initialization, used to hold the rendering result so we can easily resize it
target = LoadRenderTexture(gameScreenWidth, gameScreenHeight)
SetTextureFilter(target.texture, TEXTURE_FILTER_BILINEAR)  # Texture scale filter to use

Color
colors = Array.new(10) do
  Color.new(
    GetRandomValue(100, 250),
    GetRandomValue(50, 150),
    GetRandomValue(10, 100),
    255
  )
end
   
SetTargetFPS(60)

until WindowShouldClose()
  # Compute required framebuffer scaling
  scale = [ GetScreenWidth().to_f/gameScreenWidth,
            GetScreenHeight().to_f/gameScreenHeight
          ].min

  if IsKeyPressed(KEY_SPACE)
    # Recalculate random colors for the bars
    colors.each do |color|
      color.set( GetRandomValue(100, 250),
                 GetRandomValue(50, 150),
                 GetRandomValue(10, 100),
                 255 )
    end
  end

  # Update virtual mouse (clamped mouse value behind game screen)
  mouse = GetMousePosition()
  virtualMouse = Vector2.new(
    (mouse.x - (GetScreenWidth() - (gameScreenWidth*scale))*0.5)/scale,
    (mouse.y - (GetScreenHeight() - (gameScreenHeight*scale))*0.5)/scale
  )
  virtualMouse.copy Vector2Clamp(virtualMouse, Vector2.zero, Vector2.new( gameScreenWidth, gameScreenHeight ))

  # Apply the same transformation as the virtual mouse to the real mouse (i.e. to work with raygui)
  #SetMouseOffset(-(GetScreenWidth() - (gameScreenWidth*scale))*0.5, -(GetScreenHeight() - (gameScreenHeight*scale))*0.5);
  #SetMouseScale(1/scale, 1/scale)

  BeginTextureMode(target) do
    ClearBackground(RAYWHITE)

    colors.each.with_index do |color,i|
      DrawRectangle(0, (gameScreenHeight/10)*i, gameScreenWidth, gameScreenHeight/10, color)
    end

    DrawText("If executed inside a window,\nyou can resize the window,\nand see the screen scaling!", 10, 25, 20, WHITE)
    DrawText("Default Mouse: [%i , %i]" % [mouse.x, mouse.y], 350, 25, 20, GREEN)
    DrawText("Virtual Mouse: [%i , %i]" % [virtualMouse.x, virtualMouse.y], 350, 55, 20, YELLOW)
  end

  BeginDrawing() do
    ClearBackground(BLACK)     # Clear screen background

    # Draw render texture to screen, properly scaled
    DrawTexturePro(target.texture,
                   Rectangle.new( 0.0, 0.0, target.texture.width, -target.texture.height ),
                   Rectangle.new( (GetScreenWidth() - (gameScreenWidth*scale))*0.5,
                                  (GetScreenHeight() - (gameScreenHeight*scale))*0.5,
                                  gameScreenWidth*scale,
                                  gameScreenHeight*scale ),
                   Vector2.zero, 0.0, WHITE)
  end
end

UnloadRenderTexture(target)

CloseWindow()
