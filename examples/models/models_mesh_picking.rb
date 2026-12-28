#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

# Maximum value of a float, from bit pattern 01111111011111111111111111111111
# RUBY NOTE: While RayCollision#distance (which is compared to FLT_MAX below)
#            is produced by raylib as a float, all floats are automatically
#            promoted to a double when they become a ruby Float.
FLT_MAX = 340282346638528859811704183484516925440.0

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - mesh picking")

camera = Camera3D.new
camera.position   = Vector3.new  20.0, 20.0, 20.0
camera.target     = Vector3.new  0.0, 8.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

ray = Ray.new        # Picking ray

tower = LoadModel(File.join(MODELS_DIR, "obj/turret.obj"))          # Load OBJ model
texture = LoadTexture(File.join(MODELS_DIR, "obj/turret_diffuse.png")) # Load model texture
tower.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture            # Set model diffuse texture

towerPos = Vector3.zero                        # Set model position
towerBBox = GetMeshBoundingBox(tower.meshes[0])    # Get mesh bounding box

# Ground quad
g0 = Vector3.new( -50.0, 0.0, -50.0 )
g1 = Vector3.new( -50.0, 0.0,  50.0 )
g2 = Vector3.new(  50.0, 0.0,  50.0 )
g3 = Vector3.new(  50.0, 0.0, -50.0 )

# Test triangle
ta = Vector3.new( -25.0, 0.5, 0.0 )
tb = Vector3.new( -4.0, 2.5, 1.0 )
tc = Vector3.new( -8.0, 6.5, 0.0 )

bary = Vector3.new( 0.0, 0.0, 0.0 )

# Test sphere
sp = Vector3.new( -30.0, 5.0, 5.0 )
sr = 4.0

SetTargetFPS(60)

until WindowShouldClose()
  if IsCursorHidden()
    UpdateCamera(camera, CAMERA_FIRST_PERSON)  # Update camera
  end

  # Toggle camera controls
  if IsMouseButtonPressed(MOUSE_BUTTON_RIGHT)
    if IsCursorHidden()
      EnableCursor()
    else
      DisableCursor()
    end
  end

  # Display information about closest hit
  collision = RayCollision.new
  hitObjectName = "None"
  collision.distance = FLT_MAX
  collision.hit = false
  cursorColor = WHITE

  # Get ray and test against objects
  ray = GetScreenToWorldRay(GetMousePosition(), camera)

  # Check ray collision against ground quad
  groundHitInfo = GetRayCollisionQuad(ray, g0, g1, g2, g3)

  if (groundHitInfo.hit) && (groundHitInfo.distance < collision.distance)
    collision = groundHitInfo
    cursorColor = GREEN
    hitObjectName = "Ground"
  end

  # Check ray collision against test triangle
  triHitInfo = GetRayCollisionTriangle(ray, ta, tb, tc)

  if (triHitInfo.hit) && (triHitInfo.distance < collision.distance)
    collision = triHitInfo
    cursorColor = PURPLE
    hitObjectName = "Triangle"

    bary = Vector3Barycenter(collision.point, ta, tb, tc)
  end

  # Check ray collision against test sphere
  sphereHitInfo = GetRayCollisionSphere(ray, sp, sr)

  if (sphereHitInfo.hit) && (sphereHitInfo.distance < collision.distance)
    collision = sphereHitInfo
    cursorColor = ORANGE
    hitObjectName = "Sphere"
  end

  # Check ray collision against bounding box first, before trying the full ray-mesh test
  boxHitInfo = GetRayCollisionBox(ray, towerBBox);

  if (boxHitInfo.hit) && (boxHitInfo.distance < collision.distance)
    collision = boxHitInfo
    cursorColor = ORANGE
    hitObjectName = "Box"

    # Check ray collision against model meshes
    meshHitInfo = RayCollision

    tower.meshCount.times do |m|
      # NOTE: We consider the model.transform for the collision check but
      # it can be checked against any transform Matrix, used when checking against same
      # model drawn multiple times with multiple transforms
      meshHitInfo = GetRayCollisionMesh(ray, tower.meshes[m], tower.transform)
      if meshHitInfo.hit
        # Save the closest hit mesh
        if (!collision.hit) || (collision.distance > meshHitInfo.distance)
          collision = meshHitInfo
        end

        break  # Stop once one mesh collision is detected, the colliding mesh is m
      end
    end

    if meshHitInfo.hit
      collision = meshHitInfo
      cursorColor = ORANGE
      hitObjectName = "Mesh"
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      # Draw the tower
      # WARNING: If scale is different than 1.0f,
      # not considered by GetRayCollisionModel()
      DrawModel(tower, towerPos, 1.0, WHITE)

      # Draw the test triangle
      DrawLine3D(ta, tb, PURPLE)
      DrawLine3D(tb, tc, PURPLE)
      DrawLine3D(tc, ta, PURPLE)

      # Draw the test sphere
      DrawSphereWires(sp, sr, 8, 8, PURPLE)

      # Draw the mesh bbox if we hit it
      if boxHitInfo.hit
        DrawBoundingBox(towerBBox, LIME)
      end

      # If we hit something, draw the cursor at the hit point
      if collision.hit
        DrawCube(collision.point, 0.3, 0.3, 0.3, cursorColor)
        DrawCubeWires(collision.point, 0.3, 0.3, 0.3, RED)

        normalEnd = Vector3.new(
          collision.point.x + collision.normal.x,
          collision.point.y + collision.normal.y,
          collision.point.z + collision.normal.z
        )

        DrawLine3D(collision.point, normalEnd, RED)
      end

      DrawRay(ray, MAROON)

      DrawGrid(10, 10.0)
    end

    # Draw some debug GUI text
    DrawText("Hit Object: %s" % hitObjectName, 10, 50, 10, BLACK)

    if collision.hit
      ypos = 70

      DrawText("Distance: %3.2f" % collision.distance, 10, ypos, 10, BLACK)

      DrawText("Hit Pos: %3.2f %3.2f %3.2f" % [
                 collision.point.x,
                 collision.point.y,
                 collision.point.z
               ], 10, ypos + 15, 10, BLACK)

      DrawText("Hit Norm: %3.2f %3.2f %3.2f" % [
                 collision.normal.x,
                 collision.normal.y,
                 collision.normal.z
               ], 10, ypos + 30, 10, BLACK)

      if triHitInfo.hit && TextIsEqual(hitObjectName, "Triangle")
        DrawText("Barycenter: %3.2f %3.2f %3.2f" % [bary.x, bary.y, bary.z], 10, ypos + 45, 10, BLACK)
      end

      DrawText("Right click mouse to toggle camera controls", 10, 430, 10, GRAY)

      DrawText("(c) Turret 3D model by Alberto Cano", screenWidth - 200, screenHeight - 20, 10, GRAY)

      DrawFPS(10, 10)
    end
  end
end
  
UnloadModel(tower)
UnloadTexture(texture)

CloseWindow()
