#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

NUM_FRAMES = 3

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - sprite button")

InitAudioDevice()      # Initialize audio device

fxButton = LoadSound(File.join(RESOURCES_DIR, "buttonfx.wav"))
button = LoadTexture(File.join(RESOURCES_DIR, "button.png"))

# Define frame rectangle for drawing
frameHeight = button.height.to_f/NUM_FRAMES
sourceRec = Rectangle.new( 0, 0, button.width, frameHeight )

# Define button bounds on screen
btnBounds = Rectangle.new(
  screenWidth/2.0 - button.width/2.0,
  screenHeight/2.0 - button.height.to_f/NUM_FRAMES/2.0,
  button.width,
  frameHeight
)

btnState = 0              # Button state: 0-NORMAL, 1-MOUSE_HOVER, 2-PRESSED
btnAction = false         # Button action should be activated

mousePoint = Vector2.new( 0.0, 0.0 )

SetTargetFPS(60)

until WindowShouldClose()
  mousePoint.copy GetMousePosition()
  btnAction = false

  # Check button state
  if CheckCollisionPointRec(mousePoint, btnBounds)
    if IsMouseButtonDown(MOUSE_BUTTON_LEFT)
      btnState = 2
    else
      btnState = 1
    end

    if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
      btnAction = true;
    end

  else
    btnState = 0
  end

  if btnAction
    PlaySound(fxButton)

    # TODO: Any desired action
  end

  # Calculate button frame rectangle to draw depending on button state
  sourceRec.y = btnState*frameHeight

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTextureRec(button, sourceRec, btnBounds.position, WHITE)
  end
end

UnloadTexture(button)
UnloadSound(fxButton)

CloseAudioDevice()

CloseWindow()
