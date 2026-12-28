#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_MONITORS = 10

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - monitor detector")

class MonitorInfo
  attr_reader :position
  attr_accessor :name, :width, :height, :physicalWidth, :physicalHeight, :refreshRate

  def initialize
    @position = Vector2.new
  end

  def get_info(n)
    @position.copy    GetMonitorPosition(n)
    @name           = GetMonitorName(n)
    @width          = GetMonitorWidth(n)
    @height         = GetMonitorHeight(n)
    @physicalWidth  = GetMonitorPhysicalWidth(n)
    @physicalHeight = GetMonitorPhysicalHeight(n)
    @refreshRate    = GetMonitorRefreshRate(n)
  end
end

monitors = Array.new(MAX_MONITORS) { MonitorInfo.new }
currentMonitorIndex = GetCurrentMonitor()
monitorCount = 0

SetTargetFPS(60)

until WindowShouldClose()
  # Variables to find the max x and Y to calculate the scale
  maxWidth = 1
  maxHeight = 1

  # Monitor offset is to fix when monitor position x is negative
  monitorOffsetX = 0

  # Rebuild monitors array every frame
  monitorCount = GetMonitorCount()
  monitorCount.times do |i|
    monitors[i].get_info(i)

    if monitors[i].position.x < monitorOffsetX
      monitorOffsetX = -monitors[i].position.x.to_i
    end

    width  = monitors[i].position.x.to_i + monitors[i].width
    height = monitors[i].position.y.to_i + monitors[i].height

    maxWidth  = width  if maxWidth  < width
    maxHeight = height if maxHeight < height
  end

  if IsKeyPressed(KEY_ENTER) && (monitorCount > 1)
    currentMonitorIndex += 1

    # Set index to 0 if the last one
    if currentMonitorIndex == monitorCount
      currentMonitorIndex = 0
    end

    # Move window to currentMonitorIndex
    SetWindowMonitor(currentMonitorIndex)
  else
    # Get currentMonitorIndex if manually moved
    currentMonitorIndex = GetCurrentMonitor()
  end

  monitorScale = 0.6

  if maxHeight > (maxWidth + monitorOffsetX)
    monitorScale *= screenHeight.to_f / maxHeight.to_f
  else
    monitorScale *= screenWidth.to_f / (maxWidth + monitorOffsetX).to_f
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Press [Enter] to move window to next monitor available", 20, 20, 20, DARKGRAY)

    DrawRectangleLines(20, 60, screenWidth - 40, screenHeight - 100, DARKGRAY)

    # Draw Monitor Rectangles with information inside
    monitors.each.with_index do |monitor,i|
      break if i >= monitorCount

      # Calculate retangle position and size using monitorScale
      rec = Rectangle.new(
        (monitor.position.x + monitorOffsetX) * monitorScale + 140,
        monitor.position.y * monitorScale + 80,
        monitor.width * monitorScale,
        monitor.height * monitorScale
      )

      # Draw monitor name and information inside the rectangle
      DrawText("[%i] %s" % [i, monitor.name], rec.x.to_i + 10, rec.y.to_i + (100 * monitorScale), (120 * monitorScale), BLUE)

      minfo_text = ( "Resolution: [%ipx x %ipx]\nRefreshRate: [%ihz]\n" +
                     "Physical Size: [%imm x %imm]\nPosition: %3.0f x %3.0f" ) % [
        monitor.width,
        monitor.height,
        monitor.refreshRate,
        monitor.physicalWidth,
        monitor.physicalHeight,
        monitor.position.x,
        monitor.position.y
      ]

      DrawText(minfo_text, rec.x.to_i + 10, rec.y.to_i + (200 * monitorScale).to_i, (120 * monitorScale).to_i, DARKGRAY)

      # Highlight current monitor
      if i == currentMonitorIndex
        DrawRectangleLinesEx(rec, 5, RED)
        windowPosition = Vector2.new( (GetWindowPosition().x + monitorOffsetX) * monitorScale  + 140,
                                      GetWindowPosition().y * monitorScale + 80 )

        # Draw window position based on monitors
        DrawRectangleV(windowPosition, Vector2.new( screenWidth  * monitorScale,
                                                    screenHeight * monitorScale ),
                       Fade(GREEN, 0.5))
      else
        DrawRectangleLinesEx(rec, 5, GRAY)
      end
    end
  end
end

CloseWindow()
