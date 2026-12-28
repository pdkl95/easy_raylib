#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

# setting this to true demonstrates the optional warning
# message when calling UnloadDirectoryFiles(), which is
# a NOOP (memory is managed by ruby's garbage collector)
EasyRaylib::Options.warn_using_noop_unload = true

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [] example - directory files")

#directory = GetWorkingDirectory()
directory = File.dirname(__FILE__)

# Load file-paths on current working directory
# NOTE: LoadDirectoryFiles() loads files and directories by default,
# use LoadDirectoryFilesEx() for custom filters and recursive directories loading
#files = LoadDirectoryFiles(directory)
files = LoadDirectoryFilesEx(directory, ".png;.rb", false)

btnBackPressed = false

listScrollIndex = 0.to_mut
listItemActive = -1.to_mut
listItemFocused = -1.to_mut

SetTargetFPS(60)

until WindowShouldClose()
  if btnBackPressed
    TextCopy(directory, GetPrevDirectoryPath(directory))
    UnloadDirectoryFiles(files)
    files = LoadDirectoryFiles(directory)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    btnBackPressed = GuiButton(Rectangle.new( 40.0, 10.0, 48, 28 ), "<")

    GuiSetStyle(DEFAULT, TEXT_SIZE, GuiGetFont().baseSize * 2)
    GuiLabel(Rectangle.new( 40 + 48 + 10, 10, 700, 28 ), directory)
    GuiSetStyle(DEFAULT, TEXT_SIZE, GuiGetFont().baseSize)

    GuiSetStyle(LISTVIEW, TEXT_ALIGNMENT, TEXT_ALIGN_LEFT)
    GuiSetStyle(LISTVIEW, TEXT_PADDING, 40)
    GuiListViewEx(Rectangle.new( 0, 50, GetScreenWidth(), GetScreenHeight() - 50 ),
                  files.paths,
                  files.count,
                  listScrollIndex,
                  listItemActive,
                  listItemFocused)
  end
end

UnloadDirectoryFiles(files)

CloseWindow()
