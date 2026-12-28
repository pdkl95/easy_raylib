#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

BUTTON_NONE = -1
BUTTON_UP    = 0
BUTTON_LEFT  = 1
BUTTON_RIGHT = 2
BUTTON_DOWN  = 3
BUTTON_MAX   = 4

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - input virtual controls")

padPosition = Vector2.new( 100, 350 )
buttonRadius = 30

buttonPositions = [
  Vector2.new( padPosition.x,padPosition.y - buttonRadius*1.5 ),   # Up
  Vector2.new( padPosition.x - buttonRadius*1.5, padPosition.y ),  # Left
  Vector2.new( padPosition.x + buttonRadius*1.5, padPosition.y ),  # Right
  Vector2.new( padPosition.x, padPosition.y + buttonRadius*1.5 )   # Down
]

Vector2
arrowTris = [
  # Up
  [
    Vector2.new( buttonPositions[0].x,     buttonPositions[0].y - 12 ),
    Vector2.new( buttonPositions[0].x - 9, buttonPositions[0].y + 9  ),
    Vector2.new( buttonPositions[0].x + 9, buttonPositions[0].y + 9  )
  ],
  # Left
  [
    Vector2.new( buttonPositions[1].x + 9,  buttonPositions[1].y - 9 ),
    Vector2.new( buttonPositions[1].x - 12, buttonPositions[1].y     ),
    Vector2.new( buttonPositions[1].x + 9,  buttonPositions[1].y + 9 )
  ],
  # Right
  [
    Vector2.new( buttonPositions[2].x + 12, buttonPositions[2].y     ),
    Vector2.new( buttonPositions[2].x - 9,  buttonPositions[2].y - 9 ),
    Vector2.new( buttonPositions[2].x - 9,  buttonPositions[2].y + 9 )
  ],
  # Down
  [
    Vector2.new( buttonPositions[3].x - 9, buttonPositions[3].y - 9  ),
    Vector2.new( buttonPositions[3].x,     buttonPositions[3].y + 12 ),
    Vector2.new( buttonPositions[3].x + 9, buttonPositions[3].y - 9  )
  ]
]

buttonLabelColors = [
  YELLOW, # Up
  BLUE,   # Left
  RED,    # Right
  GREEN   # Down
]

pressedButton = BUTTON_NONE
inputPosition = Vector2.zero

playerPosition = Vector2.new( screenWidth.to_f/2, screenHeight.to_f/2 )
playerSpeed = 75

SetTargetFPS(60)

until WindowShouldClose()
  if (GetTouchPointCount() > 0)
     # Use touch position
    inputPosition.copy GetTouchPosition(0)
  else
    # Use mouse position
    inputPosition.copy GetMousePosition()
  end

  # Reset pressed button to none
  pressedButton = BUTTON_NONE

  # Make sure user is pressing left mouse button if they're from desktop
  if ((GetTouchPointCount() > 0) ||
      ((GetTouchPointCount() == 0) && IsMouseButtonDown(MOUSE_BUTTON_LEFT)))
    # Find nearest D-Pad button to the input position
    BUTTON_MAX.times do |i|
      distX = (buttonPositions[i].x - inputPosition.x).abs
      distY = (buttonPositions[i].y - inputPosition.y).abs

      if (distX + distY < buttonRadius)
        pressedButton = i
        break
      end
    end
  end

  # Move player according to pressed button
  case pressedButton
  when BUTTON_UP    then playerPosition.y -= playerSpeed*GetFrameTime()
  when BUTTON_LEFT  then playerPosition.x -= playerSpeed*GetFrameTime()
  when BUTTON_RIGHT then playerPosition.x += playerSpeed*GetFrameTime()
  when BUTTON_DOWN  then playerPosition.y += playerSpeed*GetFrameTime()
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw world
    DrawCircleV(playerPosition, 50, MAROON)

    # Draw GUI
    BUTTON_MAX.times do |i|
      DrawCircleV(buttonPositions[i], buttonRadius, (i == pressedButton) ? DARKGRAY : BLACK)

      DrawTriangle(
        arrowTris[i][0],
        arrowTris[i][1],
        arrowTris[i][2],
        buttonLabelColors[i]
      )
    end

    DrawText("move the player with D-Pad buttons", 10, 10, 20, DARKGRAY)
  end
end

CloseWindow()
