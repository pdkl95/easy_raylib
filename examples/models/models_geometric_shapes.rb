#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - geometric shapes");

camera = Camera3D.new
camera.position   = Vector3.new  0.0, 10.0, 10.0
camera.target     = Vector3.new  0.0,  0.0,  0.0
camera.up         = Vector3.new  0.0,  1.0,  0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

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

pos_capsule_start   = Vector3.new -3.0,  1.5, -4.0
pos_capsule_end     = Vector3.new -4.0, -1.0, -4.0

until WindowShouldClose()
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

      DrawCapsule(     pos_capsule_start, pos_capsule_end, 1.2, 8, 8, VIOLET)
      DrawCapsuleWires(pos_capsule_start, pos_capsule_end, 1.2, 8, 8, PURPLE)

      DrawGrid(10, 1.0)
    end
  end
end

CloseWindow()

