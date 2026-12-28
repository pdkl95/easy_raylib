###########################################################################################
#
#   Translated from "gui_curve_editor.c".
#
#   CurveEdit v1.0 - A cubic Hermite editor for making animation curves
#
#   MODULE USAGE:
#       #define GUI_CURVE_EDITOR_IMPLEMENTATION
#       #include "gui_curve_edit.h"
#
#       INIT: GuiCurveEditState state = InitCurveEdit();
#       EVALUATE: float y = EvalGuiCurve(&state, t); // 0 <= t <= 1
#       DRAW: BeginScissorMode(bounds.x,bounds.y,bounds.width,bounds.height);
#               GuiCurveEdit(&state, bounds, pointSize);
#             EndScissorMode();
#
#   NOTE: See 'Module Structures Declaration' section for more informations.
#
#   NOTE: This module uses functions of the stdlib:
#       - qsort
#
#   NOTE: Built-in interactions:
#       - Left click to move/add point or move tangents
#       - While moving a tangent, hold (left/right) SHIFT to disable tangent symetry
#       - Right click to remove a point
#
#
#   LICENSE: zlib/libpng
#
#   Copyright (c) 2023 Pierre Jaffuer (@smallcluster)
#
#   This software is provided "as-is", without any express or implied warranty. In no event
#   will the authors be held liable for any damages arising from the use of this software.
#
#   Permission is granted to anyone to use this software for any purpose, including commercial
#   applications, and to alter it and redistribute it freely, subject to the following restrictions:
#
#     1. The origin of this software must not be misrepresented; you must not claim that you
#     wrote the original software. If you use this software in a product, an acknowledgment
#     in the product documentation would be appreciated but is not required.
#
#     2. Altered source versions must be plainly marked as such, and must not be misrepresented
#     as being the original software.
#
#     3. This notice may not be removed or altered from any source distribution.
#
##############################################################################################

module GuiCurveEditor
  MAX_POINTS = 30

  class Point
    attr_reader :position, :tangents
    attr_accessor :leftLinear, :rightLinear

    def initialize
      @position = Vector2.new
      @tangents = Vector2.new

      @leftLinear = false
      @rightLinear = false
    end
  end

  class State
    attr_reader :points, :mouseOffset
    attr_accessor :selectedIndex, :numPoints, :editLeftTangent, :editRightTangent

    # renamed from :start and :end to avoid conflict with ruby keyword
    attr_accessor :start_value, :end_value

    def initialize
      @mouseOffset = Vector2.new

      @points = Array.new(MAX_POINTS) { Point.new }

      @start_value = 0.0
      @end_value = 1.0

      @selectedIndex = 0

      @editLeftTangent = false
      @editRightTangent = false

      @numPoints = 1
      @points[0].position.set 0.5, 0.5
      @points[0].tangents.set 0.0, 0.0
    end

    def active_points
      @points.slice(0, @numPoints)
    end

    def sort_points
      active_points.sort do |a,b|
        fa = a.position.x
        fb = b.position.x
        (((fa > fb) ? 1 : 0) - ((fa < fb) ? 1 : 0))
      end
    end

    def eval_at(t)
      return @start_value if @numPoints == 0

      sortedPoints = sort_points
      last_index = @numPoints - 1

      # Constants part on edges
      if t <= sortedPoints[0].position.x
        return @start_value + (@end_value - @start_value) * sortedPoints[0].position.y
      end
      if t >= sortedPoints[last_index].position.x
        return @start_value + (@end_value - @start_value) * sortedPoints[last_index].position.y
      end

      # Find curve portion
      last_index.times do |i|
        p1 = sortedPoints[i]
        p2 = sortedPoints[i+1]

        # Skip this range
        next if !((t >= p1.position.x) && (t < p2.position.x)) || (p1.position.x == p2.position.x)

        scale = p2.position.x - p1.position.x
        tt = (t - p1.position.x) / scale
        startTangent = scale * p1.tangents.y
        endTangent = scale * p2.tangents.x
        t2 = tt * tt;
        t3 = t2 * tt;

        return @start_value + (@end_value - @start_value) * ((2*t3 - 3*t2 + 1) * p1.position.y + (t3 - 2*t2 + tt) * startTangent + (3*t2 - 2*t3) * p2.position.y + (t3 - t2) * endTangent)
      end

      @start_value
    end

    def draw(bounds)
      # CONST
      #----------------------------------------------------------------------------------
      pointSize = 10.0
      fontSize = GuiGetStyle(DEFAULT, TEXT_SIZE)
      handleLength = pointSize * 2.5
      handleSize = pointSize/1.5

      innerBounds = Rectangle.new(
        bounds.x + fontSize,
        bounds.y + fontSize,
        bounds.width - 2 * fontSize,
        bounds.height - 2 * fontSize
      )
      mouse = GetMousePosition()
      mouseLocal = Vector2.new(
        (mouse.x - innerBounds.x) / innerBounds.width,
        (innerBounds.y + innerBounds.height - mouse.y) / innerBounds.height
      )
      #----------------------------------------------------------------------------------

      # UPDATE STATE
      #----------------------------------------------------------------------------------
      # Find first point under mouse (-1 if not found)
      hoveredPointIndex = -1
      @numPoints.times do |i|
        point = @points[i]
        screenPos = Vector2.new(
          point.position.x * innerBounds.width + innerBounds.x,
          innerBounds.y + innerBounds.height - point.position.y * innerBounds.height
        )
        pointRect = Rectangle.new(
          screenPos.x - pointSize * 0.5,
          screenPos.y - pointSize * 0.5,
          pointSize,
          pointSize
        )

        if CheckCollisionPointRec(mouse, pointRect)
          hoveredPointIndex = i
          break
        end
      end

      # Unselect tangents
      if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
        @editLeftTangent = false
        @editRightTangent = false
      end

      # Select a tangent if possible
      if IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && (@selectedIndex != -1) && CheckCollisionPointRec(mouse, bounds)
        point = @points[@selectedIndex]
        screenPos = Vector2.new(
          point.position.x * innerBounds.width + innerBounds.x,
          innerBounds.y + innerBounds.height - point.position.y * innerBounds.height
        )

        # Left control
        target = Vector2.new(
          (point.position.x - 1) * innerBounds.width + innerBounds.x,
          innerBounds.y + innerBounds.height - (point.position.y - point.tangents.x) * innerBounds.height
        )
        dir = Vector2.new(
          target.x - screenPos.x,
          target.y - screenPos.y
        )
        d = dir.hypot
        control = Vector2.new(
          screenPos.x + dir.x / d * handleLength,
          screenPos.y + dir.y / d * handleLength
        )
        controlRect = Rectangle.new(
          control.x - handleSize * 0.5,
          control.y - handleSize * 0.5,
          handleSize,
          handleSize
        )

        # Edit left tangent
        @editLeftTangent = true if CheckCollisionPointRec(mouse, controlRect)

        # Right control
        target = Vector2.new(
          (point.position.x + 1) * innerBounds.width + innerBounds.x,
          innerBounds.y + innerBounds.height - (point.position.y + point.tangents.y) * innerBounds.height
        )
        dir = Vector2.new(
          target.x - screenPos.x,
          target.y - screenPos.y
        )
        d = dir.hypot
        control = Vector2.new(
          screenPos.x + dir.x / d * handleLength,
          screenPos.y + dir.y / d * handleLength
        )
        controlRect = Rectangle.new(
          control.x - handleSize * 0.5,
          control.y - handleSize * 0.5,
          handleSize,
          handleSize
        )

        # Edit right tangent
        @editRightTangent = true if CheckCollisionPointRec(mouse, controlRect)
      end

      # Move tangents
      if IsMouseButtonDown(MOUSE_BUTTON_LEFT) && @editRightTangent
        # editRightTangent == true implies selectedIndex != -1
        point = @points[@selectedIndex]
        dir = Vector2.new(
          mouseLocal.x - point.position.x,
          mouseLocal.y - point.position.y
        )

        # Calculate right tangent slope
        point.tangents.y = (dir.x < 0.001) ? (dir.y / 0.001) : (dir.y / dir.x)
        point.rightLinear = false # Stop right linearization update

        # Tangents are symetric by default unless SHIFT is pressed
        if !(IsKeyDown(KEY_LEFT_SHIFT) || IsKeyDown(KEY_RIGHT_SHIFT))
          point.tangents.x = point.tangents.y
          point.leftLinear = false  # Stop left linearization update
        end

      elsif IsMouseButtonDown(MOUSE_BUTTON_LEFT) && @editLeftTangent
        # editLeftTangent == true implies selectedIndex != -1
        point = @points[@selectedIndex]
        dir = Vector2.new(
          mouseLocal.x - point.position.x,
          mouseLocal.y - point.position.y
        )

        # Calculate left tangent slope
        point.tangents.x = (dir.x > -0.001) ? (dir.y / (-0.001)) : (dir.y / dir.x)
        point.leftLinear = false  # Stop left linearization update

        # Tangents are symetric by default unless SHIFT is pressed
        if !(IsKeyDown(KEY_LEFT_SHIFT) || IsKeyDown(KEY_RIGHT_SHIFT))
          point.tangents.y = point.tangents.x
          point.rightLinear = false  # Stop right linearization update
        end
        
      elsif IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && (hoveredPointIndex != -1) && CheckCollisionPointRec(mouse, bounds)
        # Select a point
        @selectedIndex = hoveredPointIndex
        point = @points[@selectedIndex]
        @mouseOffset.set(
          point.position.x - mouseLocal.x,
          point.position.y - mouseLocal.y
        )

      elsif IsMouseButtonPressed(MOUSE_BUTTON_RIGHT) && (hoveredPointIndex != -1) && CheckCollisionPointRec(mouse, bounds) && (@numPoints > 1)
        # Remove a point (check against bounds)

        # Deselect everything
        @selectedIndex = 0  # select first point by default
        @editLeftTangent = false
        @editRightTangent = false

        # Remove point
        @numPoints -= 1
        hoveredPointIndex.upto(@numPoints - 1) do |i|
          @points[i].copy @oints[i+1]
        end

      elsif IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && CheckCollisionPointRec(mouse, innerBounds) && (@numPoints < MAX_POINTS)
        # Add a point (check against innerBounds)

        @editLeftTangent = false
        @editRightTangent = false

        # Create new point
        point = @points[@numPoints]
        point.tangents.set 0.0, 0.0
        point.position.copy(mouseLocal)
        point.leftLinear = false
        point.rightLinear = false

        @selectedIndex = @numPoints  # select new point
        @numPoints += 1

        # Point is add on mouse pos
        @mouseOffset.set 0, 0

      elsif (@selectedIndex != -1) && IsMouseButtonDown(MOUSE_BUTTON_LEFT) && CheckCollisionPointRec(mouse, bounds)
        # Move selected point
        point = @points[@selectedIndex]

        # use mouse offset on click to prevent point teleporting to mouse
        newLocalPos = Vector2.new(
          mouseLocal.x + @mouseOffset.x,
          mouseLocal.y + @mouseOffset.y
        )

        # Clamp to innerbounds
        newLocalPos.clamp! 0.0, 1.0
        point.position.copy(newLocalPos)
      end

      sortedPoints = sort_points

      # Update linear tangents
      sortedPoints.each.with_index do |point,i|
        # Left tangent
        if (i > 0) && point.leftLinear
          p2 = sortedPoints[i - 1]
          dir = Vector2.new(
            p2.position.x - point.position.x,
            p2.position.y - point.position.y
          )
          point.tangents.x = (dir.x == 0) ? 0 : (dir.y / dir.x)
        end

        # Right tangent
        if (i < (@numPoints - 1)) && point.rightLinear
          p2 = sortedPoints[i + 1]
          dir = Vector2.new(
            p2.position.x - point.position.x,
            p2.position.y - point.position.y
          )
          point.tangents.y = (dir.x == 0) ? 0 : (dir.y / dir.x)
        end
      end
      #----------------------------------------------------------------------------------

      # DRAWING
      #----------------------------------------------------------------------------------
      DrawRectangle(bounds.x, bounds.y, bounds.width, bounds.height, GetColor(GuiGetStyle(DEFAULT, BACKGROUND_COLOR)))

      # Draw grid
      # H lines
      lineColor = GetColor(GuiGetStyle(DEFAULT, BORDER_COLOR_NORMAL))
      DrawLine(bounds.x, innerBounds.y, bounds.x+bounds.width, innerBounds.y, lineColor)  # end
      DrawLine(bounds.x, innerBounds.y+innerBounds.height * 0.5, bounds.x+bounds.width, innerBounds.y+innerBounds.height * 0.5, lineColor)  # avg
      DrawLine(bounds.x, innerBounds.y+innerBounds.height, bounds.x+bounds.width, innerBounds.y+innerBounds.height, lineColor)  # start

      # V lines
      DrawLine(innerBounds.x, bounds.y, innerBounds.x, bounds.y+bounds.height, lineColor)  # 0
      DrawLine(innerBounds.x + innerBounds.width/4, bounds.y, innerBounds.x + innerBounds.width * 0.25, bounds.y + bounds.height, lineColor)  # 0.25
      DrawLine(innerBounds.x + innerBounds.width/2, bounds.y, innerBounds.x + innerBounds.width * 0.5, bounds.y + bounds.height, lineColor)  # 0.5
      DrawLine(innerBounds.x + 3*innerBounds.width/4, bounds.y, innerBounds.x + 3*innerBounds.width * 0.25, bounds.y + bounds.height, lineColor)  # 0.75
      DrawLine(innerBounds.x + innerBounds.width, bounds.y, innerBounds.x + innerBounds.width, bounds.y + bounds.height, lineColor)  # 1

      font = GuiGetFont()
      # V labels
      DrawTextEx(font, "0", Vector2.new( innerBounds.x, bounds.y + bounds.height - fontSize), fontSize, GuiGetStyle(DEFAULT, TEXT_SPACING), lineColor)
      DrawTextEx(font, "0.25", Vector2.new( innerBounds.x + innerBounds.width * 0.25, bounds.y + bounds.height - fontSize), fontSize, GuiGetStyle(DEFAULT, TEXT_SPACING), lineColor)
      DrawTextEx(font, "0.5", Vector2.new( innerBounds.x + innerBounds.width * 0.5, bounds.y + bounds.height - fontSize), fontSize, GuiGetStyle(DEFAULT, TEXT_SPACING), lineColor)
      DrawTextEx(font, "0.75", Vector2.new( innerBounds.x + 3.0 * innerBounds.width / 0.25, bounds.y + bounds.height-fontSize), fontSize, GuiGetStyle(DEFAULT, TEXT_SPACING), lineColor)
      DrawTextEx(font, "1", Vector2.new( innerBounds.x + innerBounds.width, bounds.y+bounds.height - fontSize), fontSize, GuiGetStyle(DEFAULT, TEXT_SPACING), lineColor)

      # H labels
      DrawTextEx(font, "%.2f" % @start_value, Vector2.new( innerBounds.x, innerBounds.y - fontSize + innerBounds.height), fontSize, GuiGetStyle(DEFAULT, TEXT_SPACING), lineColor)
      DrawTextEx(font, "%.2f" % (@start_value + (@end_value - @start_value) * 0.5), Vector2.new( innerBounds.x, innerBounds.y - fontSize + innerBounds.height * 0.5 ), fontSize, GuiGetStyle(DEFAULT, TEXT_SPACING), lineColor)
      DrawTextEx(font, "%.2f" % @end_value, innerBounds.position, fontSize, GuiGetStyle(DEFAULT, TEXT_SPACING), lineColor)

      # Draw contours
      if CheckCollisionPointRec(mouse, bounds)
        DrawRectangleLines(bounds.x, bounds.y, bounds.width, bounds.height, GetColor(GuiGetStyle(DEFAULT, BORDER_COLOR_FOCUSED)))
      else
        DrawRectangleLines(bounds.x, bounds.y, bounds.width, bounds.height, GetColor(GuiGetStyle(DEFAULT, BORDER_COLOR_NORMAL)))
      end

      # Draw points
      sortedPoints.each.with_index do |point,i|
        screenPos = Vector2.new(
          point.position.x * innerBounds.width + innerBounds.x,
          innerBounds.y + innerBounds.height - point.position.y * innerBounds.height
        )
        pointRect = Rectangle.new(
          screenPos.x - pointSize * 0.5,
          screenPos.y - pointSize * 0.5,
          pointSize,
          pointSize
        )

        pointColor = nil
        pointBorderColor = nil

        # Draw point
        if @points[@selectedIndex] == point
          # Draw left handle
          if i > 0
            target = Vector2.new(
              (point.position.x - 1) * innerBounds.width + innerBounds.x,
              innerBounds.y + innerBounds.height - (point.position.y - point.tangents.x) * innerBounds.height
            )
            dir = Vector2.new(
              target.x - screenPos.x,
              target.y - screenPos.y
            )
            d = dir.hypot
            control = Vector2.new(
              screenPos.x + dir.x / d * handleLength,
              screenPos.y + dir.y / d * handleLength
            )
            controlRect = Rectangle.new(
              control.x - handleSize * 0.5,
              control.y - handleSize * 0.5,
              handleSize,
              handleSize
            )

            controlColor = Color.new

            if @editLeftTangent
              controlColor.copy GetColor(GuiGetStyle(DEFAULT, BASE_COLOR_PRESSED))
            elsif CheckCollisionPointRec(mouse, controlRect)
              controlColor.copy GetColor(GuiGetStyle(DEFAULT, BASE_COLOR_FOCUSED))
            else
              controlColor.copy GetColor(GuiGetStyle(BUTTON, BASE_COLOR_NORMAL))
            end

            DrawLine(screenPos.x,screenPos.y, control.x, control.y, controlColor)
            DrawRectangle(controlRect.x, controlRect.y, controlRect.width, controlRect.height, controlColor)
            DrawRectangleLines(controlRect.x, controlRect.y, controlRect.width, controlRect.height, controlColor)
          end

          # Draw right handle
          if i < (@numPoints - 1)
            target = Vector2.new(
              (point.position.x + 1) * innerBounds.width + innerBounds.x,
              innerBounds.y + innerBounds.height - (point.position.y + point.tangents.y) * innerBounds.height
            )
            dir = Vector2.new(
              target.x - screenPos.x,
              target.y - screenPos.y
            )
            d = dir.hypot
            control = Vector2.new(
              screenPos.x + dir.x / d * handleLength,
              screenPos.y + dir.y / d * handleLength
            )
            controlRect = Rectangle.new(
              control.x - handleSize * 0.5,
              control.y - handleSize * 0.5,
              handleSize,
              handleSize
            )

            controlColor = Color.new

            if @editRightTangent
              controlColor.copy GetColor(GuiGetStyle(DEFAULT, BASE_COLOR_PRESSED))
            elsif CheckCollisionPointRec(mouse, controlRect)
              controlColor.copy GetColor(GuiGetStyle(DEFAULT, BASE_COLOR_FOCUSED))
            else
              controlColor.copy GetColor(GuiGetStyle(BUTTON, BASE_COLOR_NORMAL))
            end

            DrawLine(screenPos.x,screenPos.y, control.x, control.y, controlColor)
            DrawRectangle(controlRect.x, controlRect.y, controlRect.width, controlRect.height, controlColor)
            DrawRectangleLines(controlRect.x, controlRect.y, controlRect.width, controlRect.height, controlColor)
          end

          pointColor = GetColor(GuiGetStyle(DEFAULT, BASE_COLOR_PRESSED))
          pointBorderColor = GetColor(GuiGetStyle(DEFAULT, BORDER_COLOR_NORMAL))

        elsif @points[hoveredPointIndex] == point
          pointColor = GetColor(GuiGetStyle(DEFAULT, BASE_COLOR_FOCUSED))
          pointBorderColor = GetColor(GuiGetStyle(DEFAULT, BORDER_COLOR_NORMAL))

        else
          pointColor = GetColor(GuiGetStyle(BUTTON, BASE_COLOR_NORMAL))
          pointBorderColor = GetColor(GuiGetStyle(BUTTON, BORDER_COLOR_NORMAL))
        end

        DrawRectangle(pointRect.x, pointRect.y, pointRect.width, pointRect.height, pointColor)
        DrawRectangleLines(pointRect.x, pointRect.y, pointRect.width, pointRect.height, pointBorderColor)
      end

      # Draw curve
      curveColor = GetColor(GuiGetStyle(LABEL,  TEXT_COLOR_FOCUSED))

      if numPoints == 1
        point = sortedPoints[0]
        screenPos = Vector2.new(
          point.position.x*innerBounds.width + innerBounds.x,
          innerBounds.y + innerBounds.height - point.position.y * innerBounds.height
        )
        DrawLine(innerBounds.x, screenPos.y, innerBounds.x + innerBounds.width, screenPos.y, curveColor)
      else
        (@numPoints - 1).times do |i|
          p1 = sortedPoints[i]
          p2 = sortedPoints[i + 1]
          screenPos1 = Vector2.new(
            p1.position.x * innerBounds.width + innerBounds.x,
            innerBounds.y + innerBounds.height - p1.position.y * innerBounds.height
          )
          screenPos2 = Vector2.new(
            p2.position.x * innerBounds.width + innerBounds.x,
            innerBounds.y + innerBounds.height - p2.position.y * innerBounds.height
          )

          # Constant on edge
          if (screenPos1.x > innerBounds.x) && (i == 0)
            DrawLine(innerBounds.x, screenPos1.y, screenPos1.x, screenPos1.y, curveColor)
          end
          if (screenPos2.x < innerBounds.x + innerBounds.width) && (i == (@numPoints - 2))
            DrawLine(screenPos2.x, screenPos2.y, innerBounds.x + innerBounds.width, screenPos2.y, curveColor)
          end

          # Draw cubic Hermite curve
          scale = (p2.position.x - p1.position.x) / 3.0
          offset1 = Vector2.new( scale, scale * p1.tangents.y )
          # negative endTangent => top part => need to invert value to calculate offset
          offset2 = Vector2.new( -scale, -scale * p2.tangents.x )

          c1 = Vector2.new( p1.position.x + offset1.x, p1.position.y + offset1.y )
          c2 = Vector2.new( p2.position.x + offset2.x, p2.position.y + offset2.y )

          screenC1 = Vector2.new(
            c1.x * innerBounds.width + innerBounds.x,
            innerBounds.y + innerBounds.height - c1.y * innerBounds.height
          )
          screenC2 = Vector2.new(
            c2.x * innerBounds.width + innerBounds.x,
            innerBounds.y + innerBounds.height - c2.y * innerBounds.height
          )

          DrawSplineSegmentBezierCubic(screenPos1, screenC1, screenC2, screenPos2, 1, curveColor)
        end
      end
    end
  end
end
