#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_SPLINE_POINTS = 32

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - spline drawing")

SPLINE_TYPES = [
  :linear,
  :basis,
  :catmullrom,
  :bezier
].map.with_index do |name,i|
  self.class.const_set("SPLINE_#{name.to_s.upcase}", i)  
  [ name, i ]
end.to_h

class ControlPoint
  attr_reader :pstart, :pend
  def initialize
    @pstart = Vector2.new
    @pend   = Vector2.new
  end
end

points = Array.new(MAX_SPLINE_POINTS) { Vector2.zero }

[ [  50.0, 400.0 ],
  [ 160.0, 220.0 ],
  [ 340.0, 380.0 ],
  [ 520.0,  60.0 ],
  [ 710.0, 260.0 ]
].each.with_index do |p,i|
  points[i].set *p
end

# Array required for spline bezier-cubic,
# including control points interleaved with start-end segment points
pointsInterleaved = Array.new(3 * (MAX_SPLINE_POINTS - 1) + 1) { Vector2.zero }

pointCount = 5
selectedPoint = -1
focusedPoint = -1
selectedControlPoint = nil
focusedControlPoint = nil

# Cubic Bezier control points initialization
control = Array.new(MAX_SPLINE_POINTS - 1) { ControlPoint.new }
(pointCount - 1).times do |i|
  control[i].pstart.set( points[i    ].x + 50, points[i    ].y )
  control[i].pend.set(   points[i + 1].x - 50, points[i + 1].y )
end

# Spline config variables
splineThickness = 8.0.to_mut
splineTypeActive = SPLINE_LINEAR.dup.to_mut
splineTypeEditMode = false
splineHelpersActive = true.to_mut

SetTargetFPS(60)

slider_label_rec   = Rectangle.new( 12, 62, 140, 24 )
slider_rec         = Rectangle.new( 12, 60 + 24, 140, 16 )
checkbox_rec       = Rectangle.new( 12, 110, 20, 20 )
dropdown_label_rec = Rectangle.new( 12, 10, 140, 24 )
dropdown_rec       = Rectangle.new( 12, 8 + 24, 140, 28 )

until WindowShouldClose()
  # Spline points creation logic (at the end of spline)
  if IsMouseButtonPressed(MOUSE_RIGHT_BUTTON) && (pointCount < MAX_SPLINE_POINTS)
    points[pointCount].copy GetMousePosition()
    i = pointCount - 1
    control[i].pstart.set( points[i    ].x + 50, points[i    ].y )
    control[i].pend.set(   points[i + 1].x - 50, points[i + 1].y )
    pointCount += 1
  end

  # Spline point focus and selection logic
  if (selectedPoint == -1) && ((splineTypeActive != SPLINE_BEZIER) || (selectedControlPoint == nil))
    focusedPoint = -1

    pointCount.times do |i|
      if CheckCollisionPointCircle(GetMousePosition(), points[i], 8.0)
        focusedPoint = i
        break
      end
    end

    if IsMouseButtonPressed(MOUSE_LEFT_BUTTON)
      selectedPoint = focusedPoint
    end
  end

  # Spline point movement logic
  if selectedPoint >= 0
    points[selectedPoint].copy GetMousePosition()

    if IsMouseButtonReleased(MOUSE_LEFT_BUTTON)
      selectedPoint = -1
    end
  end

  # Cubic Bezier spline control points logic
  if (splineTypeActive == SPLINE_BEZIER) && (focusedPoint == -1)
    # Spline control point focus and selection logic
    if selectedControlPoint == nil
      focusedControlPoint = nil

      (pointCount - 1).times do |i|
        if CheckCollisionPointCircle(GetMousePosition(), control[i].pstart, 6.0)
          focusedControlPoint = control[i].pstart
          break
        elsif CheckCollisionPointCircle(GetMousePosition(), control[i].pend, 6.0)
          focusedControlPoint = control[i].pend
          break
        end
      end

      if IsMouseButtonPressed(MOUSE_LEFT_BUTTON)
        selectedControlPoint = focusedControlPoint
      end
    end

    # Spline control point movement logic
    if selectedControlPoint != nil
      selectedControlPoint.copy GetMousePosition()
      if IsMouseButtonReleased(MOUSE_LEFT_BUTTON)
        selectedControlPoint = nil
      end
    end
  end

  # Spline selection logic
  if IsKeyPressed(KEY_ONE)
    splineTypeActive = 0.to_mut
  elsif IsKeyPressed(KEY_TWO)
    splineTypeActive = 1.to_mut
  elsif IsKeyPressed(KEY_THREE)
    splineTypeActive = 2.to_mut
  elsif IsKeyPressed(KEY_FOUR)
    splineTypeActive = 3.to_mut
  end

  # Clear selection when changing to a spline without control points
  if IsKeyPressed(KEY_ONE) || IsKeyPressed(KEY_TWO) || IsKeyPressed(KEY_THREE)
    selectedControlPoint = nil
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    case splineTypeActive
    when SPLINE_LINEAR
      # Draw spline: linear
      DrawSplineLinear(points, pointCount, splineThickness, RED)

    when SPLINE_BASIS
      # Draw spline: basis
      DrawSplineBasis(points, pointCount, splineThickness, RED)  # Provide connected points array

      # (pointCount - 3).times do |i|
      #   # Drawing individual segments, not considering thickness connection compensation
      #   DrawSplineSegmentBasis(points[i], points[i + 1], points[i + 2], points[i + 3], splineThickness, MAROON)
      # end

    when SPLINE_CATMULLROM
      # Draw spline: catmull-rom
      DrawSplineCatmullRom(points, pointCount, splineThickness, RED)  # Provide connected points array

      # (pointCount - 3).times do |i|
      #   # Drawing individual segments, not considering thickness connection compensation
      #   DrawSplineSegmentCatmullRom(points[i], points[i + 1], points[i + 2], points[i + 3], splineThickness, MAROON)
      # end

    when SPLINE_BEZIER
      # NOTE: Cubic-bezier spline requires the 2 control points of each segnment to be
      # provided interleaved with the start and end point of every segment
      (pointCount - 1).times do |i|
        pointsInterleaved[3*i    ].copy points[i]
        pointsInterleaved[3*i + 1].copy control[i].pstart
        pointsInterleaved[3*i + 2].copy control[i].pend
      end

      pointsInterleaved[3 * (pointCount - 1)].copy points[pointCount - 1]

      # Draw spline: cubic-bezier (with control points)
      DrawSplineBezierCubic(pointsInterleaved, 3 * (pointCount - 1) + 1, splineThickness, RED)

      # i = 0
      # while i < 3*(pointCount - 1)
      #   # Drawing individual segments, not considering thickness connection compensation
      #   DrawSplineSegmentBezierCubic(pointsInterleaved[i],
      #                                pointsInterleaved[i + 1],
      #                                pointsInterleaved[i + 2],
      #                                pointsInterleaved[i + 3],
      #                                splineThickness,
      #                                MAROON)
      #   i += 3
      # end

      # Draw spline control points
      (pointCount - 1).times do |i|
        # Every cubic bezier point have two control points
        DrawCircleV(control[i].pstart, 6, GOLD)
        DrawCircleV(control[i].pend, 6, GOLD)
        if focusedControlPoint == control[i].pstart
          DrawCircleV(control[i].pstart, 8, GREEN)
        elsif focusedControlPoint == control[i].pend
          DrawCircleV(control[i].pend, 8, GREEN)
        end
        DrawLineEx(points[i], control[i].pstart, 1.0, LIGHTGRAY)
        DrawLineEx(points[i + 1], control[i].pend, 1.0, LIGHTGRAY)

        # Draw spline control lines
        DrawLineV(points[i], control[i].pstart, GRAY)
        #DrawLineV(control[i].pstart, control[i].pend, LIGHTGRAY)
        DrawLineV(control[i].pend, points[i + 1], GRAY)
      end
    end

    if splineHelpersActive.to_bool
      # Draw spline point helpers
      pointCount.times do |i|
        DrawCircleLinesV(points[i], (focusedPoint == i) ? 12.0 : 8.0, (focusedPoint == i) ? BLUE: DARKBLUE)
        if ((splineTypeActive != SPLINE_LINEAR) &&
            (splineTypeActive != SPLINE_BEZIER) &&
            (i < pointCount - 1))
          DrawLineV(points[i], points[i + 1], GRAY)
        end

        DrawText("[%.0f, %.0f]" % [points[i].x, points[i].y], points[i].x.to_i, points[i].y.to_i + 10, 10, BLACK)
      end
    end

    # Check all possible UI states that require controls lock
    if splineTypeEditMode || (selectedPoint != -1) || (selectedControlPoint != nil)
      GuiLock()
    end

    # Draw spline config
    GuiLabel(slider_label_rec, "Spline thickness: %i" % splineThickness.to_i)
    GuiSliderBar(slider_rec, nil, nil, splineThickness, 1.0, 40.0)

    GuiCheckBox(checkbox_rec, "Show point helpers", splineHelpersActive)

    if splineTypeEditMode
      GuiUnlock()
    end

    GuiLabel(dropdown_label_rec, "Spline type:")
    if GuiDropdownBox(dropdown_rec, "LINEAR;BSPLINE;CATMULLROM;BEZIER", splineTypeActive, splineTypeEditMode)
      splineTypeEditMode = !splineTypeEditMode
    end

    GuiUnlock()
  end
end

CloseWindow()
