#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

# Generate a simple triangle mesh from code
def genMeshCustom
  mesh = Mesh.new
  mesh.triangleCount = 1
  mesh.vertexCount = mesh.triangleCount * 3

  # 3 vertices, 3 coordinates each (x, y, z)
  mesh.vertices  = Raylib::CArray::Float.create(mesh.vertexCount * 3)

  # 3 vertices, 2 coordinates each (x, y)
  mesh.texcoords = Raylib::CArray::Float.create(mesh.vertexCount * 2)

  # 3 vertices, 3 coordinates each (x, y, z)
  mesh.normals   = Raylib::CArray::Float.create(mesh.vertexCount * 3)

  # Vertex at (0, 0, 0)
  mesh.vertices[0] = 0
  mesh.vertices[1] = 0
  mesh.vertices[2] = 0
  mesh.normals[0] = 0
  mesh.normals[1] = 1
  mesh.normals[2] = 0
  mesh.texcoords[0] = 0
  mesh.texcoords[1] = 0

  # Vertex at (1, 0, 2)
  mesh.vertices[3] = 1
  mesh.vertices[4] = 0
  mesh.vertices[5] = 2
  mesh.normals[3] = 0
  mesh.normals[4] = 1
  mesh.normals[5] = 0
  mesh.texcoords[2] = 0.5
  mesh.texcoords[3] = 1.0

  # Vertex at (2, 0, 0)
  mesh.vertices[6] = 2
  mesh.vertices[7] = 0
  mesh.vertices[8] = 0
  mesh.normals[6] = 0
  mesh.normals[7] = 1
  mesh.normals[8] = 0
  mesh.texcoords[4] = 1
  mesh.texcoords[5] = 0

  # Upload mesh data from CPU (RAM) to GPU (VRAM) memory
  UploadMesh(mesh, false)

  mesh
end

NUM_MODELS = 9

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - mesh generation")

# We generate a checked image for texturing
checked = GenImageChecked(2, 2, 1, 1, RED, GREEN)
texture = LoadTextureFromImage(checked)
UnloadImage(checked)

models = [
  LoadModelFromMesh(GenMeshPlane(2, 2, 4, 3)),
  LoadModelFromMesh(GenMeshCube(2.0, 1.0, 2.0)),
  LoadModelFromMesh(GenMeshSphere(2, 32, 32)),
  LoadModelFromMesh(GenMeshHemiSphere(2, 16, 16)),
  LoadModelFromMesh(GenMeshCylinder(1, 2, 16)),
  LoadModelFromMesh(GenMeshTorus(0.25, 4.0, 16, 32)),
  LoadModelFromMesh(GenMeshKnot(1.0, 2.0, 16, 128)),
  LoadModelFromMesh(GenMeshPoly(5, 2.0)),
  LoadModelFromMesh(genMeshCustom())
]

# NOTE: Generated meshes could be exported using ExportMesh()

# Set checked texture as default diffuse component for all models material
NUM_MODELS.times do |i|
  models[i].materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture
end

camera = Camera3D.new
camera.position   = Vector3.new  5.0, 5.0, 5.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Model drawing position
position = Vector3.new( 0.0, 0.0, 0.0 )

currentModel = 0

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    currentModel = (currentModel + 1) % NUM_MODELS  # Cycle between the textures
  end

  if IsKeyPressed(KEY_RIGHT)
    currentModel += 1
    if currentModel >= NUM_MODELS
      currentModel = 0
    end

  elsif IsKeyPressed(KEY_LEFT)
    currentModel -= 1
    if currentModel < 0
      currentModel = NUM_MODELS - 1
    end
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(models[currentModel], position, 1.0, WHITE)
      DrawGrid(10, 1.0)
    end

    DrawRectangle(30, 400, 310, 30, Fade(SKYBLUE, 0.5))
    DrawRectangleLines(30, 400, 310, 30, Fade(DARKBLUE, 0.5))
    DrawText("MOUSE LEFT BUTTON to CYCLE PROCEDURAL MODELS", 40, 410, 10, BLUE)

    case currentModel
    when 0 then DrawText("PLANE", 680, 10, 20, DARKBLUE)
    when 1 then DrawText("CUBE", 680, 10, 20, DARKBLUE)
    when 2 then DrawText("SPHERE", 680, 10, 20, DARKBLUE)
    when 3 then DrawText("HEMISPHERE", 640, 10, 20, DARKBLUE)
    when 4 then DrawText("CYLINDER", 680, 10, 20, DARKBLUE)
    when 5 then DrawText("TORUS", 680, 10, 20, DARKBLUE)
    when 6 then DrawText("KNOT", 680, 10, 20, DARKBLUE)
    when 7 then DrawText("POLY", 680, 10, 20, DARKBLUE)
    when 8 then DrawText("Custom (triangle)", 580, 10, 20, DARKBLUE)
    end
  end
end

UnloadTexture(texture)

models.each do |model|
  UnloadModel(model)
end

CloseWindow()
