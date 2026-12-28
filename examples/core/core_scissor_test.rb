#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - scissor test")

scissorArea = Rectangle.new( 0, 0, 300, 300 )
scissorMode = true

SetTargetFPS(60)

until WindowShouldClose()
  scissorMode = !scissorMode if IsKeyPressed(KEY_S)

  # Centre the scissor area around the mouse position
  scissorArea.x = GetMouseX() - scissorArea.width/2
  scissorArea.y = GetMouseY() - scissorArea.height/2

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if scissorMode
      BeginScissorMode(scissorArea.x, scissorArea.y, scissorArea.width, scissorArea.height)
    end

    # Draw full screen rectangle and some text
    # NOTE: Only part defined by scissor area will be rendered
    DrawRectangle(0, 0, GetScreenWidth(), GetScreenHeight(), RED)
    DrawText("Move the mouse around to reveal this text!", 190, 200, 20, LIGHTGRAY)

    if scissorMode
      EndScissorMode()
    end

    DrawRectangleLinesEx(scissorArea, 1, BLACK)
    DrawText("Press S to toggle scissor test", 10, 10, 20, BLACK)
  end
end

CloseWindow()
