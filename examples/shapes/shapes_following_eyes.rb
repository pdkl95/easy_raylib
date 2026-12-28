#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

screenWidth = 800
screenHeight = 450

SetConfigFlags(FLAG_WINDOW_HIGHDPI)

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - following eyes")

scleraLeftPosition  = Vector2.new( 0.5 * GetScreenWidth() - 100.0,
                                   0.5 * GetScreenHeight() )
scleraRightPosition = Vector2.new( 0.5 * GetScreenWidth() + 100.0,
                                   0.5 * GetScreenHeight() )
scleraRadius = 80

irisLeftPosition  = Vector2.new( 0.5 * GetScreenWidth() - 100.0,
                                 0.5 * GetScreenHeight() )
irisRightPosition = Vector2.new( 0.5 * GetScreenWidth() + 100.0,
                                 0.5 * GetScreenHeight() )
irisRadius = 24

angle = 0.0
dx    = 0.0
dy    = 0.0
dxx   = 0.0
dyy   = 0.0

SetTargetFPS(60)

until WindowShouldClose()

  irisLeftPosition  = GetMousePosition()
  irisRightPosition = GetMousePosition()

  if (!CheckCollisionPointCircle(irisLeftPosition, scleraLeftPosition, scleraRadius - irisRadius))
    dx = irisLeftPosition.x - scleraLeftPosition.x
    dy = irisLeftPosition.y - scleraLeftPosition.y

    angle = Math.atan2(dy, dx)

    dxx = (scleraRadius - irisRadius) * Math.cos(angle)
    dyy = (scleraRadius - irisRadius) * Math.sin(angle)

    irisLeftPosition.x = scleraLeftPosition.x + dxx
    irisLeftPosition.y = scleraLeftPosition.y + dyy
  end

  if (!CheckCollisionPointCircle(irisRightPosition, scleraRightPosition, scleraRadius - irisRadius))
    dx = irisRightPosition.x - scleraRightPosition.x
    dy = irisRightPosition.y - scleraRightPosition.y

    angle = Math.atan2(dy, dx)

    dxx = (scleraRadius - irisRadius) * Math.cos(angle)
    dyy = (scleraRadius - irisRadius) * Math.sin(angle)

    irisRightPosition.x = scleraRightPosition.x + dxx
    irisRightPosition.y = scleraRightPosition.y + dyy
  end

  BeginDrawing()

  ClearBackground(RAYWHITE)

  DrawCircleV(scleraLeftPosition, scleraRadius, LIGHTGRAY)
  DrawCircleV(irisLeftPosition, irisRadius, BROWN)
  DrawCircleV(irisLeftPosition, 10, BLACK)

  DrawCircleV(scleraRightPosition, scleraRadius, LIGHTGRAY)
  DrawCircleV(irisRightPosition, irisRadius, DARKGREEN)
  DrawCircleV(irisRightPosition, 10, BLACK)

  DrawFPS(10, 10)

  EndDrawing()
end

CloseWindow()
