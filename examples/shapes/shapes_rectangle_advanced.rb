#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

# Draw rectangle with rounded edges and horizontal gradient, with options to choose side of roundness
# NOTE: Adapted from both 'DrawRectangleRounded()' and 'DrawRectangleGradientH()' raylib [rshapes] implementations
def drawRectangleRoundedGradientH(rec, roundnessLeft, roundnessRight, segments, left, right)
  # Neither side is rounded
  if (roundnessLeft <= 0.0 && roundnessRight <= 0.0) || (rec.width < 1) || (rec.height < 1 )
    DrawRectangleGradientEx(rec, left, left, right, right)
    return
  end

  roundnessLeft  = 1.0 if roundnessLeft  >= 1.0
  roundnessRight = 1.0 if roundnessRight >= 1.0

  # Calculate corner radius both from right and left
  recSize = rec.width > rec.height ? rec.height : rec.width
  radiusLeft  = (recSize * roundnessLeft ) / 2
  radiusRight = (recSize * roundnessRight) / 2

  radiusLeft  = 0.0 if radiusLeft  <= 0.0
  radiusRight = 0.0 if radiusRight <= 0.0

  return if radiusRight <= 0.0 && radiusLeft <= 0.0

  stepLength = 90.0 / segments.to_f

  # Diagram Copied here for reference, original at 'DrawRectangleRounded()' source code
  #
  #       P0____________________P1
  #       /|                    |\
  #      /1|          2         |3\
  #  P7 /__|____________________|__\ P2
  #    |   |P8                P9|   |
  #    | 8 |          9         | 4 |
  #    | __|____________________|__ |
  #  P6 \  |P11              P10|  / P3
  #      \7|          6         |5/
  #       \|____________________|/
  #       P5                    P4

  # Coordinates of the 12 points also apdated from `DrawRectangleRounded`
  point = [
    # PO, P1, P2
    Vector2.new(rec.x + radiusLeft, rec.y),
    Vector2.new((rec.x + rec.width) - radiusRight, rec.y),
    Vector2.new(rec.x + rec.width, rec.y + radiusRight),

    # P3, P4
    Vector2.new(rec.x + rec.width, (rec.y + rec.height) - radiusRight),
    Vector2.new((rec.x + rec.width) - radiusRight, rec.y + rec.height),

    # P5, P6, P7
    Vector2.new(rec.x + radiusLeft, rec.y + rec.height),
    Vector2.new(rec.x, (rec.y + rec.height) - radiusLeft),
    Vector2.new(rec.x, rec.y + radiusLeft),

    # P8, P9
    Vector2.new(rec.x + radiusLeft, rec.y + radiusLeft),
    Vector2.new((rec.x + rec.width) - radiusRight, rec.y + radiusRight),

    # P10, P11
    Vector2.new((rec.x + rec.width) - radiusRight, (rec.y + rec.height) - radiusRight),
    Vector2.new(rec.x + radiusLeft, (rec.y + rec.height) - radiusLeft)
  ]

  centers = [ point[8], point[9], point[10], point[11] ]
  angles  = [ 180.0, 270.0, 0.0, 90.0 ]

  if Raylib::Config::SUPPORT_QUADS_DRAW_MODE
    texShapes = GetShapesTexture()
    rlSetTexture(texShapes.id)
    shapeRect = GetShapesTextureRectangle()

    rlBegin(RL_QUADS) do
      # Draw all the 4 corners: [1] Upper Left Corner, [3] Upper Right Corner, [5] Lower Right Corner, [7] Lower Left Corner
      4.times do |k|
        color = Color.new
        radius = 0.0
        if k == 0   # [1] Upper Left Corner
          color = left
          radius = radiusLeft
        end
        if k == 1   # [3] Upper Right Corner
          color = right
          radius = radiusRight
        end
        if k == 2   # [5] Lower Right Corner
          color = right
          radius = radiusRight
        end
        if k == 3   # [7] Lower Left Corner
          color = left
          radius = radiusLeft
        end
        angle = angles[k]
        center = centers[k]

        (segments/2).times do |i|
          rlColor4ub(color.r, color.g, color.b, color.a)
          rlTexCoord2f(shapeRect.x / texShapes.width, shapeRect.y / texShapes.height)
          rlVertex2f(center.x, center.y)

          rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, shapeRect.y / texShapes.height)
          rlVertex2f(center.x + Math.cos(DEG2RAD * (angle + stepLength * 2)) * radius, center.y + Math.sin(DEG2RAD * (angle + stepLength * 2)) * radius)

          rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
          rlVertex2f(center.x + Math.cos(DEG2RAD * (angle + stepLength)) * radius, center.y + Math.sin(DEG2RAD * (angle + stepLength)) * radius)

          rlTexCoord2f(shapeRect.x / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
          rlVertex2f(center.x + Math.cos(DEG2RAD * angle) * radius, center.y + Math.sin(DEG2RAD * angle) * radius)

          angle += (stepLength * 2)
        end

        # End one even segments
        if (segments % 2) != 0
          rlTexCoord2f(shapeRect.x / texShapes.width, shapeRect.y / texShapes.height)
          rlVertex2f(center.x, center.y)

          rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
          rlVertex2f(center.x + Math.cos(DEG2RAD * (angle + stepLength)) * radius, center.y + Math.sin(DEG2RAD * (angle + stepLength)) * radius)

          rlTexCoord2f(shapeRect.x / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
          rlVertex2f(center.x + Math.cos(DEG2RAD * angle) * radius, center.y + Math.sin(DEG2RAD * angle) * radius)

          rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, shapeRect.y / texShapes.height)
          rlVertex2f(center.x, center.y)
        end
      end

      # Here we use the 'Diagram' to guide ourselves to which point receives what color
      # By choosing the color correctly associated with a pointe the gradient effect
      # will naturally come from OpenGL interpolation

      # [2] Upper Rectangle
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlTexCoord2f(shapeRect.x / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[0].x, point[0].y)
      rlTexCoord2f(shapeRect.x / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[8].x, point[8].y)

      rlColor4ub(right.r, right.g, right.b, right.a)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[9].x, point[9].y)

      rlColor4ub(right.r, right.g, right.b, right.a)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[1].x, point[1].y)

      # [4] Left Rectangle
      rlColor4ub(right.r, right.g, right.b, right.a)
      rlTexCoord2f(shapeRect.x / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[2].x, point[2].y)
      rlTexCoord2f(shapeRect.x / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[9].x, point[9].y)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[10].x, point[10].y)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[3].x, point[3].y)

      # [6] Bottom Rectangle
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlTexCoord2f(shapeRect.x / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[11].x, point[11].y)
      rlTexCoord2f(shapeRect.x / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[5].x, point[5].y)

      rlColor4ub(right.r, right.g, right.b, right.a)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[4].x, point[4].y)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[10].x, point[10].y)

      # [8] left Rectangle
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlTexCoord2f(shapeRect.x / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[7].x, point[7].y)
      rlTexCoord2f(shapeRect.x / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[6].x, point[6].y)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[11].x, point[11].y)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[8].x, point[8].y)

      # [9] Middle Rectangle
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlTexCoord2f(shapeRect.x / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[8].x, point[8].y)
      rlTexCoord2f(shapeRect.x / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[11].x, point[11].y)

      rlColor4ub(right.r, right.g, right.b, right.a)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, (shapeRect.y + shapeRect.height) / texShapes.height)
      rlVertex2f(point[10].x, point[10].y)
      rlTexCoord2f((shapeRect.x + shapeRect.width) / texShapes.width, shapeRect.y / texShapes.height)
      rlVertex2f(point[9].x, point[9].y)
    end

    rlSetTexture(0)

  else  # Quads NOT supported

    # Here we use the 'Diagram' to guide ourselves to which point receives what color
    # By choosing the color correctly associated with a pointe the gradient effect
    # will naturally come from OpenGL interpolation
    # But this time instead of Quad, we think in triangles

    rlBegin(RL_TRIANGLES) do
      # Draw all of the 4 corners: [1] Upper Left Corner, [3] Upper Right Corner, [5] Lower Right Corner, [7] Lower Left Corner
      4.times do |k|
        color = Color.new
        radius = 0.0
        if k == 0   # [1] Upper Left Corner
          color = left
          radius = radiusLeft
        end
        if k == 1   # [3] Upper Right Corner
          color = right
          radius = radiusRight
        end
        if k == 2   # [5] Lower Right Corner
          color = right
          radius = radiusRight
        end
        if k == 3   # [7] Lower Left Corner
          color = left
          radius = radiusLeft
        end
        angle = angles[k]
        center = centers[k]

        segments.times do |i|
          rlColor4ub(color.r, color.g, color.b, color.a)
          rlVertex2f(center.x, center.y)
          rlVertex2f(center.x + Math.cos(DEG2RAD * (angle + stepLength)) * radius, center.y + Math.sin(DEG2RAD * (angle + stepLength)) * radius)
          rlVertex2f(center.x + Math.cos(DEG2RAD * angle) * radius, center.y + Math.sin(DEG2RAD * angle) * radius)
          angle += stepLength
        end
      end
  
      # [2] Upper Rectangle
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlVertex2f(point[0].x, point[0].y)
      rlVertex2f(point[8].x, point[8].y)
      rlColor4ub(right.r, right.g, right.b, right.a)
      rlVertex2f(point[9].x, point[9].y)
      rlVertex2f(point[1].x, point[1].y)
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlVertex2f(point[0].x, point[0].y)
      rlColor4ub(right.r, right.g, right.b, right.a)
      rlVertex2f(point[9].x, point[9].y)

      # [4] Right Rectangle
      rlColor4ub(right.r, right.g, right.b, right.a)
      rlVertex2f(point[9].x, point[9].y)
      rlVertex2f(point[10].x, point[10].y)
      rlVertex2f(point[3].x, point[3].y)
      rlVertex2f(point[2].x, point[2].y)
      rlVertex2f(point[9].x, point[9].y)
      rlVertex2f(point[3].x, point[3].y)

      # [6] Bottom Rectangle
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlVertex2f(point[11].x, point[11].y)
      rlVertex2f(point[5].x, point[5].y)
      rlColor4ub(right.r, right.g, right.b, right.a)
      rlVertex2f(point[4].x, point[4].y)
      rlVertex2f(point[10].x, point[10].y)
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlVertex2f(point[11].x, point[11].y)
      rlColor4ub(right.r, right.g, right.b, right.a)
      rlVertex2f(point[4].x, point[4].y)

      # [8] Left Rectangle
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlVertex2f(point[7].x, point[7].y)
      rlVertex2f(point[6].x, point[6].y)
      rlVertex2f(point[11].x, point[11].y)
      rlVertex2f(point[8].x, point[8].y)
      rlVertex2f(point[7].x, point[7].y)
      rlVertex2f(point[11].x, point[11].y)

      # [9] Middle Rectangle
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlVertex2f(point[8].x, point[8].y)
      rlVertex2f(point[11].x, point[11].y)
      rlColor4ub(right.r, right.g, right.b, right.a)
      rlVertex2f(point[10].x, point[10].y)
      rlVertex2f(point[9].x, point[9].y)
      rlColor4ub(left.r, left.g, left.b, left.a)
      rlVertex2f(point[8].x, point[8].y)
      rlColor4ub(right.r, right.g, right.b, right.a)
      rlVertex2f(point[10].x, point[10].y)
    end
  end
end

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - rectangle advanced")

SetTargetFPS(60)

rec = Rectangle.new

until WindowShouldClose()
  width  = GetScreenWidth()  / 2.0
  height = GetScreenHeight() / 6.0
  rec.set(
    GetScreenWidth()  / 2.0 - width / 2,
    GetScreenHeight() / 2.0 - 5 * (height / 2),
    width, height
  )

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw All Rectangles with different roundess  for each side and different gradients
    drawRectangleRoundedGradientH(rec, 0.8, 0.8, 36, BLUE, RED)

    rec.y += rec.height + 1
    drawRectangleRoundedGradientH(rec, 0.5, 1.0, 36, RED, PINK)

    rec.y += rec.height + 1
    drawRectangleRoundedGradientH(rec, 1.0, 0.5, 36, RED, BLUE)

    rec.y += rec.height + 1
    drawRectangleRoundedGradientH(rec, 0.0, 1.0, 36, BLUE, BLACK)

    rec.y += rec.height + 1
    drawRectangleRoundedGradientH(rec, 1.0, 0.0, 36, BLUE, PINK)
  end
end

CloseWindow()
