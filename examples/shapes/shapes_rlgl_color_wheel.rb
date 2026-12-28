#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

# The minimum/maximum points the circle can have
pointsMin = 3
pointsMax = 256

# The current number of points and the radius of the circle
triangleCount = 64
pointScale = 150.0

# Slider value, literally maps to value in HSV
value = 1.0.to_mut

# The center of the screen
center = Vector2.new( screenWidth/2.0, screenHeight/2.0 )
# The location of the color wheel
circlePosition = center.dup

# The currently selected color
color = Color.new( 255, 255, 255, 255 )

# Indicates if the slider is being clicked
sliderClicked = false

# Indicates if the current color going to be updated, as well as the handle position
settingColor = false

# How the color wheel will be rendered
renderType = RL_TRIANGLES

# Enable anti-aliasing
SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shapes] example - rlgl color wheel")

SetTargetFPS(60)

vec2_1d025 = Vector2.new( 1.025, 1.025 )
vec2_0d975 = Vector2.new( 0.975, 0.975 )

vec2_8  = Vector2.new( 8.0, 8.0 )
vec2_64 = Vector2.new( 64.0, 64.0 )

rec_8_8_64_64 = Rectangle.new( 8.0, 8.0, 64.0, 64.0 )

until WindowShouldClose()
  wheel = GetMouseWheelMove().round(half: :up)
  triangleCount = Clamp(triangleCount, pointsMin, pointsMax).to_i

  sliderRectangle = Rectangle.new( 42.0, 16.0 + 64.0 + 45.0, 64.0, 16.0 )
  mousePosition = GetMousePosition()

  # Checks if the user is hovering over the value slider
  sliderHover = (mousePosition.x >= sliderRectangle.x && mousePosition.y >= sliderRectangle.y && mousePosition.x < sliderRectangle.x + sliderRectangle.width && mousePosition.y < sliderRectangle.y + sliderRectangle.height)

  # Copy color as hex
  if IsKeyDown(KEY_LEFT_CONTROL) && IsKeyDown(KEY_C)
    if IsKeyPressed(KEY_C)
      SetClipboardText(TextFormat("#%02X%02X%02X", color.r, color.g, color.b))
    end
  end

  # Scale up the color wheel, adjusting the handle visually
  if IsKeyDown(KEY_UP)
    pointScale *= 1.025

    if pointScale > screenHeight/2.0
      pointScale = screenHeight/2.0
    else
      circlePosition = ((circlePosition - center) * vec2_1d025) + center
    end
  end

  # Scale down the wheel, adjusting the handle visually
  if IsKeyDown(KEY_DOWN)
    pointScale *= 0.975

    if pointScale < 32.0
      pointScale = 32.0
    else
      circlePosition = ((circlePosition - center) * vec2_0d975) + center
    end

    distance = Vector2Distance(center, circlePosition) / pointScale
    angle = (Vector2Angle(Vector2.new( 0.0, -pointScale ), (center - circlePosition)) / Math::PI + 1.0) / 2.0

    if distance > 1.0
      circlePosition = Vector2.new( Math.sin(angle*(Math::PI*2.0))*pointScale,
                                   -Math.cos(angle*(Math::PI*2.0))*pointScale ) + center
    end
  end

  # Checks if the user clicked on the color wheel
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && Vector2Distance(GetMousePosition(), center) <= pointScale + 10.0
    settingColor = true
  end

  # Update flag when mouse button is released
  settingColor = false if IsMouseButtonReleased(MOUSE_BUTTON_LEFT)

  # Check if the user clicked/released the slider for the color's value
  sliderClicked = true  if sliderHover   && IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
  sliderClicked = false if sliderClicked && IsMouseButtonReleased(MOUSE_BUTTON_LEFT)

  # Update render mode accordingly
  renderType = RL_LINES     if IsKeyPressed(KEY_SPACE)
  renderType = RL_TRIANGLES if IsKeyReleased(KEY_SPACE)

  # If the slider or the wheel was clicked, update the current color
  if settingColor || sliderClicked
    circlePosition = GetMousePosition() if settingColor

    distance = Vector2Distance(center, circlePosition) / pointScale

    angle = (Vector2Angle(Vector2.new( 0.0, -pointScale ), (center - circlePosition)) / Math::PI + 1.0) / 2.0
    
    if settingColor && distance > 1.0
      circlePosition = Vector2.new(  Math.sin(angle*(Math::PI*2.0))*pointScale,
                                    -Math.cos(angle*(Math::PI* 2.0))*pointScale ) + center
    end

    angle360 = angle * 360.0
    valueActual = Clamp(distance, 0.0, 1.0)
    color = ColorLerp(Color.new( value*255.0,
                                 value*255.0,
                                 value*255.0,
                                 255 ),
                      ColorFromHSV(angle360,
                                   Clamp(distance, 0.0, 1.0),
                                   1.0),
                      valueActual)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)
    # `Begin rendering color wheel
    rlBegin(renderType) do
      triangleCount.times do |i|
        angleOffset = ((Math::PI*2.0)/triangleCount)
        angle = angleOffset*i.to_f
        angleOffsetCalculated = (i.to_f + 1)*angleOffset
        scale = Vector2.new( pointScale, pointScale )

        offset  = Vector2.new( Math.sin(angle), -Math.cos(angle) ) * scale
        offset2 = Vector2.new( Math.sin(angleOffsetCalculated), -Math.cos(angleOffsetCalculated) ) * scale

        position  = center + offset
        position2 = center + offset2

        angleNonRadian       = (angle/(2.0 * Math::PI)) * 360.0
        angleNonRadianOffset = (angleOffset/(2.0*Math::PI)) * 360.0

        currentColor = ColorFromHSV(angleNonRadian, 1.0, 1.0);
        offsetColor  = ColorFromHSV(angleNonRadian + angleNonRadianOffset, 1.0, 1.0);

        # Input vertices differently depending on mode
        if renderType == RL_TRIANGLES
          # RL_TRIANGLES expects three vertices per triangle
          rlColor4ub(currentColor.r, currentColor.g, currentColor.b, currentColor.a)
          rlVertex2f(position.x, position.y)
          rlColor4f(value, value, value, 1.0)
          rlVertex2f(center.x, center.y)
          rlColor4ub(offsetColor.r, offsetColor.g, offsetColor.b, offsetColor.a)
          rlVertex2f(position2.x, position2.y)
        elsif renderType == RL_LINES
          # RL_LINES expects two vertices per line
          rlColor4ub(currentColor.r, currentColor.g, currentColor.b, currentColor.a)
          rlVertex2f(position.x, position.y)
          rlColor4ub(WHITE.r, WHITE.g, WHITE.b, WHITE.a)
          rlVertex2f(center.x, center.y)

          rlVertex2f(center.x, center.y)
          rlColor4ub(offsetColor.r, offsetColor.g, offsetColor.b, offsetColor.a)
          rlVertex2f(position2.x, position2.y)

          rlVertex2f(position2.x, position2.y)
          rlColor4ub(currentColor.r, currentColor.g, currentColor.b, currentColor.a)
          rlVertex2f(position.x, position.y)
        end
      end
    end

    # Make the handle slightly more visible overtop darker colors
    handleColor = BLACK

    if Vector2Distance(center, circlePosition) / pointScale <= 0.5 && value <= 0.5
      handleColor = DARKGRAY
    end

    # Draw the color handle
    DrawCircleLinesV(circlePosition, 4.0, handleColor)

    # Draw the color in a preview, with a darkened outline.
    DrawRectangleV(vec2_8, vec2_64, color)
    DrawRectangleLinesEx(rec_8_8_64_64, 2.0, ColorLerp(color, BLACK, 0.5))

    # Draw current color as hex and decimal
    DrawText("#%02X%02X%02X\n(%d, %d, %d)" % [color.r, color.g, color.b, color.r, color.g, color.b], 8, 8 + 64 + 8, 20, DARKGRAY)

    # Update the visuals for the copying text
    copyColor = DARKGRAY
    offset = 0
    if IsKeyDown(KEY_LEFT_CONTROL) && IsKeyDown(KEY_C)
      copyColor = DARKGREEN
      offset = 4
    end

    # Draw the copying text
    DrawText("press ctrl+c to copy!", 8, 425 - offset, 20, copyColor)

    # Display the number of rendered triangles
    DrawText("triangle count: %d" % triangleCount, 8, 395, 20, DARKGRAY)

    # Slider to change color's value
    GuiSliderBar(sliderRectangle, "value: ", "", value, 0.0, 1.0)

    # Draw FPS next to outlined color preview
    DrawFPS(64 + 16, 8)
  end
end

CloseWindow()
