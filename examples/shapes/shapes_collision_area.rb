#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - collision area")

# Box A: Moving box
boxA = Rectangle.new( 10, GetScreenHeight()/2.0 - 50, 200, 100 )
boxASpeedX = 4

# Box B: Mouse moved box
boxB = Rectangle.new( GetScreenWidth()/2.0 - 30, GetScreenHeight()/2.0 - 30, 60, 60 )

boxCollision = Rectangle.new  # Collision rectangle

screenUpperLimit = 40     # Top menu limits

pause = false             # Movement pause
collision = false         # Collision detection


SetTargetFPS(60)

until WindowShouldClose()
  # Move box if not paused
  boxA.x += boxASpeedX unless pause

  # Bounce box on x screen limits
  boxASpeedX *= -1 if ((boxA.x + boxA.width) >= GetScreenWidth()) || (boxA.x <= 0)

  # Update player-controlled-box (box02)
  boxB.x = GetMouseX() - boxB.width/2
  boxB.y = GetMouseY() - boxB.height/2

  # Make sure Box B does not go out of move area limits
  if (boxB.x + boxB.width) >= GetScreenWidth()
    boxB.x = GetScreenWidth() - boxB.width
  elsif boxB.x <= 0
    boxB.x = 0
  end

  if (boxB.y + boxB.height) >= GetScreenHeight()
    boxB.y = GetScreenHeight() - boxB.height
  elsif boxB.y <= screenUpperLimit
    boxB.y = screenUpperLimit
  end

  # Check boxes collision
  collision = CheckCollisionRecs(boxA, boxB)

  # Get collision rectangle (only on collision)
  boxCollision = GetCollisionRec(boxA, boxB) if collision

  # Pause Box A movement
  pause = !pause if IsKeyPressed(KEY_SPACE)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawRectangle(0, 0, screenWidth, screenUpperLimit, collision ? RED : BLACK)

    DrawRectangleRec(boxA, GOLD)
    DrawRectangleRec(boxB, BLUE)

    if collision
      # Draw collision area
      DrawRectangleRec(boxCollision, LIME)

      # Draw collision message
      DrawText("COLLISION!", GetScreenWidth()/2 - MeasureText("COLLISION!", 20)/2, screenUpperLimit/2 - 10, 20, BLACK)

      # Draw collision area
      DrawText("Collision Area: %i" % (boxCollision.width * boxCollision.height), GetScreenWidth()/2 - 100, screenUpperLimit + 10, 20, BLACK)
    end

    # Draw help instructions
    DrawText("Press SPACE to PAUSE/RESUME", 20, screenHeight - 35, 20, LIGHTGRAY)

    DrawFPS(10, 10)
  end
end

CloseWindow()
