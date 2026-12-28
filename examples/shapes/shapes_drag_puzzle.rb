#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

class Circle
  attr_reader :center
  attr_accessor :radius
  def initialize(x, y, r)
    @center = Vector2.new(x, y)
    @radius = r
  end
end

class Triangle
  attr_reader :v1, :v2, :v3
  def initialize(a, b, c)
    @v1 = Vector2.new(*a)
    @v2 = Vector2.new(*b)
    @v3 = Vector2.new(*c)
  end  
end

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - outline thickness")

# Rectangle
rec = Rectangle.new( screenWidth/2 - 250, screenHeight/2 + 50, 100.0, 100.0 )
recArea = Rectangle.new( screenWidth/2 - 60, screenHeight/2 - 110, 110.0, 110.0 )
recPickedUp = false

# Circle
circ = Circle.new( screenWidth/2, screenHeight/2 + 100, 50.0 )
circArea = Circle.new( screenWidth/2 - 195, screenHeight/2 - 55, 55.0 )
circPickedUp = false

# Triangle
tri = Triangle.new( [ 600, 282 ], [ 550, 369 ], [ 650, 369 ] )
triArea = Triangle.new( [ 600, 115 ], [ 540, 222 ], [ 660, 222 ] )
triPickedUp = false

mouseOffset = Vector2.zero    # Stores the offset of the mouse relative to the object's pivot point

SetTargetFPS(60)

while !WindowShouldClose()
  mousePosition = GetMousePosition()
  recPlaced = false
  circPlaced = false
  triPlaced = false

  # Detect object pickup input
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && CheckCollisionPointRec(mousePosition, rec)
    recPickedUp = true
    mouseOffset.set( rec.x - mousePosition.x, rec.y - mousePosition.y )
  elsif IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && CheckCollisionPointCircle(mousePosition, circ.center, circ.radius)
    circPickedUp = true
    mouseOffset.set( circ.center.x - mousePosition.x, circ.center.y - mousePosition.y )
  elsif IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && CheckCollisionPointTriangle(mousePosition, tri.v1, tri.v2, tri.v3)
    triPickedUp = true
    # Uses v1 as the pivot point
    mouseOffset.set( tri.v1.x - mousePosition.x, tri.v1.y - mousePosition.y )
  end

  # Detect object drop input
  if IsMouseButtonReleased(MOUSE_BUTTON_LEFT) && recPickedUp
    recPickedUp = false
  elsif IsMouseButtonReleased(MOUSE_BUTTON_LEFT) && circPickedUp
    circPickedUp = false
  elsif IsMouseButtonReleased(MOUSE_BUTTON_LEFT) && triPickedUp
    triPickedUp = false
  end

  # Rectangle update
  if recPickedUp
    rec.x = mousePosition.x + mouseOffset.x
    rec.y = mousePosition.y + mouseOffset.y
  end
  recCol = GetCollisionRec(recArea, rec)
  if (recCol.width == rec.width) && (recCol.height == rec.height)
    recPlaced = true
  end

  # Circle update
  if circPickedUp
    circ.center.x = mousePosition.x + mouseOffset.x
    circ.center.y = mousePosition.y + mouseOffset.y
  end
  if Vector2Distance(circ.center, circArea.center) < (circArea.radius - circ.radius)
    circPlaced = true
  end

  # Triangle update
  if triPickedUp
    v2Offset = Vector2.new( tri.v2.x - tri.v1.x, tri.v2.y - tri.v1.y )
    v3Offset = Vector2.new( tri.v3.x - tri.v1.x, tri.v3.y - tri.v1.y )

    tri.v1.set( mousePosition.x + mouseOffset.x, mousePosition.y + mouseOffset.y )
    tri.v2.set( tri.v1.x + v2Offset.x, tri.v1.y + v2Offset.y )
    tri.v3.set( tri.v1.x + v3Offset.x, tri.v1.y + v3Offset.y )
  end
  if ( CheckCollisionPointTriangle(tri.v1, triArea.v1, triArea.v2, triArea.v3) &&
       CheckCollisionPointTriangle(tri.v2, triArea.v1, triArea.v2, triArea.v3) &&
       CheckCollisionPointTriangle(tri.v2, triArea.v1, triArea.v2, triArea.v3) )
    triPlaced = true
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawRectangleLinesEx(recArea, 2.0, recPlaced ? GREEN : RED)
    DrawCircleLinesEx(circArea.center, circArea.radius, 2.0, circPlaced ? GREEN : RED)
    DrawTriangleLinesEx(triArea.v1, triArea.v2, triArea.v3, 2.0, triPlaced ? GREEN : RED)

    # Draws objects that are not picked up first
    DrawTriangle(tri.v1, tri.v2, tri.v3, VIOLET) if !triPickedUp
    DrawCircleV(circ.center, circ.radius, BLUE) if !circPickedUp
    DrawRectangleRec(rec, ORANGE) if !recPickedUp
          
    # Draws the object that is being dragged on top of others
    DrawTriangle(tri.v1, tri.v2, tri.v3, VIOLET) if triPickedUp
    DrawCircleV(circ.center, circ.radius, BLUE) if circPickedUp
    DrawRectangleRec(rec, ORANGE) if recPickedUp

    DrawText("Use mouse to drag and drop the objects into the right spot!", 10, 10, 20, GRAY)
  end
end

CloseWindow()
