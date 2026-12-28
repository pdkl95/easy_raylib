#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_FILEPATH_RECORDED = 4096
MAX_FILEPATH_SIZE     = 2048

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - drop files")

filePaths = []

SetTargetFPS(60)

until WindowShouldClose()
  if IsFileDropped()
    droppedFiles = LoadDroppedFiles()

    if filePaths.length + droppedFiles.length <= MAX_FILEPATH_RECORDED
      filePaths += droppedFiles
    end

    #UnloadDroppedFiles(droppedFiles)    # Unload filepaths from memory
    # RUBY NOTE: This Unload call is a NOOP; it can be skipped.
    #            The C extension already called UnloadDroppedFiles()
    #            in LoadDroppedFiles() after converting the C strings
    #            into ruby-managed (garbage collected) strings.
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if filePaths.length == 0
      DrawText("Drop your files to this window!", 100, 40, 20, DARKGRAY)
    else
      DrawText("Dropped files:", 100, 40, 20, DARKGRAY)

      filePaths.each.with_index do |path,i|
        if i%2 == 0
          DrawRectangle(0, 85 + 40*i, screenWidth, 40, Fade(LIGHTGRAY, 0.5))
        else
          DrawRectangle(0, 85 + 40*i, screenWidth, 40, Fade(LIGHTGRAY, 0.3))
        end

        DrawText(path, 120, 100 + 40*i, 10, GRAY)
      end

      DrawText("Drop new files...", 100, 110 + 40*filePaths.length, 20, DARKGRAY)
    end
  end
end

CloseWindow()
