#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

#MAX_BULLETS = 500000
MAX_BULLETS = 5000

class Bullet
  attr_reader :position, :acceleration, :color
  attr_accessor :disabled

  def initialize
    @position = Vector2.zero
    @acceleration = Vector2.zero
    @disabled = false
    @color = Color.new
  end
end

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - bullet hell")

bullets = Array.new(MAX_BULLETS) { Bullet.new }

bulletCount = 0
bulletDisabledCount = 0
bulletRadius = 10
bulletSpeed = 3.0
bulletRows = 6
bulletColor = [ RED, BLUE ]

baseDirection = 0
angleIncrement = 5
spawnCooldown = 2;
spawnCooldownTimer = spawnCooldown

magicCircleRotation = 0

bulletTexture = LoadRenderTexture(24, 24)

BeginTextureMode(bulletTexture) do
    DrawCircle(12, 12, bulletRadius, WHITE)
    DrawCircleLines(12, 12, bulletRadius, BLACK)
end

drawInPerformanceMode = true

ui_rect_color = Color.new(0, 0, 0, 200)

screen_center = Vector2.new( screenWidth/2, screenHeight/2 )
magic_circle_rec = Rectangle.new( screenWidth/2, screenHeight/2, 120, 120 )
vec_60_60 = Vector2.new( 60, 60 )

SetTargetFPS(60)

until WindowShouldClose()

  if bulletCount >= MAX_BULLETS
    bulletCount = 0
    bulletDisabledCount = 0
  end

  spawnCooldownTimer -= 1
  if spawnCooldownTimer < 0
    spawnCooldownTimer = spawnCooldown

    degreesPerRow = 360.0/bulletRows
    0.upto(bulletRows) do |row|
      if bulletCount < MAX_BULLETS
        bullets[bulletCount].position.copy(screen_center)
        bullets[bulletCount].disabled = false
        bullets[bulletCount].color.copy(bulletColor[row%2])

        bulletDirection = baseDirection + (degreesPerRow * row)

        bullets[bulletCount].acceleration.set(
          bulletSpeed * Math.cos( bulletDirection * DEG2RAD ),
          bulletSpeed * Math.sin( bulletDirection * DEG2RAD )
        )

        bulletCount += 1
      end
    end

    baseDirection += angleIncrement
  end

  0.upto(bulletCount) do |i|
    unless bullets[i].disabled
       bullets[i].position.x += bullets[i].acceleration.x
       bullets[i].position.y += bullets[i].acceleration.y

       if ((bullets[i].position.x < -bulletRadius*2) ||
           (bullets[i].position.x > screenWidth + bulletRadius*2) ||
           (bullets[i].position.y < -bulletRadius*2) ||
           (bullets[i].position.y > screenHeight + bulletRadius*2))
         bullets[i].disabled = true
         bulletDisabledCount += 1
       end
    end
  end

  if (IsKeyPressed(KEY_RIGHT) || IsKeyPressed(KEY_D)) && (bulletRows < 359)
    bulletRows += 1
  end

  if (IsKeyPressed(KEY_LEFT) || IsKeyPressed(KEY_A)) && (bulletRows > 1)
    bulletRows -= 1
  end

  if IsKeyPressed(KEY_UP) || IsKeyPressed(KEY_W)
    bulletSpeed += 0.25
  end

  if (IsKeyPressed(KEY_DOWN) || IsKeyPressed(KEY_S)) && (bulletSpeed > 0.50)
    bulletSpeed -= 0.25
  end

  if IsKeyPressed(KEY_Z) && (spawnCooldown > 1)
    spawnCooldown -= 1
  end

  if IsKeyPressed(KEY_X)
    spawnCooldown += 1
  end

  if IsKeyPressed(KEY_ENTER)
    drawInPerformanceMode = !drawInPerformanceMode
  end

  if IsKeyDown(KEY_SPACE)
    angleIncrement += 1
    angleIncrement = angleIncrement % 360
  end

  if IsKeyPressed(KEY_C)
    bulletCount = 0
    bulletDisabledCount = 0
  end
  

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    magicCircleRotation += 1

    DrawRectanglePro(magic_circle_rec, vec_60_60, magicCircleRotation,      PURPLE)
    DrawRectanglePro(magic_circle_rec, vec_60_60, magicCircleRotation + 45, PURPLE)
    DrawCircleLines(screenWidth/2, screenHeight/2, 70, BLACK)
    DrawCircleLines(screenWidth/2, screenHeight/2, 50, BLACK)
    DrawCircleLines(screenWidth/2, screenHeight/2, 30, BLACK)

    if drawInPerformanceMode
      bullets.each.with_index do |bullet,i|
        break if i >= bulletCount
        next if bullet.disabled

        DrawTexture(bulletTexture.texture,
                    bullet.position.x - bulletTexture.texture.width  * 0.5,
                    bullet.position.y - bulletTexture.texture.height * 0.5,
                    bullet.color)
      end
    else
      bullets.each.with_index do |bullet,i|
        break if i >= bulletCount
        next if bullet.disabled

        DrawCircleV(bullet.position, bulletRadius, bullet.color)
        DrawCircleLinesV(bullet.position, bulletRadius, BLACK)
      end
    end
  
    DrawRectangle(10, 10, 280, 150, ui_rect_color)
    DrawText("Controls:", 20, 20, 10, LIGHTGRAY)
    DrawText("- Right/Left or A/D: Change rows number", 40, 40, 10, LIGHTGRAY)
    DrawText("- Up/Down or W/S: Change bullet speed", 40, 60, 10, LIGHTGRAY)
    DrawText("- Z or X: Change spawn cooldown", 40, 80, 10, LIGHTGRAY)
    DrawText("- Space (Hold): Change the angle increment", 40, 100, 10, LIGHTGRAY)
    DrawText("- Enter: Switch draw method (Performance)", 40, 120, 10, LIGHTGRAY)
    DrawText("- C: Clear bullets", 40, 140, 10, LIGHTGRAY)

    DrawRectangle(610, 10, 170, 30, ui_rect_color)
    if drawInPerformanceMode
      DrawText("Draw method: DrawTexture(*)", 620, 20, 10, GREEN)
    else
      DrawText("Draw method: DrawCircle(*)", 620, 20, 10, RED)
    end

    DrawRectangle(135, 410, 530, 30, ui_rect_color)
    DrawText(("[ FPS: %d, Bullets: %d, Rows: %d, Bullet speed: %.2f, " +
              "Angle increment per frame: %d, Cooldown: %.0f ]") %
             [ GetFPS(), bulletCount - bulletDisabledCount,
               bulletRows, bulletSpeed,
               angleIncrement, spawnCooldown ],
             155, 420, 10, GREEN)

  end
end

UnloadRenderTexture(bulletTexture)

CloseWindow()

