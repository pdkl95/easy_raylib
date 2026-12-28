#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

unless Raylib::BUILD_RAYGUI
  raise "This demo requires the easy_raylib gem to be built with raygui support. (rebuild WITHOUT '--disable-raygui')"
end

include Raylib

screenWidth = 800
screenHeight = 600

# Initialization
#---------------------------------------------------------------------------------------

SetConfigFlags(FLAG_WINDOW_UNDECORATED)
InitWindow(screenWidth, screenHeight, "raygui - portable window")

# General variables
mousePosition = Vector2.new
windowPosition = Vector2.new( 500, 200 )
panOffset = Vector2.new(mousePosition)
dragWindow = false
    
SetWindowPosition(windowPosition.x, windowPosition.y)
    
exitWindow = false
    
SetTargetFPS(60)
#--------------------------------------------------------------------------------------

window_box_rect = Rectangle.new( 0, 0, screenWidth, screenHeight )

# Main game loop
while !exitWindow && !WindowShouldClose()  # Detect window close button or ESC key
  # Update
  #----------------------------------------------------------------------------------
  mousePosition = GetMousePosition()
        
  if IsMouseButtonPressed(MOUSE_LEFT_BUTTON) && !dragWindow
    if CheckCollisionPointRec(mousePosition, Rectangle.new( 0, 0, screenWidth, 20 ))
      windowPosition.copy(GetWindowPosition())
      dragWindow = true
      panOffset.copy(mousePosition)
    end
  end

  if dragWindow      
    #windowPosition.x += mousePosition.x - panOffset.x
    #windowPosition.y += mousePosition.y - panOffset.y
    windowPosition.add! mousePosition
    windowPosition.subtract! panOffset

    SetWindowPosition(windowPosition.x, windowPosition.y)
            
    dragWindow = false if IsMouseButtonReleased(MOUSE_LEFT_BUTTON)
  end 
  #----------------------------------------------------------------------------------

  # Draw
  #----------------------------------------------------------------------------------
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    exitWindow = GuiWindowBox(window_box_rect, "#198# PORTABLE WINDOW")
            
    DrawText(format(" Mouse Position: [ %.0f, %.0f ]",  mousePosition.x,  mousePosition.y), 10, 40, 10, DARKGRAY)
    DrawText(format("Window Position: [ %.0f, %.0f ]", windowPosition.x, windowPosition.y), 10, 60, 10, DARKGRAY)
  end
  #----------------------------------------------------------------------------------
end

# De-Initialization
#--------------------------------------------------------------------------------------
CloseWindow()        # Close window and OpenGL context
#--------------------------------------------------------------------------------------
