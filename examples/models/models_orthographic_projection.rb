#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

FOVY_PERSPECTIVE   = 45.0
WIDTH_ORTHOGRAPHIC = 10.0

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - orthographic projection");

camera = Camera3D.new(
  Vector3.new(  0.0, 10.0, 10.0 ),
  Vector3.new(  0.0,  0.0,  0.0 ),
  Vector3.new(  0.0,  1.0,  0.0 ),
  FOVY_PERSPECTIVE,
  CAMERA_PERSPECTIVE
);

SetTargetFPS(60)

pos_cube            = Vector3.new -4.0,  0.0,  2.0
pos_cube_wires1     = Vector3.new -4.0,  0.0,  2.0
pos_cube_wires2     = Vector3.new -4.0,  0.0, -2.0

pos_sphere          = Vector3.new -1.0,  0.0, -2.0
pos_sphere_wires    = Vector3.new  1.0,  0.0,  2.0

pos_cylinder1       = Vector3.new  4.0,  0.0, -2.0
pos_cylinder_wires1 = Vector3.new  4.0,  0.0, -2.0
pos_cylinder_wires2 = Vector3.new  4.5, -1.0,  2.0

pos_cylinder2       = Vector3.new  1.0,  0.0, -4.0
pos_cylinder_wires3 = Vector3.new  1.0,  0.0, -4.0

until WindowShouldClose()
  if IsKeyPressed(KEY_SPACE)
    if camera.projection == CAMERA_PERSPECTIVE
      camera.fovy = WIDTH_ORTHOGRAPHIC
      camera.projection = CAMERA_ORTHOGRAPHIC
    else
      camera.fovy = FOVY_PERSPECTIVE
      camera.projection = CAMERA_PERSPECTIVE
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawCube(     pos_cube,        2.0, 5.0, 2.0, RED)
      DrawCubeWires(pos_cube_wires1, 2.0, 5.0, 2.0, GOLD)
      DrawCubeWires(pos_cube_wires2, 3.0, 6.0, 2.0, MAROON)

      DrawSphere(     pos_sphere,       1.0, GREEN)
      DrawSphereWires(pos_sphere_wires, 2.0, 16, 16, LIME)

      DrawCylinder(     pos_cylinder1,       1.0, 2.0, 3.0, 4, SKYBLUE)
      DrawCylinderWires(pos_cylinder_wires1, 1.0, 2.0, 3.0, 4, DARKBLUE)
      DrawCylinderWires(pos_cylinder_wires2, 1.0, 1.0, 2.0, 6, BROWN)

      DrawCylinder(     pos_cylinder2,       0.0, 1.5, 3.0, 8, GOLD)
      DrawCylinderWires(pos_cylinder_wires3, 0.0, 1.5, 3.0, 8, PINK)

      DrawGrid(10, 1.0)
    end

    DrawText("Press Spacebar to switch camera type",
             10, GetScreenHeight() - 30, 20, DARKGRAY)

    if camera.projection == CAMERA_ORTHOGRAPHIC
      DrawText("ORTHOGRAPHIC", 10, 40, 20, BLACK)
    elsif camera.projection == CAMERA_PERSPECTIVE
      DrawText("PERSPECTIVE", 10, 40, 20, BLACK)
    end

    DrawFPS(10, 10);
  end
end

CloseWindow()

