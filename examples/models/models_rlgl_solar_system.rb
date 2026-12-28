#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

# Draw sphere without any matrix transformation
# NOTE: Sphere is drawn in world position ( 0, 0, 0 ) with radius 1.0f
def drawSphereBasic(color)
  rings = 16
  slices = 16

  # Make sure there is enough space in the internal render batch
  # buffer to store all required vertex, batch is reseted if required
  rlCheckRenderBatchLimit((rings + 2) * slices * 6)

  rlBegin(RL_TRIANGLES) do
    rlColor4ub(color.r, color.g, color.b, color.a)

    (rings + 2).times do |i|
      slices.times do |j|
        rlVertex3f(Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*i))*Math.sin(DEG2RAD*(j*360.0/slices)),
                   Math.sin(DEG2RAD*(270+(180.0/(rings + 1))*i)),
                   Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*i))*Math.cos(DEG2RAD*(j*360.0/slices)));
        rlVertex3f(Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*(i+1)))*Math.sin(DEG2RAD*((j+1)*360.0/slices)),
                   Math.sin(DEG2RAD*(270+(180.0/(rings + 1))*(i+1))),
                   Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*(i+1)))*Math.cos(DEG2RAD*((j+1)*360.0/slices)));
        rlVertex3f(Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*(i+1)))*Math.sin(DEG2RAD*(j*360.0/slices)),
                   Math.sin(DEG2RAD*(270+(180.0/(rings + 1))*(i+1))),
                   Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*(i+1)))*Math.cos(DEG2RAD*(j*360.0/slices)));

        rlVertex3f(Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*i))*Math.sin(DEG2RAD*(j*360.0/slices)),
                   Math.sin(DEG2RAD*(270+(180.0/(rings + 1))*i)),
                   Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*i))*Math.cos(DEG2RAD*(j*360.0/slices)));
        rlVertex3f(Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*(i)))*Math.sin(DEG2RAD*((j+1)*360.0/slices)),
                   Math.sin(DEG2RAD*(270+(180.0/(rings + 1))*(i))),
                   Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*(i)))*Math.cos(DEG2RAD*((j+1)*360.0/slices)));
        rlVertex3f(Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*(i+1)))*Math.sin(DEG2RAD*((j+1)*360.0/slices)),
                   Math.sin(DEG2RAD*(270+(180.0/(rings + 1))*(i+1))),
                   Math.cos(DEG2RAD*(270+(180.0/(rings + 1))*(i+1)))*Math.cos(DEG2RAD*((j+1)*360.0/slices)));
      end
    end
  end  
end

screenWidth  = 800
screenHeight = 450

sunRadius = 4.0
earthRadius = 0.6
earthOrbitRadius = 8.0
moonRadius = 0.16
moonOrbitRadius = 1.5

InitWindow(screenWidth, screenHeight, "raylib [models] example - rlgl solar system")

camera = Camera3D.new
camera.position   = Vector3.new  16.0, 16.0, 16.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

rotationSpeed = 0.2         # General system rotation speed

earthRotation = 0.0         # Rotation of earth around itself (days) in degrees
earthOrbitRotation = 0.0    # Rotation of earth around the Sun (years) in degrees
moonRotation = 0.0          # Rotation of moon around itself
moonOrbitRotation = 0.0     # Rotation of moon around earth in degrees

SetTargetFPS(60)

until WindowShouldClose()
  earthRotation += 5.0 * rotationSpeed
  earthOrbitRotation += 365.0 / 360.0 * (5.0 * rotationSpeed) * rotationSpeed
  moonRotation += 2.0 * rotationSpeed
  moonOrbitRotation += 8.0 * rotationSpeed

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do

      rlPushMatrix() do
        rlScalef(sunRadius, sunRadius, sunRadius)         # Scale Sun
        drawSphereBasic(GOLD)                             # Draw the Sun
      end

      rlPushMatrix() do
        rlRotatef(earthOrbitRotation, 0.0, 1.0, 0.0)      # Rotation for Earth orbit around Sun
        rlTranslatef(earthOrbitRadius, 0.0, 0.0);         # Translation for Earth orbit

        rlPushMatrix() do
          rlRotatef(earthRotation, 0.25, 1.0, 0.0)        # Rotation for Earth itself
          rlScalef(earthRadius, earthRadius, earthRadius) # Scale Earth

          drawSphereBasic(BLUE)                           # Draw the Earth
        end

        rlRotatef(moonOrbitRotation, 0.0, 1.0, 0.0)       # Rotation for Moon orbit around Earth
        rlTranslatef(moonOrbitRadius, 0.0, 0.0)           # Translation for Moon orbit
        rlRotatef(moonRotation, 0.0, 1.0, 0.0)            # Rotation for Moon itself
        rlScalef(moonRadius, moonRadius, moonRadius)      # Scale Moon

        drawSphereBasic(LIGHTGRAY)                        # Draw the Moon
      end

      # Some reference elements (not affected by previous matrix transformations)
      DrawCircle3D(Vector3.new( 0.0, 0.0, 0.0 ), earthOrbitRadius, Vector3.new( 1, 0, 0 ), 90.0, Fade(RED, 0.5))
      DrawGrid(20, 1.0)
    end

    DrawText("EARTH ORBITING AROUND THE SUN!", 400, 10, 20, MAROON)
    DrawFPS(10, 10)
  end
end

CloseWindow()
