#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

STAR_COUNT = 420

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - starfield effect")

bgColor = ColorLerp(DARKBLUE, BLACK, 0.69)

speed = 10.0/9.0

drawLines = true

stars               = Array.new(STAR_COUNT) { Vector3.zero }
starsScreenPosition = Array.new(STAR_COUNT) { Vector2.zero }

stars.each do |star|
  star.x = GetRandomValue(-screenWidth / 2.0, screenWidth / 2.0)
  star.y = GetRandomValue(-screenHeight / 2.0, screenHeight / 2.0)
  star.z = 1.0
end

SetTargetFPS(60)

startPos = Vector2.new

while !WindowShouldClose()
  mouseMove = GetMouseWheelMove()

  if mouseMove.to_i != 0
    speed += 2.0 * mouseMove / 9.0
  end

  speed = 0.1 if speed < 0.0
  speed = 2.0 if speed > 2.0

  drawLines = !drawLines if IsKeyPressed(KEY_SPACE)

  dt = GetFrameTime()

  stars.each.with_index do |star,i|
    star.z -= dt * speed

    starsScreenPosition[i].x = (star.x / star.z) + screenWidth * 0.5
    starsScreenPosition[i].y = (star.y / star.z) + screenHeight * 0.5

    if ((star.z < 0.0) ||
        (starsScreenPosition[i].x < 0.0) ||
        (starsScreenPosition[i].y < 0.0) ||
        (starsScreenPosition[i].x > screenWidth) ||
        (starsScreenPosition[i].y > screenHeight))

      star.x = GetRandomValue(-screenWidth / 2.0, screenWidth / 2.0)
      star.y = GetRandomValue(-screenHeight / 2.0, screenHeight / 2.0)
      star.z = 1.0
    end
  end

  BeginDrawing() do
    ClearBackground(bgColor)

    stars.each.with_index do |star,i|
      if drawLines
        t = Clamp(star.z + 1.0/32.0, 0.0, 1.0)

        if (t - star.z) > 1e-3
          startPos.set(
            screenWidth  * 0.5 + star.x / t,
            screenHeight * 0.5 + star.y / t
          )

          DrawLineV(startPos, starsScreenPosition[i], RAYWHITE)
        end

      else
        radius = Lerp(star.z, 1.0, 5.0)

        DrawCircleV(starsScreenPosition[i], radius, RAYWHITE)
      end
    end

    DrawText("[MOUSE WHEEL] Current Speed: %.0f" % [9.0*speed/2.0], 10, 40, 20, RAYWHITE);
    DrawText("[SPACE] Current draw mode: %s" % [drawLines ? "Lines" : "Circles"], 10, 70, 20, RAYWHITE);

    DrawFPS(10, 10);
  end
end

CloseWindow()
