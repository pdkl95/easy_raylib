#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

COLOR_FILLED = DARKBLUE
COLOR_OUTLINE = YELLOW

SHAPE_SPACING = 14.0
SHAPE_SIZE = 46.0
BOX_SPACING = 10.0

MOUSE_CAMERA_ZOOM_SPEED = 0.3
KEYBOARD_CAMERA_MOVE_SPEED = 10.0
KEYBOARD_CAMERA_ZOOM_SPEED = 0.1

CAMERA_ZOOM_MIN = 0.1
CAMERA_ZOOM_MAX = 1000.0

# The shapes are ordered according to their order in this enum, left to right
ORDER_RECTANGLE         = 0
ORDER_RECTANGLE_ROUNDED = 1
ORDER_CIRCLE            = 2
ORDER_ELLIPSE           = 3
ORDER_CIRCLE_SECTOR     = 4
ORDER_RING              = 5
ORDER_TRIANGLE          = 6
ORDER_POLYGON           = 7
COUNT_SHAPES            = 8

# The line style groups are ordered according to their order in this enum, top to bottom
ORDER_LINES           = 0
ORDER_LINES_EX_WORLD  = 1
ORDER_LINES_EX_SCREEN = 2

BOX_WIDTH  = (SHAPE_SIZE*COUNT_SHAPES + SHAPE_SPACING*(COUNT_SHAPES - 1) + BOX_SPACING * 2.0)
BOX_HEIGHT = (SHAPE_SIZE + BOX_SPACING * 2.0)

BACKGROUND_COLOR = Color.new( 50, 50, 55, 255 )

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - outline testbed")

camera = Camera2D.new( zoom: 1 )

# User configurable options while running the program.
lineOpacity          = 130.to_mut
lineThickness        =   4.0.to_mut
rectangleRoundness   =   0.4.to_mut
rectangleSegments    =   9.to_mut
ellipseRadiusY       =   0.5.to_mut
circleStartAngle     =  20.0.to_mut
circleEndAngle       = 270.0.to_mut
circleSegments       =  36.to_mut
ringInnerRadiusScale =   0.3.to_mut
polygonSides         =   6.to_mut

disableMouseControl = false

optionsBackground = Rectangle.new( 510, 0, 290, 450 )

zoomPoint = Vector2.new(
  (screenWidth - optionsBackground.width) / 2.0,
  screenHeight.to_f / 2.0)

GuiSetStyle(LABEL, TEXT_COLOR_NORMAL, ColorToInt(WHITE))

SetTargetFPS(60)

while !WindowShouldClose()
  mousePosScreen = GetMousePosition()
  mouseWheelVec = GetMouseWheelMoveV()

  if (IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && CheckCollisionPointRec(mousePosScreen, optionsBackground))
    disableMouseControl = true
  end

  if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
    disableMouseControl = false
  end

  if !disableMouseControl
    if mouseWheelVec.y != 0.0
      prevWorldZoomPoint = GetScreenToWorld2D(zoomPoint, camera)

      camera.zoom *= 2.0 ** (MOUSE_CAMERA_ZOOM_SPEED * mouseWheelVec.y) # Constant zoom rate
      camera.zoom = Clamp(camera.zoom, CAMERA_ZOOM_MIN, CAMERA_ZOOM_MAX)

      worldZoomPoint = GetScreenToWorld2D(zoomPoint, camera)
      camera.target = camera.target + (prevWorldZoomPoint - worldZoomPoint)
    end

    if IsMouseButtonDown(MOUSE_BUTTON_LEFT)
      mouseDelta = GetMouseDelta()
      camera.target.x -= mouseDelta.x / camera.zoom
      camera.target.y -= mouseDelta.y / camera.zoom

      mouseMaxX = optionsBackground.x.to_i
      mouseMaxY = screenHeight

      newX = mousePosScreen.x.to_i
      newY = mousePosScreen.y.to_i

      # In C, the '%' operator computes the remainder, we want the modulus
      newX = (newX.remainder(mouseMaxX) + mouseMaxX).remainder(mouseMaxX)
      newY = (newY.remainder(mouseMaxY) + mouseMaxY).remainder(mouseMaxY)

      if (newX != mousePosScreen.x.to_i) || (newY != mousePosScreen.y.to_i)
        SetMousePosition(newX, newY)
      end
    end
  end

  camera.target.x -= KEYBOARD_CAMERA_MOVE_SPEED / camera.zoom if IsKeyDown(KEY_A)
  camera.target.x += KEYBOARD_CAMERA_MOVE_SPEED / camera.zoom if IsKeyDown(KEY_D)
  camera.target.y -= KEYBOARD_CAMERA_MOVE_SPEED / camera.zoom if IsKeyDown(KEY_W)
  camera.target.y += KEYBOARD_CAMERA_MOVE_SPEED / camera.zoom if IsKeyDown(KEY_S)

  if IsKeyDown(KEY_UP)
    prevWorldZoomPoint = GetScreenToWorld2D(zoomPoint, camera)

    camera.zoom *= 2.0 ** KEYBOARD_CAMERA_ZOOM_SPEED
    camera.zoom = Clamp(camera.zoom, CAMERA_ZOOM_MIN, CAMERA_ZOOM_MAX)

    worldZoomPoint = GetScreenToWorld2D(zoomPoint, camera)
    camera.target = camera.target + (prevWorldZoomPoint - worldZoomPoint)
  end
  if IsKeyDown(KEY_DOWN)
    prevWorldZoomPoint = GetScreenToWorld2D(zoomPoint, camera)

    camera.zoom *= 2.0 ** -KEYBOARD_CAMERA_ZOOM_SPEED
    camera.zoom = Clamp(camera.zoom, CAMERA_ZOOM_MIN, CAMERA_ZOOM_MAX)

    worldZoomPoint = GetScreenToWorld2D(zoomPoint, camera)
    camera.target = camera.target + (prevWorldZoomPoint - worldZoomPoint)
  end

  if IsKeyPressed(KEY_Z)
    zoomPoint = Vector2.new((screenWidth.to_f - optionsBackground.width) / 2.0,
                            screenHeight.to_f / 2.0 )
    prevWorldZoomPoint = GetScreenToWorld2D(zoomPoint, camera)

    camera.zoom = 1.0

    worldZoomPoint = GetScreenToWorld2D(zoomPoint, camera);
    camera.target = camera.target + (prevWorldZoomPoint - worldZoomPoint)
  end

  camera.target.set(0.0, 0.0) if IsKeyPressed(KEY_C)

  BeginDrawing() do
    ClearBackground(BACKGROUND_COLOR)

    colorOutline = COLOR_OUTLINE.dup
    colorOutline.a = lineOpacity

    BeginMode2D(camera) do
      shapeOffset = BOX_SPACING * 2.0
      shapePaddingX = SHAPE_SIZE + SHAPE_SPACING
      shapePaddingY = SHAPE_SIZE + SHAPE_SPACING + BOX_SPACING*2.0

      radiusX = SHAPE_SIZE / 2.0
      radiusY = radiusX * ellipseRadiusY

      ringOuterRadius = SHAPE_SIZE / 2.0
      ringInnerRadius = ringOuterRadius * ringInnerRadiusScale

      triangleVertex0Offset = Vector2.new( 0.0, SHAPE_SIZE * 0.8 )
      triangleVertex1Offset = Vector2.new( SHAPE_SIZE * 0.6, SHAPE_SIZE )
      triangleVertex2Offset = Vector2.new( SHAPE_SIZE, 0.0 )


      # ----------------------------------------
      # Draw*Lines()
      posY = shapeOffset + (shapePaddingY * ORDER_LINES)

      # Rectangle
      posX = shapeOffset + (shapePaddingX * ORDER_RECTANGLE)
      DrawRectangleRec(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), COLOR_FILLED)
      DrawRectangleLines(posX, posY, SHAPE_SIZE, SHAPE_SIZE, colorOutline)

      # Rectangle Rounded
      posX = shapeOffset + (shapePaddingX * ORDER_RECTANGLE_ROUNDED)
      DrawRectangleRounded(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), rectangleRoundness, rectangleSegments, COLOR_FILLED)
      DrawRectangleRoundedLines(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), rectangleRoundness, rectangleSegments, colorOutline)

      # Circle
      posX = shapeOffset + (shapePaddingX * ORDER_CIRCLE)
      DrawCircleV(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE/2.0 ), radiusX, COLOR_FILLED)
      DrawCircleLinesV(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, colorOutline)

      # Ellipse
      posX = shapeOffset + shapePaddingX*ORDER_ELLIPSE;
      DrawEllipseV(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, radiusY, COLOR_FILLED)
      DrawEllipseLinesV(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, radiusY, colorOutline)

      # Circle Sector
      posX = shapeOffset + (shapePaddingX * ORDER_CIRCLE_SECTOR)
      DrawCircleSector(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, circleStartAngle, circleEndAngle, circleSegments, COLOR_FILLED)
      DrawCircleSectorLines(Vector2.new( posX + SHAPE_SIZE/2.0, posY + SHAPE_SIZE/2.0 ), radiusX, circleStartAngle, circleEndAngle, circleSegments, colorOutline)

      # Ring
      posX = shapeOffset + (shapePaddingX * ORDER_RING)
      DrawRing(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), ringInnerRadius, ringOuterRadius, circleStartAngle, circleEndAngle, circleSegments, COLOR_FILLED)
      DrawRingLines(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), ringInnerRadius, ringOuterRadius, circleStartAngle, circleEndAngle, circleSegments, colorOutline)

      # Triangle
      posX = shapeOffset + (shapePaddingX * ORDER_TRIANGLE)
      DrawTriangle(Vector2.new( posX + triangleVertex0Offset.x, posY + triangleVertex0Offset.y ),
                   Vector2.new( posX + triangleVertex1Offset.x, posY + triangleVertex1Offset.y ),
                   Vector2.new( posX + triangleVertex2Offset.x, posY + triangleVertex2Offset.y ),
                   COLOR_FILLED)
      DrawTriangleLines(Vector2.new( posX + triangleVertex0Offset.x, posY + triangleVertex0Offset.y ),
                        Vector2.new( posX + triangleVertex1Offset.x, posY + triangleVertex1Offset.y ),
                        Vector2.new( posX + triangleVertex2Offset.x, posY + triangleVertex2Offset.y ),
                        colorOutline)

      # Polygon
      posX = shapeOffset + (shapePaddingX * ORDER_POLYGON)
      DrawPoly(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), polygonSides, radiusX, 0.0, COLOR_FILLED)
      DrawPolyLines(Vector2.new( posX + SHAPE_SIZE/2.0, posY + SHAPE_SIZE/2.0 ), polygonSides, radiusX, 0.0, colorOutline)

      # Group the shapes
      GuiGroupBox(Rectangle.new( shapeOffset - BOX_SPACING, posY - BOX_SPACING, BOX_WIDTH, BOX_HEIGHT ), "Draw*Lines()")
      # ----------------------------------------

      # ----------------------------------------
      # Draw*LinesEx() with world space pixel thickness
      posY = shapeOffset + (shapePaddingY * ORDER_LINES_EX_WORLD)

      # Rectangle
      posX = shapeOffset + (shapePaddingX * ORDER_RECTANGLE)
      DrawRectangleRec(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), COLOR_FILLED)
      DrawRectangleLinesEx(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), lineThickness, colorOutline)

      # Rectangle Rounded
      posX = shapeOffset + (shapePaddingX * ORDER_RECTANGLE_ROUNDED)
      DrawRectangleRounded(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), rectangleRoundness, rectangleSegments, COLOR_FILLED)
      DrawRectangleRoundedLinesEx(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), rectangleRoundness, rectangleSegments, lineThickness, colorOutline)

      # Circle
      posX = shapeOffset + (shapePaddingX * ORDER_CIRCLE)
      DrawCircleV(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, COLOR_FILLED)
      DrawCircleLinesEx(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, lineThickness, colorOutline)

      # Ellipse
      posX = shapeOffset + (shapePaddingX * ORDER_ELLIPSE)
      DrawEllipseV(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, radiusY, COLOR_FILLED)
      DrawEllipseLinesEx(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, radiusY, lineThickness, colorOutline)

      # Circle Sector
      posX = shapeOffset + (shapePaddingX * ORDER_CIRCLE_SECTOR)
      DrawCircleSector(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, circleStartAngle, circleEndAngle, circleSegments, COLOR_FILLED)
      DrawCircleSectorLinesEx(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, circleStartAngle, circleEndAngle, circleSegments, lineThickness, colorOutline)

      # Ring
      posX = shapeOffset + (shapePaddingX * ORDER_RING)
      DrawRing(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), ringInnerRadius, ringOuterRadius, circleStartAngle, circleEndAngle, circleSegments, COLOR_FILLED)
      DrawRingLinesEx(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), ringInnerRadius, ringOuterRadius, circleStartAngle, circleEndAngle, circleSegments, lineThickness, colorOutline)

      # Triangle
      posX = shapeOffset + shapePaddingX*ORDER_TRIANGLE;
      DrawTriangle(Vector2.new( posX + triangleVertex0Offset.x, posY + triangleVertex0Offset.y ),
                   Vector2.new( posX + triangleVertex1Offset.x, posY + triangleVertex1Offset.y ),
                   Vector2.new( posX + triangleVertex2Offset.x, posY + triangleVertex2Offset.y ),
                   COLOR_FILLED)
      DrawTriangleLinesEx(Vector2.new( posX + triangleVertex0Offset.x, posY + triangleVertex0Offset.y ),
                          Vector2.new( posX + triangleVertex1Offset.x, posY + triangleVertex1Offset.y ),
                          Vector2.new( posX + triangleVertex2Offset.x, posY + triangleVertex2Offset.y ),
                          lineThickness, colorOutline)

      # Polygon
      posX = shapeOffset + (shapePaddingX * ORDER_POLYGON)
      DrawPoly(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), polygonSides, radiusX, 0.0, COLOR_FILLED)
      DrawPolyLinesEx(Vector2.new( posX + SHAPE_SIZE/2.0, posY + SHAPE_SIZE/2.0 ), polygonSides, radiusX, 0.0, lineThickness, colorOutline)

      # Group the shapes
      GuiGroupBox(Rectangle.new( shapeOffset - BOX_SPACING, posY - BOX_SPACING, BOX_WIDTH, BOX_HEIGHT ), "Draw*LinesEx() with *world space* pixel thickness")
      # ----------------------------------------

      # ----------------------------------------
      # Draw*LinesEx() with screen space pixel thickness
      posY = shapeOffset + (shapePaddingY * ORDER_LINES_EX_SCREEN)

      constantThickness = lineThickness / camera.zoom

      # Rectangle
      posX = shapeOffset + (shapePaddingX * ORDER_RECTANGLE)
      DrawRectangleRec(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), COLOR_FILLED)
      DrawRectangleLinesEx(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), constantThickness, colorOutline)

      # Rectangle Rounded
      posX = shapeOffset + (shapePaddingX * ORDER_RECTANGLE_ROUNDED)
      DrawRectangleRounded(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), rectangleRoundness, rectangleSegments, COLOR_FILLED)
      DrawRectangleRoundedLinesEx(Rectangle.new( posX, posY, SHAPE_SIZE, SHAPE_SIZE ), rectangleRoundness, rectangleSegments, constantThickness, colorOutline)

      # Circle
      posX = shapeOffset + (shapePaddingX * ORDER_CIRCLE)
      DrawCircleV(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, COLOR_FILLED)
      DrawCircleLinesEx(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, constantThickness, colorOutline)

      # Ellipse
      posX = shapeOffset + (shapePaddingX * ORDER_ELLIPSE)
      DrawEllipseV(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, radiusY, COLOR_FILLED)
      DrawEllipseLinesEx(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, radiusY, constantThickness, colorOutline)

      # Circle Sector
      posX = shapeOffset + (shapePaddingX * ORDER_CIRCLE_SECTOR)
      DrawCircleSector(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, circleStartAngle, circleEndAngle, circleSegments, COLOR_FILLED)
      DrawCircleSectorLinesEx(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), radiusX, circleStartAngle, circleEndAngle, circleSegments, constantThickness, colorOutline)

      # Ring
      posX = shapeOffset + (shapePaddingX * ORDER_RING)
      DrawRing(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), ringInnerRadius, ringOuterRadius, circleStartAngle, circleEndAngle, circleSegments, COLOR_FILLED)
      DrawRingLinesEx(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), ringInnerRadius, ringOuterRadius, circleStartAngle, circleEndAngle, circleSegments, constantThickness, colorOutline)

      # Triangle
      posX = shapeOffset + (shapePaddingX * ORDER_TRIANGLE)
      DrawTriangle(Vector2.new( posX + triangleVertex0Offset.x, posY + triangleVertex0Offset.y ),
                   Vector2.new( posX + triangleVertex1Offset.x, posY + triangleVertex1Offset.y ),
                   Vector2.new( posX + triangleVertex2Offset.x, posY + triangleVertex2Offset.y ),
                   COLOR_FILLED)
      DrawTriangleLinesEx(Vector2.new( posX + triangleVertex0Offset.x, posY + triangleVertex0Offset.y ),
                          Vector2.new( posX + triangleVertex1Offset.x, posY + triangleVertex1Offset.y ),
                          Vector2.new( posX + triangleVertex2Offset.x, posY + triangleVertex2Offset.y ),
                          constantThickness, colorOutline)

      # Polygon
      posX = shapeOffset + (shapePaddingX * ORDER_POLYGON)
      DrawPoly(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), polygonSides, radiusX, 0.0, COLOR_FILLED)
      DrawPolyLinesEx(Vector2.new( posX + SHAPE_SIZE / 2.0, posY + SHAPE_SIZE / 2.0 ), polygonSides, radiusX, 0.0, constantThickness, colorOutline)

      # Group the shapes
      GuiGroupBox(Rectangle.new( shapeOffset - BOX_SPACING, posY - BOX_SPACING, BOX_WIDTH, BOX_HEIGHT ), "Draw*LinesEx() with *screen space* pixel thickness")
      # ----------------------------------------

    end

    DrawRectangleRec(optionsBackground, Fade(DARKGRAY, 0.75))

    DrawRectangleRec(Rectangle.new( optionsBackground.x, 360, optionsBackground.width, 90 ), Fade(BLACK, 0.4))
    DrawLineEx(Vector2.new( optionsBackground.x, 360 ), Vector2.new( optionsBackground.x + optionsBackground.width, 360 ), 1.0, BLACK)

    DrawText("Move with the mouse or WASD keys", optionsBackground.x + 10, 370, 10, ORANGE)
    DrawText("Zoom with the mouse or UP and DOWN keys", optionsBackground.x + 10, 390, 10, ORANGE)
    DrawText("Press C to reset position", optionsBackground.x + 10, 410, 10, ORANGE)
    DrawText("Press Z to reset zoom", optionsBackground.x + 10, 430, 10, ORANGE)

    DrawLineEx(Vector2.new( optionsBackground.x, optionsBackground.y ),
               Vector2.new( optionsBackground.x, optionsBackground.y + optionsBackground.height ),
               1.0, BLACK)

    GuiSliderBar(Rectangle.new( 605,  10, 150, 25 ), "Line Opacity"    , "%d"   % lineOpacity         , lineOpacity         ,    0  , 255   )
    GuiSliderBar(Rectangle.new( 605,  45, 150, 25 ), "Thickness"       , "%.2f" % lineThickness       , lineThickness       ,  -20.0,  40.0 )
    GuiSliderBar(Rectangle.new( 605,  80, 150, 25 ), "Rect Roundness"  , "%.2f" % rectangleRoundness  , rectangleRoundness  ,   -1.0,   2.0 )
    GuiSliderBar(Rectangle.new( 605, 115, 150, 25 ), "Rect Segments"   , "%d"   % rectangleSegments   , rectangleSegments   ,   -1  , 100   )
    GuiSliderBar(Rectangle.new( 605, 150, 150, 25 ), "Ellipse Radius Y", "%.2f" % ellipseRadiusY      , ellipseRadiusY      ,    0.0,   1.25)
    GuiSliderBar(Rectangle.new( 605, 185, 150, 25 ), "Start Angle"     , "%.2f" % circleStartAngle    , circleStartAngle    , -360.0, 360.0 )
    GuiSliderBar(Rectangle.new( 605, 220, 150, 25 ), "End Angle"       , "%.2f" % circleEndAngle      , circleEndAngle      , -360.0, 360.0 )
    GuiSliderBar(Rectangle.new( 605, 255, 150, 25 ), "Circle Segments" , "%d"   % circleSegments      , circleSegments      ,   -1  , 100   )
    GuiSliderBar(Rectangle.new( 605, 290, 150, 25 ), "Ring Radius"     , "%.2f" % ringInnerRadiusScale, ringInnerRadiusScale,   -1.0,   2.0 )
    GuiSliderBar(Rectangle.new( 605, 325, 150, 25 ), "Poly Sides"      , "%d"   % polygonSides        , polygonSides        ,   -1  , 100   )
  end
end

CloseWindow()
