#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_PIE_SLICES = 10

screenWidth  = 800
screenHeight = 450
SetConfigFlags(FLAG_WINDOW_RESIZABLE)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - pie chart")

sliceCount = 7.to_mut
donutInnerRadius = 25.0.to_mut
values = [ 300.0, 100.0, 450.0, 350.0, 600.0, 380.0, 750.0 ].map { |x| x.to_mut }
values << 1000.to_mut while values.length < MAX_PIE_SLICES
labels = Array.new(MAX_PIE_SLICES) { |i| "Slice %02i" % (i + 1) }
editingLabel = Array.new(MAX_PIE_SLICES) { false }

showValues = true.to_mut
showPercentages = false.to_mut
showDonut = false.to_mut
hoveredSlice = -1
scrollPanelBounds = Rectangle.new
scrollContentOffset = Vector2.new
view = Rectangle.new

# UI layout parameters
panelWidth = 270
panelMargin = 5

# UI Panel top-left anchor
panelPos = Vector2.new(
  screenWidth.to_f  - panelMargin - panelWidth,
  panelMargin.to_f
)

# UI Panel rectangle
panelRect = Rectangle.new(
  panelPos.x,
  panelPos.y,
  panelWidth.to_f,
  screenHeight.to_f - 2.0*panelMargin
)

# Pie chart geometry
canvas = Rectangle.new( 0, 0, panelPos.x, screenHeight.to_f )
center = Vector2.new( canvas.width/2.0, canvas.height/2.0 )
radius = 205.0

# Total value for percentage calculations
totalValue = 0.0

SetTargetFPS(60)

content_rec = Rectangle.new

until WindowShouldClose()
  # Calculate total value for percentage calculations
  totalValue = values[0,sliceCount].sum

  # Check for mouse hover over slices
  hoveredSlice = -1  # Reset hovered slice
  mousePos = GetMousePosition()
  if CheckCollisionPointRec(mousePos, canvas) # Only check if mouse is inside the canvas
    dx = mousePos.x - center.x
    dy = mousePos.y - center.y
    distance = Math.sqrt(dx*dx + dy*dy)

    if distance <= radius # Inside the pie radius
      angle = Math.atan2(dy, dx)*RAD2DEG;
      angle += 360 if angle < 0

      currentAngle = 0.0
      sliceCount.times do |i|
        sweep = if totalValue > 0
                  (values[i] / totalValue) * 360.0
                else
                  0.0
                end

        if (angle >= currentAngle) && (angle < (currentAngle + sweep))
          hoveredSlice = i
          break
        end

        currentAngle += sweep
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw the pie chart on the canvas
    startAngle = 0.0
    sliceCount.times do |i|
      sweepAngle = if totalValue > 0
                     (values[i] / totalValue) * 360.0
                   else
                     0.0
                   end
      midAngle = startAngle + sweepAngle/2.0  # Middle angle for label positioning

      color = ColorFromHSV(i.to_f/sliceCount*360.0, 0.75, 0.9)
      currentRadius = radius

      # Make the hovered slice pop out by adding 5 pixels to its radius
      currentRadius += 20.0 if i == hoveredSlice

      # Draw the pie slice using raylib's DrawCircleSector function
      DrawCircleSector(center, currentRadius, startAngle, startAngle + sweepAngle, 120, color)

      # Draw the label for the current slice
      if values[i] > 0
        labelText = if showValues.to_bool && showPercentages.to_bool
                      "%.1f (%.0f%%)" % [ values[i], (values[i]/totalValue)*100.0 ]
                    elsif showValues.to_bool
                      "%.1f" % values[i]
                    elsif showPercentages.to_bool
                      "%.0f%%" % (values[i]/totalValue)*100.0
                    else
                      ""
                    end

        textSize = MeasureTextEx(GetFontDefault(), labelText, 20, 1)
        labelRadius = radius * 0.7
        labelPos = Vector2.new(
          center.x + Math.cos(midAngle*DEG2RAD)*labelRadius - textSize.x/2.0,
          center.y + Math.sin(midAngle*DEG2RAD)*labelRadius - textSize.y/2.0
        )
        DrawText(labelText, labelPos.x.to_i, labelPos.y.to_i, 20, WHITE)
      end

      # Draw inner circle to create donut effect
      # TODO: This is a hacky solution, better use DrawRing()
      DrawCircleV(center, donutInnerRadius, RAYWHITE) if showDonut.to_bool

      startAngle += sweepAngle
    end

    # UI control panel
    DrawRectangleRec(panelRect, Fade(LIGHTGRAY, 0.5))
    DrawRectangleLinesEx(panelRect, 1.0, GRAY)
    top_padding = 12
    GuiSpinner(Rectangle.new( panelPos.x + 95, panelPos.y.to_f + top_padding, 125, 25 ), "Slices ", sliceCount, 1, MAX_PIE_SLICES, false)
    GuiCheckBox(Rectangle.new( panelPos.x + 20, panelPos.y.to_f + top_padding + 40, 20, 20 ), "Show Values", showValues)
    GuiCheckBox(Rectangle.new( panelPos.x + 20, panelPos.y.to_f + top_padding + 70, 20, 20 ), "Show Percentages", showPercentages)
    GuiCheckBox(Rectangle.new( panelPos.x + 20, panelPos.y.to_f + top_padding + 100, 20, 20 ), "Make Donut", showDonut)

    GuiDisable() unless showDonut.to_bool
    GuiSliderBar(Rectangle.new( panelPos.x + 80, panelPos.y.to_f + top_padding + 130, panelRect.width - 100, 30 ),
                 "Inner Radius", nil, donutInnerRadius, 5.0, radius - 10.0)
    GuiEnable()

    GuiLine(Rectangle.new( panelPos.x + 10, panelPos.y.to_f + top_padding + 170, panelRect.width - 20, 1 ), nil)

    # Scrollable area for slice editors
    scrollPanelVertOffset = 190
    scrollPanelBounds = Rectangle.new(
      panelPos.x + panelMargin,
      panelPos.y.to_f + top_padding + scrollPanelVertOffset,
      panelRect.width - panelMargin*2,
      0
    )
    scrollPanelBounds.height = panelRect.height - scrollPanelBounds.y

    DrawRectangleRec(scrollPanelBounds, GREEN)

    content_rec.width = panelRect.width - 25
    content_rec.height = sliceCount * 35
    GuiScrollPanel(scrollPanelBounds,
                   nil,
                   content_rec,
                   scrollContentOffset,
                   view);

    contentX = view.x + scrollContentOffset.x # Left of content
    contentY = view.y + scrollContentOffset.y # Top of content

    BeginScissorMode(view.x.to_i, view.y.to_i, view.width.to_i, view.height.to_i) do
      sliceCount.times do |i|
        rowY = (contentY + 5 + i*35).to_i

        # Color indicator
        color = ColorFromHSV(i.to_f/sliceCount*360.0, 0.75, 0.9)
        DrawRectangle((contentX + 15).to_i, rowY + 5, 20, 20, color)

        # Label textbox
        if GuiTextBox(Rectangle.new( contentX + 45, rowY.to_f, 75, 30 ), labels[i], 32, editingLabel[i])
          editingLabel[i] = !editingLabel[i]
        end

        GuiSliderBar(Rectangle.new( contentX + 130, rowY.to_f, 110, 30 ), nil, nil, values[i], 0.0, 1000.0)
      end
    end
  end
end

CloseWindow()
