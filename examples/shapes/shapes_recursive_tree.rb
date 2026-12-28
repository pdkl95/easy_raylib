#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib


Branch = Struct.new('Branch', :start, :end, :angle, :length)

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - recursive tree")

start = Vector2.new( (screenWidth/2.0) - 125.0,
                     screenHeight )

angle       = 40.0.to_mut
thick       = 1.0.to_mut
treeDepth   = 10.0.to_mut
branchDecay = 0.66.to_mut
length      = 120.0.to_mut
bezier      = false.to_mut

SetTargetFPS(60)

rec_angle  = Rectangle.new(640,  40, 120, 20)
rec_length = Rectangle.new(640,  70, 120, 20)
rec_decay  = Rectangle.new(640, 100, 120, 20)
rec_depth  = Rectangle.new(640, 130, 120, 20)
rec_thick  = Rectangle.new(640, 160, 120, 20)
rec_bezier = Rectangle.new(640, 190,  20, 20)

color_line = Color.new(218, 218, 218, 255)
color_rec  = Color.new(232, 232, 232, 255)

branches = Array.new(1030) #{ Branch.new(Vector2.one, Vector2.one, 0.0, 0.0) }

rebuild = true

until WindowShouldClose()
  if rebuild
    rebuild = false

    theta = angle * DEG2RAD
    maxBranches = 2.pow(treeDepth.floor)
    count = 0

    initialEnd = Vector2.new(
      start.x + length * Math.sin(0.0),
      start.y - length * Math.cos(0.0)
    )

    branches[count] = Branch.new(start, initialEnd, 0.0, length)
    count += 1

    i = 0
    while i < count
      branch = branches[i]
      next if branch.length < 2

      nextLength = branch.length * branchDecay

      if (count < maxBranches) && (nextLength >= 2)
        branchStart = branch.end

        angle1 = branch.angle + theta
        branchEnd1 = Vector2.new(
          branchStart.x + nextLength * Math.sin(angle1),
          branchStart.y - nextLength * Math.cos(angle1) 
        )
        branches[count] = Branch.new(branchStart, branchEnd1, angle1, nextLength)
        count += 1

        angle2 = branch.angle - theta
        branchEnd2 = Vector2.new(
          branchStart.x + nextLength * Math.sin(angle2),
          branchStart.y - nextLength * Math.cos(angle2) 
        )
        branches[count] = Branch.new(branchStart, branchEnd2, angle2, nextLength)
        count += 1
      end

      i += 1
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    (0...count).each do |i|
      branch = branches[i]
      if branch.length >= 2
        if bezier.to_bool
          DrawLineBezier(branch.start, branch.end, thick, RED)
        else
          DrawLineEx(branch.start, branch.end, thick, RED)
        end
      end
    end

    DrawLine(580, 0, 580, GetScreenHeight(), color_line)
    DrawRectangle(580, 0, GetScreenWidth(), GetScreenHeight(), color_rec)


    #rebuild = false
    rebuild |= GuiSliderBar(rec_angle,  "Angle",  "%.0f" % angle,       angle,        0,   180)
    rebuild |= GuiSliderBar(rec_length, "Length", "%.0f" % length,      length,      12.0, 240.0)
    rebuild |= GuiSliderBar(rec_decay,  "Decay",  "%.2f" % branchDecay, branchDecay,  0.1,   0.78)
    rebuild |= GuiSliderBar(rec_depth,  "Depth",  "%.0f" % treeDepth,   treeDepth,    1,    10)
    rebuild |= GuiSliderBar(rec_thick,  "Thick",  "%.0f" % thick,       thick,        1,     8)
    rebuild |= GuiCheckBox(rec_bezier, "Bezier", bezier)

    DrawFPS(10, 10)
  end
end

CloseWindow()
