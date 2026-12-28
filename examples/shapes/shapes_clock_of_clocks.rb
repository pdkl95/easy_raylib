#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

screenWidth = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - clock of clocks")

bgColor    = ColorLerp(DARKBLUE,    BLACK, 0.75)
handsColor = ColorLerp(  YELLOW, RAYWHITE, 0.25)

clockFaceSize = 24
clockFaceSpacing = 8.0
sectionSpacing = 16.0

TL = Vector2.new   0.0,  90.0  # Top-left corner
TR = Vector2.new  90.0, 180.0  # Top-right corner
BR = Vector2.new 180.0, 270.0  # Bottom-right corner
BL = Vector2.new   0.0, 270.0  # Bottom-left corner
HH = Vector2.new   0.0, 180.0  # Horizontal line
VV = Vector2.new  90.0, 270.0  # Vertical line
ZZ = Vector2.new 135.0, 135.0  # Not relevant

digitAngles = [
  [ TL,HH,HH,TR,   VV,TL,TR,VV,   VV,VV,VV,VV,   VV,VV,VV,VV,   VV,BL,BR,VV,   BL,HH,HH,BR ],
  [ TL,HH,TR,ZZ,   BL,TR,VV,ZZ,   ZZ,VV,VV,ZZ,   ZZ,VV,VV,ZZ,   TL,BR,BL,TR,   BL,HH,HH,BR ],
  [ TL,HH,HH,TR,   BL,HH,TR,VV,   TL,HH,BR,VV,   VV,TL,HH,BR,   VV,BL,HH,TR,   BL,HH,HH,BR ],
  [ TL,HH,HH,TR,   BL,HH,TR,VV,   TL,HH,BR,VV,   BL,HH,TR,VV,   TL,HH,BR,VV,   BL,HH,HH,BR ],
  [ TL,TR,TL,TR,   VV,VV,VV,VV,   VV,BL,BR,VV,   BL,HH,TR,VV,   ZZ,ZZ,VV,VV,   ZZ,ZZ,BL,BR ],
  [ TL,HH,HH,TR,   VV,TL,HH,BR,   VV,BL,HH,TR,   BL,HH,TR,VV,   TL,HH,BR,VV,   BL,HH,HH,BR ],
  [ TL,HH,HH,TR,   VV,TL,HH,BR,   VV,BL,HH,TR,   VV,TL,TR,VV,   VV,BL,BR,VV,   BL,HH,HH,BR ],
  [ TL,HH,HH,TR,   BL,HH,TR,VV,   ZZ,ZZ,VV,VV,   ZZ,ZZ,VV,VV,   ZZ,ZZ,VV,VV,   ZZ,ZZ,BL,BR ],
  [ TL,HH,HH,TR,   VV,TL,TR,VV,   VV,BL,BR,VV,   VV,TL,TR,VV,   VV,BL,BR,VV,   BL,HH,HH,BR ],
  [ TL,HH,HH,TR,   VV,TL,TR,VV,   VV,BL,BR,VV,   BL,HH,TR,VV,   TL,HH,BR,VV,   BL,HH,HH,BR ],
]

handsMoveDuration = 0.5

prevSeconds = -1

currentAngles = Array.new(6) { Array.new(24) { Vector2.zero } }
srcAngles     = Array.new(6) { Array.new(24) { Vector2.zero } }
dstAngles     = Array.new(6) { Array.new(24) { Vector2.zero } }

handsMoveTimer = 0.0
hourMode = 24

SetTargetFPS(60)

until WindowShouldClose()

  timeinfo = Time.now

  if timeinfo.sec != prevSeconds
    prevSeconds = timeinfo.sec

    clockDigits = "%02d%02d%02d" % [timeinfo.hour % hourMode, timeinfo.min, timeinfo.sec]

    (0...6).each do |digit|
      (0...24).each do |cell|
        srcAngles[digit][cell] = currentAngles[digit][cell]
        dstAngles[digit][cell] = digitAngles[clockDigits[digit].to_i][cell]

        if (digit == 0) && (hourMode == 12) && (clockDigits[0] == '0')
          dstAngles[digit][cell] = ZZ
        end
        if srcAngles[digit][cell].x > dstAngles[digit][cell].x
          srcAngles[digit][cell].x -= 360.0
        end

        if srcAngles[digit][cell].y > dstAngles[digit][cell].y
          srcAngles[digit][cell].y -= 360.0
        end

        handsMoveTimer = -GetFrameTime()
      end
    end
  end

  if handsMoveTimer < handsMoveDuration
    handsMoveTimer = Clamp(handsMoveTimer + GetFrameTime(), 0, handsMoveDuration)

    t = handsMoveTimer / handsMoveDuration

    t = t * t * (3.0 - 2.0*t)

    (0...6).each do |digit|
      (0...24).each do |cell|
        currentAngles[digit][cell].x = Lerp(srcAngles[digit][cell].x, dstAngles[digit][cell].x, t)
        currentAngles[digit][cell].y = Lerp(srcAngles[digit][cell].y, dstAngles[digit][cell].y, t)
      end
    end
  end

  hourMode = 36 - hourMode if IsKeyPressed(KEY_SPACE)

  hand = Rectangle.new
  centre = Vector2.new
  v22 = Vector2.new(2.0, 2.0)
  vtmp = Vector2.new

  BeginDrawing() do
    ClearBackground(bgColor)

    DrawText("%d-h mode, space to change" % hourMode, 10, 30, 20, RAYWHITE)

    xOffset = 4.0

    (0...6).each do |digit|
      (0...6).each do |row|
        (0...4).each do |col|
          centre.x = xOffset + col*(clockFaceSize+clockFaceSpacing) + clockFaceSize*0.5
          centre.y = 100 + row*(clockFaceSize+clockFaceSpacing) + clockFaceSize*0.5

          DrawRing(centre, clockFaceSize*0.5 - 2.0, clockFaceSize*0.5, 0, 360, 24, DARKGRAY)

          hand.set centre.x, centre.y, clockFaceSize*0.5+4.0, 4.0
          DrawRectanglePro(hand, v22, currentAngles[digit][row*4+col].x, handsColor)
          DrawRectanglePro(hand, v22, currentAngles[digit][row*4+col].y, handsColor)
        end
      end

      xOffset += (clockFaceSize+clockFaceSpacing)*4
      if digit % 2 == 1
        vtmp.set(xOffset + 4.0, 160.0)
        DrawRing(vtmp, 6.0, 8.0, 0.0, 360.0, 24, handsColor)
        vtmp.y = 225.0
        DrawRing(vtmp, 6.0, 8.0, 0.0, 360.0, 24, handsColor)
        xOffset += sectionSpacing
      end
    end

    DrawFPS(10, 10)
  end
end

CloseWindow()
