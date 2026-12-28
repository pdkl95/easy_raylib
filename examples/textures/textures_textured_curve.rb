#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_VSYNC_HINT | FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [textures] example - textured curve")

# Load the road texture
texRoad = LoadTexture(File.join(RESOURCES_DIR, "road.png"))
SetTextureFilter(texRoad, TEXTURE_FILTER_BILINEAR)

# Setup the curve
curveStartPosition = Vector2.new( 80, 100 )
curveStartPositionTangent = Vector2.new( 100, 300 )

curveEndPosition = Vector2.new( 700, 350 )
curveEndPositionTangent = Vector2.new( 600, 100 )

curveSelectionPoint = nil

curveWidth = 50
curveSegments = 24

showCurve = false

SetTargetFPS(60)

current = Vector2.new
delta   = Vector2.new
normal  = Vector2.new

until WindowShouldClose()
  # Curve config options
  showCurve = !showCurve if IsKeyPressed(KEY_SPACE)
  curveWidth += 2 if IsKeyPressed(KEY_EQUAL)
  curveWidth -= 2 if IsKeyPressed(KEY_MINUS)
  curveWidth = 2 if curveWidth < 2

  # Update segments
  curveSegments -= 2 if IsKeyPressed(KEY_LEFT)
  curveSegments += 2 if IsKeyPressed(KEY_RIGHT)

  curveSegments = 2 if curveSegments < 2

  # Update curve logic
  # If the mouse is not down, we are not editing the curve so clear the selection
  curveSelectedPoint = nil if !IsMouseButtonDown(MOUSE_LEFT_BUTTON)

  # If a point was selected, move it
  if curveSelectedPoint
    case curveSelectedPoint
    when 0 then curveStartPosition        += GetMouseDelta()
    when 1 then curveStartPositionTangent += GetMouseDelta()
    when 2 then curveEndPosition          += GetMouseDelta()
    when 3 then curveEndPositionTangent   += GetMouseDelta()
    end
  end

  # The mouse is down, and nothing was selected, so see if anything was picked
  mouse = GetMousePosition()

  unless curveSelectedPoint
    if CheckCollisionPointCircle(mouse, curveStartPosition, 6)
      curveSelectedPoint = 0
    elsif CheckCollisionPointCircle(mouse, curveStartPositionTangent, 6)
      curveSelectedPoint = 1
    elsif CheckCollisionPointCircle(mouse, curveEndPosition, 6)
      curveSelectedPoint = 2
    elsif CheckCollisionPointCircle(mouse, curveEndPositionTangent, 6)
      curveSelectedPoint = 3
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    #@@ BEGIN: DrawTexturedCurve()
    step = 1.0 / curveSegments

    previous = curveStartPosition.dup
    previousTangent = Vector2.new
    previousV = 0.0

    # We can't compute a tangent for the first point, so we need to reuse the tangent from the first segment
    tangentSet = false

    t = 0.0

    (1..curveSegments).each do |i|
      t = step * i.to_f

      a = (1.0 - t) ** 3
      b = 3.0 * ((1.0 - t) ** 2) * t
      c = 3.0 * (1.0 - t) * (t ** 2)
      d = (t ** 3)

      # Compute the endpoint for this segment
      #current.y = a*curveStartPosition.y + b*curveStartPositionTangent.y + c*curveEndPositionTangent.y + d*curveEndPosition.y
      #current.x = a*curveStartPosition.x + b*curveStartPositionTangent.x + c*curveEndPositionTangent.x + d*curveEndPosition.x
      current.copy( curveStartPosition*a + curveStartPositionTangent*b + curveEndPositionTangent*c + curveEndPosition*d )

      # vector from previous to current
      #Vector2 delta = { current.x - previous.x, current.y - previous.y }
      delta.set( current.x - previous.x, current.y - previous.y )

      # The right hand normal to the delta vector
      #normal.copy Vector2Normalize(Vector2.new( -delta.y, delta.x ))
      #normal.copy delta.rotateCCW90.normalize
      normal.copy delta                # <-- This method doesn't alloc new objects
      normal.rotateCCW90!.normalize!   # <--

      # The v texture coordinate of the segment (add up the length of all the segments so far)
      v = previousV + delta.length / (texRoad.height * 2).to_f

      # Make sure the start point has a normal
      unless tangentSet
        previousTangent.copy normal
        tangentSet = true
      end

      # Extend out the normals from the previous and current points to get the quad for this segment
      #prevPosNormal = Vector2Add(previous, Vector2Scale(previousTangent, curveWidth))
      prevPosNormal = previous + previousTangent.scale(curveWidth)

      #prevNegNormal = Vector2Add(previous, Vector2Scale(previousTangent, -curveWidth))
      prevNegNormal = previous + previousTangent.scale(-curveWidth)

      #currentPosNormal = Vector2Add(current, Vector2Scale(normal, curveWidth))
      currentPosNormal = current + normal.scale(curveWidth)
      #currentNegNormal = Vector2Add(current, Vector2Scale(normal, -curveWidth))
      currentNegNormal = current + normal.scale(-curveWidth)

      # Draw the segment as a quad
      rlSetTexture(texRoad.id)
      rlBegin(RL_QUADS) do
        rlColor4ub(255,255,255,255)
        rlNormal3f(0.0, 0.0, 1.0)

        rlTexCoord2f(0, previousV)
        rlVertex2f(prevNegNormal.x, prevNegNormal.y)

        rlTexCoord2f(1, previousV)
        rlVertex2f(prevPosNormal.x, prevPosNormal.y)

        rlTexCoord2f(1, v)
        rlVertex2f(currentPosNormal.x, currentPosNormal.y)

        rlTexCoord2f(0, v)
        rlVertex2f(currentNegNormal.x, currentNegNormal.y)
      end

      # The current step is the start of the next step
      previous.copy current
      previousTangent.copy normal
      previousV = v
    end
    ### END: DrawTexturedCurve()

    # Draw spline for reference
    if showCurve
      DrawSplineSegmentBezierCubic(curveStartPosition, curveEndPosition, curveStartPositionTangent, curveEndPositionTangent, 2, BLUE)
    end

    # Draw the various control points and highlight where the mouse is
    DrawLineV(curveStartPosition, curveStartPositionTangent, SKYBLUE)
    DrawLineV(curveStartPositionTangent, curveEndPositionTangent, Fade(LIGHTGRAY, 0.4))
    DrawLineV(curveEndPosition, curveEndPositionTangent, PURPLE)

    if CheckCollisionPointCircle(mouse, curveStartPosition, 6)
      DrawCircleV(curveStartPosition, 7, YELLOW)
    end
    DrawCircleV(curveStartPosition, 5, RED)

    if CheckCollisionPointCircle(mouse, curveStartPositionTangent, 6)
      DrawCircleV(curveStartPositionTangent, 7, YELLOW)
    end
    DrawCircleV(curveStartPositionTangent, 5, MAROON)

    if CheckCollisionPointCircle(mouse, curveEndPosition, 6)
      DrawCircleV(curveEndPosition, 7, YELLOW)
    end
    DrawCircleV(curveEndPosition, 5, GREEN)

    if CheckCollisionPointCircle(mouse, curveEndPositionTangent, 6)
      DrawCircleV(curveEndPositionTangent, 7, YELLOW)
    end
    DrawCircleV(curveEndPositionTangent, 5, DARKGREEN)

    # Draw usage info
    DrawText("Drag points to move curve, press SPACE to show/hide base curve", 10, 10, 10, DARKGRAY)
    DrawText("Curve width: %2.0f (Use + and - to adjust)" % curveWidth, 10, 30, 10, DARKGRAY)
    DrawText("Curve segments: %d (Use LEFT and RIGHT to adjust)" % curveSegments, 10, 50, 10, DARKGRAY)
  end
end

UnloadTexture(texRoad)

CloseWindow()
