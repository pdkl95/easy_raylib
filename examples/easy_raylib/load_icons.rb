#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

ICONS_FILE = File.join(RESOURCES_DIR, "test_iconset.rgi")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [easy_raylib] example - loading icon set")

GuiLoadIcons(ICONS_FILE, false)

iconcolor = WHITE.dup
iconsize = 1
framecount = 0

HideCursor()
SetTargetFPS(30)

until WindowShouldClose()
  mouse = GetMousePosition()
  
  if framecount % 3 == 0
    iconcolor.randomRGB!
    iconcolor.r = (iconcolor.r / 2) + 127
    iconcolor.g = (iconcolor.g / 2) + 127
    iconcolor.b = (iconcolor.b / 2) + 127
  end

  if framecount >= 30
    iconsize += 1
    iconsize = 1 if iconsize > 3
    framecount = 0
  else
    framecount += 1
  end

  BeginDrawing() do
    ClearBackground(BLACK)

    GuiDrawIcon(252, 100, 100, iconsize, iconcolor)
    GuiDrawIcon(253, mouse.x, mouse.y, iconsize, iconcolor)
  end
end
