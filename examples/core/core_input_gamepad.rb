#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

XBOX_ALIAS_1 = "xbox"
XBOX_ALIAS_2 = "x-box"
PS_ALIAS_1   = "playstation"
PS_ALIAS_2   = "sony"

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - input gamepad")

texPs3Pad  = LoadTexture(File.join(RESOURCES_DIR, "ps3.png"))
texXboxPad = LoadTexture(File.join(RESOURCES_DIR,"resources/xbox.png"))

# Set axis deadzones
leftStickDeadzoneX   =  0.1
leftStickDeadzoneY   =  0.1
rightStickDeadzoneX  =  0.1
rightStickDeadzoneY  =  0.1
leftTriggerDeadzone  = -0.9
rightTriggerDeadzone = -0.9

vibrateButton = Rectangle.new

SetTargetFPS(60)

gamepad = 0

until WindowShouldClose()
  gamepad -= 1 if IsKeyPressed(KEY_LEFT) && gamepad > 0
  gamepad += 1 if IsKeyPressed(KEY_RIGHT)

  mousePosition = GetMousePosition()

  vibrateButton = Rectangle.new( 10, 70.0 + 20*GetGamepadAxisCount(gamepad) + 20, 75, 24 )
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && CheckCollisionPointRec(mousePosition, vibrateButton)
    SetGamepadVibration(gamepad, 1.0, 1.0, 1.0)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if IsGamepadAvailable(gamepad)
      DrawText(TextFormat("GP%d: %s", gamepad, GetGamepadName(gamepad)), 10, 10, 10, BLACK)

      # Get axis values
      leftStickX   = GetGamepadAxisMovement(gamepad, GAMEPAD_AXIS_LEFT_X)
      leftStickY   = GetGamepadAxisMovement(gamepad, GAMEPAD_AXIS_LEFT_Y)
      rightStickX  = GetGamepadAxisMovement(gamepad, GAMEPAD_AXIS_RIGHT_X)
      rightStickY  = GetGamepadAxisMovement(gamepad, GAMEPAD_AXIS_RIGHT_Y)
      leftTrigger  = GetGamepadAxisMovement(gamepad, GAMEPAD_AXIS_LEFT_TRIGGER)
      rightTrigger = GetGamepadAxisMovement(gamepad, GAMEPAD_AXIS_RIGHT_TRIGGER)

      # Calculate deadzones
      leftStickX   =  0.0 if leftStickX > -leftStickDeadzoneX && leftStickX < leftStickDeadzoneX
      leftStickY   =  0.0 if leftStickY > -leftStickDeadzoneY && leftStickY < leftStickDeadzoneY
      rightStickX  =  0.0 if rightStickX > -rightStickDeadzoneX && rightStickX < rightStickDeadzoneX
      rightStickY  =  0.0 if rightStickY > -rightStickDeadzoneY && rightStickY < rightStickDeadzoneY
      leftTrigger  = -1.0 if leftTrigger < leftTriggerDeadzone
      rightTrigger = -1.0 if rightTrigger < rightTriggerDeadzone

      if ((TextFindIndex(TextToLower(GetGamepadName(gamepad)), XBOX_ALIAS_1) > -1) ||
          (TextFindIndex(TextToLower(GetGamepadName(gamepad)), XBOX_ALIAS_2) > -1))
        DrawTexture(texXboxPad, 0, 0, DARKGRAY)

        # Draw buttons: xbox home
        DrawCircle(394, 89, 19, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_MIDDLE)

        # Draw buttons: basic
        DrawCircle(436, 150, 9, RED)     if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_MIDDLE_RIGHT)
        DrawCircle(352, 150, 9, RED)     if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_MIDDLE_LEFT)
        DrawCircle(501, 151, 15, BLUE)   if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_LEFT)
        DrawCircle(536, 187, 15, LIME)   if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_DOWN)
        DrawCircle(572, 151, 15, MAROON) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_RIGHT)
        DrawCircle(536, 115, 15, GOLD)   if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_UP)

        # Draw buttons: d-pad
        DrawRectangle(317,      202, 19, 71, BLACK)
        DrawRectangle(293,      228, 69, 19, BLACK)
        DrawRectangle(317,      202, 19, 26, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_UP)
        DrawRectangle(317, 202 + 45, 19, 26, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_DOWN)
        DrawRectangle(292,      228, 25, 19, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_LEFT)
        DrawRectangle(292 + 44, 228, 26, 19, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_RIGHT)

        # Draw buttons: left-right back
        DrawCircle(259, 61, 20, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_TRIGGER_1)
        DrawCircle(536, 61, 20, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_TRIGGER_1)

        # Draw axis: left joystick
        leftGamepadColor = BLACK
        leftGamepadColor = RED if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_THUMB)
        DrawCircle(259, 152, 39, BLACK)
        DrawCircle(259, 152, 34, LIGHTGRAY)
        DrawCircle(259 + (leftStickX*20).to_i, 152 + (leftStickY*20).to_i, 25, leftGamepadColor)

        # Draw axis: right joystick
        rightGamepadColor = BLACK
        rightGamepadColor = RED if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_THUMB)
        DrawCircle(461, 237, 38, BLACK)
        DrawCircle(461, 237, 33, LIGHTGRAY)
        DrawCircle(461 + (rightStickX*20).to_i, 237 + (rightStickY*20).to_i, 25, rightGamepadColor)

        # Draw axis: left-right triggers
        DrawRectangle(170, 30, 15, 70, GRAY)
        DrawRectangle(604, 30, 15, 70, GRAY)
        DrawRectangle(170, 30, 15, ((1 + leftTrigger)/2)*70, RED)
        DrawRectangle(604, 30, 15, ((1 + rightTrigger)/2)*70, RED)

        #DrawText(TextFormat("Xbox axis LT: %02.02f", GetGamepadAxisMovement(gamepad, GAMEPAD_AXIS_LEFT_TRIGGER)), 10, 40, 10, BLACK)
        #DrawText(TextFormat("Xbox axis RT: %02.02f", GetGamepadAxisMovement(gamepad, GAMEPAD_AXIS_RIGHT_TRIGGER)), 10, 60, 10, BLACK)
      elsif ((TextFindIndex(TextToLower(GetGamepadName(gamepad)), PS_ALIAS_1) > -1) ||
             (TextFindIndex(TextToLower(GetGamepadName(gamepad)), PS_ALIAS_2) > -1))
        DrawTexture(texPs3Pad, 0, 0, DARKGRAY)
        # Draw buttons: ps
        DrawCircle(396, 222, 13, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_MIDDLE)

        # Draw buttons: basic
        DrawRectangle(328, 170, 32, 13, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_MIDDLE_LEFT)
        if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_MIDDLE_RIGHT)
          DrawTriangle(Vector2.new( 436, 168 ), Vector2.new( 436, 185 ), Vector2.new( 464, 177 ), RED)
        end
        DrawCircle(557, 144, 13, LIME)   if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_UP)
        DrawCircle(586, 173, 13, RED)    if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_RIGHT)
        DrawCircle(557, 203, 13, VIOLET) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_DOWN)
        DrawCircle(527, 173, 13, PINK)   if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_LEFT)

        # Draw buttons: d-pad
        DrawRectangle(225,      132, 24, 84, BLACK)
        DrawRectangle(195,      161, 84, 25, BLACK)
        DrawRectangle(225,      132, 24, 29, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_UP)
        DrawRectangle(225, 132 + 54, 24, 30, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_DOWN)
        DrawRectangle(195,      161, 30, 25, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_LEFT)
        DrawRectangle(195 + 54, 161, 30, 25, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_RIGHT)

        # Draw buttons: left-right back buttons
        DrawCircle(239, 82, 20, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_TRIGGER_1)
        DrawCircle(557, 82, 20, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_TRIGGER_1)

        # Draw axis: left joystick
        leftGamepadColor = BLACK
        leftGamepadColor = RED if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_THUMB)
        DrawCircle(319, 255, 35, BLACK)
        DrawCircle(319, 255, 31, LIGHTGRAY)
        DrawCircle(319 + (leftStickX*20).to_i, 255 + (leftStickY*20).to_i, 25, leftGamepadColor)

        # Draw axis: right joystick
        rightGamepadColor = BLACK
        rightGamepadColor = RED if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_THUMB)
        DrawCircle(475, 255, 35, BLACK)
        DrawCircle(475, 255, 31, LIGHTGRAY)
        DrawCircle(475 + (rightStickX*20).to_i, 255 + (rightStickY*20).to_i, 25, rightGamepadColor)

        # Draw axis: left-right triggers
        DrawRectangle(169, 48, 15, 70, GRAY)
        DrawRectangle(611, 48, 15, 70, GRAY)
        DrawRectangle(169, 48, 15, ((1 + leftTrigger)/2)*70, RED)
        DrawRectangle(611, 48, 15, ((1 + rightTrigger)/2)*70, RED)

      else
        # Draw background: generic
        DrawRectangleRounded(Rectangle.new( 175, 110, 460, 220 ), 0.3, 16, DARKGRAY)

        # Draw buttons: basic
        DrawCircle(365, 170, 12, RAYWHITE)
        DrawCircle(405, 170, 12, RAYWHITE)
        DrawCircle(445, 170, 12, RAYWHITE)
        DrawCircle(516, 191, 17, RAYWHITE)
        DrawCircle(551, 227, 17, RAYWHITE)
        DrawCircle(587, 191, 17, RAYWHITE)
        DrawCircle(551, 155, 17, RAYWHITE)
        DrawCircle(365, 170, 10, RED)   if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_MIDDLE_LEFT)
        DrawCircle(405, 170, 10, GREEN) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_MIDDLE)
        DrawCircle(445, 170, 10, BLUE)  if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_MIDDLE_RIGHT)
        DrawCircle(516, 191, 15, GOLD)  if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_LEFT)
        DrawCircle(551, 227, 15, BLUE)  if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_DOWN)
        DrawCircle(587, 191, 15, GREEN) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_RIGHT)
        DrawCircle(551, 155, 15, RED)   if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_FACE_UP)

        # Draw buttons: d-pad
        DrawRectangle(245,      145, 28, 88, RAYWHITE)
        DrawRectangle(215,      174, 88, 29, RAYWHITE)
        DrawRectangle(247,      147, 24, 84, BLACK)
        DrawRectangle(217,      176, 84, 25, BLACK)
        DrawRectangle(247,      147, 24, 29, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_UP)
        DrawRectangle(247, 147 + 54, 24, 30, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_DOWN)
        DrawRectangle(217,      176, 30, 25, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_LEFT)
        DrawRectangle(217 + 54, 176, 30, 25, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_FACE_RIGHT)

        # Draw buttons: left-right back
        DrawRectangleRounded(Rectangle.new( 215, 98, 100, 10 ), 0.5, 16, DARKGRAY)
        DrawRectangleRounded(Rectangle.new( 495, 98, 100, 10 ), 0.5, 16, DARKGRAY)
        DrawRectangleRounded(Rectangle.new( 215, 98, 100, 10 ), 0.5, 16, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_TRIGGER_1)
        DrawRectangleRounded(Rectangle.new( 495, 98, 100, 10 ), 0.5, 16, RED) if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_TRIGGER_1)

        # Draw axis: left joystick
        leftGamepadColor = BLACK
        leftGamepadColor = RED if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_LEFT_THUMB)
        DrawCircle(345, 260, 40, BLACK)
        DrawCircle(345, 260, 35, LIGHTGRAY)
        DrawCircle(345 + (leftStickX*20).to_i, 260 + (leftStickY*20).to_i, 25, leftGamepadColor)

        # Draw axis: right joystick
        rightGamepadColor = BLACK
        rightGamepadColor = RED if IsGamepadButtonDown(gamepad, GAMEPAD_BUTTON_RIGHT_THUMB)
        DrawCircle(465, 260, 40, BLACK)
        DrawCircle(465, 260, 35, LIGHTGRAY)
        DrawCircle(465 + (rightStickX*20).to_i, 260 + (rightStickY*20).to_i, 25, rightGamepadColor)

        # Draw axis: left-right triggers
        DrawRectangle(151, 110, 15, 70, GRAY)
        DrawRectangle(644, 110, 15, 70, GRAY)
        DrawRectangle(151, 110, 15, ((1 + leftTrigger)/2)*70, RED)
        DrawRectangle(644, 110, 15, ((1 + rightTrigger)/2)*70, RED)
      end

      DrawText("DETECTED AXIS [%i]:" % GetGamepadAxisCount(gamepad), 10, 50, 10, MAROON)

      GetGamepadAxisCount(gamepad).times do |i|
        DrawText(TextFormat("AXIS %i: %.02f", i, GetGamepadAxisMovement(gamepad, i)), 20, 70 + 20*i, 10, DARKGRAY)
      end

      # Draw vibrate button
      DrawRectangleRec(vibrateButton, SKYBLUE)
      DrawText("VIBRATE", vibrateButton.x + 14, vibrateButton.y + 1, 10, DARKGRAY)

      if (GetGamepadButtonPressed() != GAMEPAD_BUTTON_UNKNOWN)
        DrawText("DETECTED BUTTON: %i" % GetGamepadButtonPressed(), 10, 430, 10, RED)
      else
        DrawText("DETECTED BUTTON: NONE", 10, 430, 10, GRAY)
      end

    else
      DrawText("GP%d: NOT DETECTED" % gamepad, 10, 10, 10, GRAY)
      DrawTexture(texXboxPad, 0, 0, LIGHTGRAY)
    end
  end
end

UnloadTexture(texPs3Pad)
UnloadTexture(texXboxPad)

CloseWindow()
