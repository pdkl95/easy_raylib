#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

CLOCK_ANALOG  = 0
CLOCK_DIGITAL = 1

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - digital clock")

class ClockHand
  attr_accessor :value, :angle, :length, :thickness
  attr_reader :color

  def initialize
    @value
    @angle
    @length
    @thickness
    @color = Color.new
  end
end

class Clock
  attr_reader :second, :minute, :hour

  def initialize
    @second = ClockHand.new
    @minute = ClockHand.new
    @hour   = ClockHand.new
  end

  def update!    
    t = Time.now

    # Updating time data
    @second.value = t.sec
    @minute.value = t.min
    @hour.value   = t.hour

    @hour.angle  = (t.hour % 12) * 180.0/6.0
    @hour.angle += (t.min  % 60) * 30.0/60.0
    @hour.angle -= 90.0

    @minute.angle  = (t.min % 60) * 6.0
    @minute.angle += (t.sec % 60) * 6.0/60.0
    @minute.angle -= 90.0

    @second.angle  = (t.sec % 60) * 6.0
    @second.angle -= 90.0
  end

  def drawAnalog(position)
    # Draw clock base
    DrawCircleV(position, @second.length + 40.0, LIGHTGRAY)
    DrawCircleV(position, 12.0, GRAY)

    # Draw clock minutes/seconds lines
    60.times do |i|
      DrawLineEx(Vector2.new( position.x + (@second.length + ((i%5)? 10 : 6)) * Math.cos((6.0*i - 90.0) * DEG2RAD),
                              position.y + (@second.length + ((i%5)? 10 : 6)) * Math.sin((6.0*i - 90.0) * DEG2RAD) ),
                 Vector2.new( position.x + (@second.length + 20) * Math.cos((6.0*i - 90.0) * DEG2RAD),
                              position.y + (@second.length + 20) * Math.sin((6.0*i - 90.0) * DEG2RAD) ),
                 ((i%5) ? 1.0 : 3.0), DARKGRAY);

      # Draw seconds numbers
      # DrawText("%02i" % i,
      #          centerPosition.x + (@second.length + 50) * Math.cos((6.0*i - 90.0)*DEG2RAD) - 10/2,
      #          centerPosition.y + (@second.length + 50) * Math.sin((6.0*i - 90.0)*DEG2RAD) - 10/2,
      #          10,
      #          GRAY)
    end

    # Draw hand seconds
    DrawRectanglePro(Rectangle.new( position.x,
                                    position.y,
                                    @second.length,
                                    @second.thickness ),
                     Vector2.new( 0.0, @second.thickness/2.0 ),
                     @second.angle,
                     @second.color)

    # Draw hand minutes
    DrawRectanglePro(Rectangle.new( position.x,
                                    position.y,
                                    @minute.length,
                                    @minute.thickness ),
                     Vector2.new( 0.0, @minute.thickness/2.0 ),
                     @minute.angle,
                     @minute.color)

    # Draw hand hours
    DrawRectanglePro(Rectangle.new( position.x,
                                    position.y,
                                    @hour.length,
                                    @hour.thickness ),
                     Vector2.new( 0.0, @hour.thickness/2.0 ),
                     @hour.angle,
                     @hour.color)
  end

  def drawDigital(position)
    # Draw clock using custom 7-segments display (made of shapes)
    drawDisplayValue(Vector2.new( position.x,       position.y ), @hour.value / 10, RED, Fade(LIGHTGRAY, 0.3))
    drawDisplayValue(Vector2.new( position.x + 120, position.y ), @hour.value % 10, RED, Fade(LIGHTGRAY, 0.3))

    DrawCircle(position.x + 240, position.y +  70, 12, (@second.value % 2) ? RED : Fade(LIGHTGRAY, 0.3))
    DrawCircle(position.x + 240, position.y + 150, 12, (@second.value % 2) ? RED : Fade(LIGHTGRAY, 0.3))

    drawDisplayValue(Vector2.new( position.x + 260, position.y ), @minute.value / 10, RED, Fade(LIGHTGRAY, 0.3))
    drawDisplayValue(Vector2.new( position.x + 380, position.y ), @minute.value % 10, RED, Fade(LIGHTGRAY, 0.3))

    DrawCircle(position.x + 500, position.y +  70, 12, (@second.value % 2) ? RED : Fade(LIGHTGRAY, 0.3))
    DrawCircle(position.x + 500, position.y + 150, 12, (@second.value % 2) ? RED : Fade(LIGHTGRAY, 0.3))

    drawDisplayValue(Vector2.new( position.x + 520, position.y ), @second.value / 10, RED, Fade(LIGHTGRAY, 0.3))
    drawDisplayValue(Vector2.new( position.x + 640, position.y ), @second.value % 10, RED, Fade(LIGHTGRAY, 0.3))
  end

  def drawDisplayValue(position, value, colorOn, colorOff)
    case value
    when 0 then draw7SDisplay(position, 0b00111111, colorOn, colorOff)
    when 1 then draw7SDisplay(position, 0b00000110, colorOn, colorOff)
    when 2 then draw7SDisplay(position, 0b01011011, colorOn, colorOff)
    when 3 then draw7SDisplay(position, 0b01001111, colorOn, colorOff)
    when 4 then draw7SDisplay(position, 0b01100110, colorOn, colorOff)
    when 5 then draw7SDisplay(position, 0b01101101, colorOn, colorOff)
    when 6 then draw7SDisplay(position, 0b01111101, colorOn, colorOff)
    when 7 then draw7SDisplay(position, 0b00000111, colorOn, colorOff)
    when 8 then draw7SDisplay(position, 0b01111111, colorOn, colorOff)
    when 9 then draw7SDisplay(position, 0b01101111, colorOn, colorOff)
    else
      raise "bad value? '#{value.inspect}'"
    end
  end

  def draw7SDisplay(position, segments, colorOn, colorOff)
    segmentLen = 60
    segmentThick = 20
    offsetYAdjust = segmentThick * 0.3  # HACK: Adjust gap space between segment limits

    # Segment A
    drawDisplaySegment(Vector2.new( position.x + segmentThick + segmentLen/2.0,
                                    position.y + segmentThick ),
                       segmentLen, segmentThick, false, ((segments & 0b00000001) > 0) ? colorOn : colorOff)
    # Segment B
    drawDisplaySegment(Vector2.new( position.x + segmentThick + segmentLen + segmentThick/2.0,
                                    position.y + 2*segmentThick + segmentLen/2.0 - offsetYAdjust ),
                       segmentLen, segmentThick, true, ((segments & 0b00000010) > 0) ? colorOn : colorOff)
    # Segment C
    drawDisplaySegment(Vector2.new( position.x + segmentThick + segmentLen + segmentThick/2.0,
                                    position.y + 4*segmentThick + segmentLen + segmentLen/2.0 - 3*offsetYAdjust ),
                       segmentLen, segmentThick, true, ((segments & 0b00000100) > 0) ? colorOn : colorOff)
    # Segment D
    drawDisplaySegment(Vector2.new( position.x + segmentThick + segmentLen/2.0,
                                    position.y + 5*segmentThick + 2*segmentLen - 4*offsetYAdjust ),
                       segmentLen, segmentThick, false, ((segments & 0b00001000) > 0) ? colorOn : colorOff)
    # Segment E
    drawDisplaySegment(Vector2.new( position.x + segmentThick/2.0,
                                    position.y + 4*segmentThick + segmentLen + segmentLen/2.0 - 3*offsetYAdjust ),
                       segmentLen, segmentThick, true, ((segments & 0b00010000) > 0) ? colorOn : colorOff)
    # Segment F
    drawDisplaySegment(Vector2.new( position.x + segmentThick/2.0,
                                    position.y + 2*segmentThick + segmentLen/2.0 - offsetYAdjust ),
                       segmentLen, segmentThick, true, ((segments & 0b00100000) > 0) ? colorOn : colorOff)
    # Segment G
    drawDisplaySegment(Vector2.new( position.x + segmentThick + segmentLen/2.0,
                                    position.y + 3*segmentThick + segmentLen - 2*offsetYAdjust ),
                       segmentLen, segmentThick, false, ((segments & 0b01000000) > 0) ? colorOn : colorOff)
  end

  def drawDisplaySegment(center, length, thick, vertical, color)
    if !vertical
      # Horizontal segment points
      #
      #   3___________________________5
      #  /                             \
      # /1             x               6\
      # \                               /
      #  \2___________________________4/
      #

      segmentPointsH = [
        Vector2.new( center.x - length/2.0 - thick/2.0,  center.y ),  # Point 1
        Vector2.new( center.x - length/2.0,  center.y + thick/2.0 ),  # Point 2
        Vector2.new( center.x - length/2.0,  center.y - thick/2.0 ),  # Point 3
        Vector2.new( center.x + length/2.0,  center.y + thick/2.0 ),  # Point 4
        Vector2.new( center.x + length/2.0,  center.y - thick/2.0 ),  # Point 5
        Vector2.new( center.x + length/2.0 + thick/2.0,  center.y )   # Point 6
      ]

      DrawTriangleStrip(segmentPointsH, 6, color)
    else
      # Vertical segment points
      segmentPointsV = [
        Vector2.new( center.x,  center.y - length/2.0 - thick/2.0 ),   # Point 1
        Vector2.new( center.x - thick/2.0, center.y - length/2.0 ),    # Point 2
        Vector2.new( center.x + thick/2.0, center.y - length/2.0 ),    # Point 3
        Vector2.new( center.x - thick/2.0, center.y + length/2.0 ),    # Point 4
        Vector2.new( center.x + thick/2.0, center.y + length/2.0 ),    # Point 5
        Vector2.new( center.x,  center.y + length.to_f/2 + thick/2.0 ) # Point 6
      ]

      DrawTriangleStrip(segmentPointsV, 6, color)
    end
  end
end

clockMode = CLOCK_DIGITAL

# Initialize clock
# NOTE: Includes visual info for anlaog clock
clock = Clock.new
clock.second.angle = 45
clock.second.length = 140
clock.second.thickness = 3
clock.second.color.copy MAROON

clock.minute.angle = 10
clock.minute.length = 130
clock.minute.thickness = 7
clock.minute.color.copy DARKGRAY

clock.hour.angle = 0
clock.hour.length = 100
clock.hour.thickness = 7
clock.hour.color.copy BLACK

SetTargetFPS(60)

until WindowShouldClose()
  if IsKeyPressed(KEY_SPACE)
    # Toggle clock mode
    if clockMode == CLOCK_DIGITAL
      clockMode = CLOCK_ANALOG
    elsif clockMode == CLOCK_ANALOG
      clockMode = CLOCK_DIGITAL
    end
  end

  clock.update!  # Update clock required data: value and angle

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw clock in selected mode
    if clockMode == CLOCK_ANALOG
      clock.drawAnalog(Vector2.new( 400, 240 ))
    elsif clockMode == CLOCK_DIGITAL
      clock.drawDigital(Vector2.new( 30, 60 ))

      # Draw clock using default raylib font
      # Get pointer to formated clock time string
      # WARNING: Pointing to an internal static string that is reused between TextFormat() calls
      # RUBY NOTE: Replaced use of TextFormat with String#% (sprintf)
      clockTime = "%02i:%02i:%02i" % [clock.hour.value, clock.minute.value, clock.second.value]
      DrawText(clockTime, GetScreenWidth()/2 - MeasureText(clockTime, 150)/2, 300, 150, BLACK)
    end

    DrawText("Press [SPACE] to switch clock mode: %s" % ((clockMode == CLOCK_DIGITAL) ? "DIGITAL CLOCK" : "ANALOGUE CLOCK"), 10, 10, 20, DARKGRAY)

  end
end

CloseWindow()
