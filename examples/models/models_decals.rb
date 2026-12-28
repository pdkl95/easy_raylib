#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

class TrueClass  ; def to_i ; 1 ; end ; end
class FalseClass ; def to_i ; 0 ; end ; end

# Maximum value of a float, from bit pattern 01111111011111111111111111111111
# RUBY NOTE: While RayCollision#distance (which is compared to FLT_MAX below)
#            is produced by raylib as a float, all floats are automatically
#            promoted to a double when they become a ruby Float.
FLT_MAX = 340282346638528859811704183484516925440.0

MAX_DECALS = 256

class MeshBuilder
  attr_accessor :vertexCount, :vertexCapacity, :vertices, :uvs

  def initialize
    @vertexCount = 0
    @vertexCapacity = 0
    @vertices = nil
    @ucs = nil
  end

  def free
    
  end

  def addTriangle(tverts)
    # Reallocate and copy if we need to
    if vertexCapacity <= (vertexCount + 3)
      newVertexCapacity = (1 + (vertexCapacity/256))*256
      newVertices = Raylib::CArray::Vector3.create(newVertexCapacity)

      if vertexCapacity > 0
        newVertices.copy_elements(vertices, 0, vertexCount, 0);
      end

      self.vertices = newVertices
      self.vertexCapacity = newVertexCapacity
    end

    # Add 3 vertices
    index = vertexCount
    @vertexCount += 3

    vertices[index  ].copy tverts[0]
    vertices[index+1].copy tverts[1]
    vertices[index+2].copy tverts[2]
  end

  def build
    outMesh = Mesh.new

    outMesh.vertexCount = vertexCount
    outMesh.triangleCount = vertexCount/3
    outMesh.vertices = Raylib::CArray::Float.create(outMesh.vertexCount * 3)
    if (@uvs)
      outMesh.texcoords = Raylib::CArray::Float.create(outMesh.vertexCount * 2)
    end

    vertexCount.times do |i|
      outMesh.vertices[3*i+0] = vertices[i].x
      outMesh.vertices[3*i+1] = vertices[i].y
      outMesh.vertices[3*i+2] = vertices[i].z

      if uvs
        outMesh.texcoords[2*i+0] = uvs[i].x
        outMesh.texcoords[2*i+1] = uvs[i].y
      end
    end

    UploadMesh(outMesh, false)

    outMesh
  end
end

# Clipping time! We need to clip against all 6 directions
CLIPPING_PLANES = [
  [  1,  0,  0 ],
  [ -1,  0,  0 ],
  [  0,  1,  0 ],
  [  0, -1,  0 ],
  [  0,  0,  1 ],
  [  0,  0, -1 ]
].map do |*params|
  Vector3.new(*params)
end

# Clip segment
def clipSegment(v0, v1, p, s)
  d0 = Vector3DotProduct(v0, p) - s
  d1 = Vector3DotProduct(v1, p) - s
  s0 = d0/(d0 - d1)

  Vector3Lerp(v0, v1, s0)
end

# Generate mesh decals for provided model
def genMeshDecal(target, projection, decalSize, decalOffset)
  # Ugly way of telling us to free the static MeshBuilder data
  # RUBY NOTE: reworked to just use nil and moved up
  return nil if target.meshCount == -1
  
  # We're going to use these to build up our decal meshes
  # They'll resize automatically as we go, we'll free them at the end
  meshBuilders = [
    MeshBuilder.new,
    MeshBuilder.new
  ]

  # We're going to need the inverse matrix
  invProj = MatrixInvert(projection)

  # Reset the mesh builders
  # RUBY NOTE: not needed - already set to 0 in MeshBuilder#initialize
  #meshBuilders[0].vertexCount = 0
  #meshBuilders[1].vertexCount = 0

  # We'll be flip-flopping between the two mesh builders
  # Reading from one and writing to the other, then swapping
  mbIndex = 0

  # First pass, just get any triangle inside the bounding box (for each mesh of the model)
  target.meshCount.times do |meshIndex|
    mesh = target.meshes[meshIndex]
    mesh.triangleCount.times do |tri|
      vertices = Array.new(3) { Vector3.new }

      # The way we calculate the vertices of the mesh triangle
      # depend on whether the mesh vertices are indexed or not
      if mesh.indices
        3.times do |v|
          vertices[v].set(
            mesh.vertices[ 3*mesh.indices[3*tri+0] + v],
            mesh.vertices[ 3*mesh.indices[3*tri+1] + v],
            mesh.vertices[ 3*mesh.indices[3*tri+2] + v]
          )
        end
      else
        3.times do |v|
          vertices[v].set(
            mesh.vertices[3*3*tri + 3*v + 0],
            mesh.vertices[3*3*tri + 3*v + 1],
            mesh.vertices[3*3*tri + 3*v + 2]
          )
        end
      end

      # Transform all 3 vertices of the triangle
      # and check if they are inside our decal box
      insideCount = 0
      3.times do |i|
        # To projection space
        v = Vector3Transform(vertices[i], projection)

        if (v.x.abs < decalSize) || (v.y.abs <= decalSize) || (v.z.abs <= decalSize)
          insideCount += 1
        end

        # We need to keep the transformed vertex
        vertices[i].copy(v)
      end

      # If any of them are inside, we add the triangle - we'll clip it later
      if insideCount > 0
        meshBuilders[mbIndex].addTriangle(vertices)
      end
    end
  end

  CLIPPING_PLANES.each do |plane|
    # Swap current model builder (so we read from the one we just wrote to)
    mbIndex = 1 - mbIndex

    inMesh  = meshBuilders[1 - mbIndex]
    outMesh = meshBuilders[mbIndex]

    # Reset write builder
    outMesh.vertexCount = 0

    s = 0.5 * decalSize

    i = 0
    while i < inMesh.vertexCount
      nV1 = nV2 = nV3 = nV4 = nil

      d1 = Vector3DotProduct(inMesh.vertices[ i + 0 ], plane ) - s
      d2 = Vector3DotProduct(inMesh.vertices[ i + 1 ], plane ) - s
      d3 = Vector3DotProduct(inMesh.vertices[ i + 2 ], plane ) - s

      v1Out = d1 > 0
      v2Out = d2 > 0
      v3Out = d3 > 0

      # Calculate, how many vertices of the face lie outside of the clipping plane
      total = v1Out.to_i + v2Out.to_i + v3Out.to_i

      case total
      when 0
        # The entire face lies inside of the plane, no clipping needed
        outMesh.addTriangle([inMesh.vertices[i], inMesh.vertices[i+1], inMesh.vertices[i+2]])

      when 1
        # One vertex lies outside of the plane, perform clipping
        if v1Out
          nV1 = inMesh.vertices[i + 1]
          nV2 = inMesh.vertices[i + 2]
          nV3 = clipSegment(inMesh.vertices[i], nV1, plane, s)
          nV4 = clipSegment(inMesh.vertices[i], nV2, plane, s)
        end

        if v2Out
          nV1 = inMesh.vertices[i]
          nV2 = inMesh.vertices[i + 2]
          nV3 = clipSegment(inMesh.vertices[i + 1], nV1, plane, s)
          nV4 = clipSegment(inMesh.vertices[i + 1], nV2, plane, s)

          outMesh.addTriangle([nV3, nV2, nV1])
          outMesh.addTriangle([nV2, nV3, nV4])
        end

        if v3Out
          nV1 = inMesh.vertices[i]
          nV2 = inMesh.vertices[i + 1]
          nV3 = clipSegment(inMesh.vertices[i + 2], nV1, plane, s)
          nV4 = clipSegment(inMesh.vertices[i + 2], nV2, plane, s)
        end

        outMesh.addTriangle([nV1, nV2, nV3])
        outMesh.addTriangle([nV4, nV3, nV2])

      when 2
        # Two vertices lies outside of the plane, perform clipping
        if !v1Out
          nV1 = inMesh.vertices[i]
          nV2 = clipSegment(nV1, inMesh.vertices[i + 1], plane, s)
          nV3 = clipSegment(nV1, inMesh.vertices[i + 2], plane, s)
          outMesh.addTriangle([nV1, nV2, nV3])
        end

        if !v2Out
          nV1 = inMesh.vertices[i + 1]
          nV2 = clipSegment(nV1, inMesh.vertices[i + 2], plane, s)
          nV3 = clipSegment(nV1, inMesh.vertices[i], plane, s)
          outMesh.addTriangle([nV1, nV2, nV3])
        end

        if !v3Out
          nV1 = inMesh.vertices[i + 2]
          nV2 = clipSegment(nV1, inMesh.vertices[i], plane, s)
          nV3 = clipSegment(nV1, inMesh.vertices[i + 1], plane, s)
          outMesh.addTriangle([nV1, nV2, nV3])
        end

      when 3
        # The entire face lies outside of the plane,
        #so let's discard the corresponding vertices
      end

      i += 3
    end
  end

  # Now we just need to re-transform the vertices
  theMesh = meshBuilders[mbIndex]

  # Allocate room for UVs
  if theMesh.vertexCount > 0
    theMesh.uvs = Raylib::CArray::Vector3.create(theMesh.vertexCount)

    theMesh.vertexCount.times do |i|
      # Calculate the UVs based on the projected coords
      # They are clipped to (-decalSize .. decalSize) and we want them (0..1)
      theMesh.uvs[i].x = (theMesh.vertices[i].x/decalSize + 0.5)
      theMesh.uvs[i].y = (theMesh.vertices[i].y/decalSize + 0.5)

      # Tiny nudge in the normal direction so it renders properly over the mesh
      theMesh.vertices[i].z -= decalOffset

      # From projection space to world space
      theMesh.vertices[i] = Vector3Transform(theMesh.vertices[i], invProj)
    end

    # Decal model data ready, create the mesh and return it
    theMesh.build
  else
    # Return a blank mesh as there's nothing to add
    nil
  end
end

# RUBY NOTE: renamed from "GuiButton" to avoid confusion with Raylib::GuiButton from raygui
def customGuiButton(rec, label)
  bgColor = GRAY
  pressed = false

  if CheckCollisionPointRec(GetMousePosition(), rec)
    bgColor = LIGHTGRAY
    if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
      pressed = true
    end
  end

  DrawRectangleRec(rec, bgColor)
  DrawRectangleLinesEx(rec, 2.0, DARKGRAY)

  fontSize = 10
  textWidth = MeasureText(label, fontSize)

  DrawText(label, (rec.x + rec.width*0.5 - textWidth*0.5).to_i, (rec.y + rec.height*0.5 - fontSize*0.5).to_i, fontSize, DARKGRAY)

  pressed
end

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [models] example - decals")

camera = Camera3D.new
camera.position   = Vector3.new  5.0, 5.0, 5.0
camera.target     = Vector3.new  0.0, 1.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load character model
model = LoadModel(File.join(MODELS_DIR, "obj/character.obj"))

# Apply character skin
modelTexture = LoadTexture(File.join(MODELS_DIR, "obj/character_diffuse.png"))
SetTextureFilter(modelTexture, TEXTURE_FILTER_BILINEAR)
model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = modelTexture

modelBBox = GetMeshBoundingBox(model.meshes[0])    # Get mesh bounding box

camera.target  = Vector3Lerp(modelBBox.min, modelBBox.max, 0.5)
camera.position = Vector3Scale(modelBBox.max, 1.0)
camera.position.x *= 0.1

modelSize = [
  (modelBBox.max.x - modelBBox.min.x).abs,
  (modelBBox.max.y - modelBBox.min.y).abs,
  (modelBBox.max.z - modelBBox.min.z).abs
].min

camera.position = Vector3.new( 0.0, modelBBox.max.y*1.2, modelSize*3.0 )

decalSize = modelSize*0.25
decalOffset = 0.01

placementCube = LoadModelFromMesh(GenMeshCube(decalSize, decalSize, decalSize))
placementCube.materials[0].maps[0].color = LIME

decalMaterial = LoadMaterialDefault()
decalMaterial.maps[0].color = YELLOW

decalImage = LoadImage(File.join(RESOURCES_DIR, "raylib_logo.png"))
ImageResizeNN(decalImage, decalImage.width/4, decalImage.height/4)
decalTexture = LoadTextureFromImage(decalImage)
UnloadImage(decalImage)

SetTextureFilter(decalTexture, TEXTURE_FILTER_BILINEAR)
decalMaterial.maps[MATERIAL_MAP_DIFFUSE].texture = decalTexture
decalMaterial.maps[MATERIAL_MAP_DIFFUSE].color = RAYWHITE

showModel = true
decalModels = Array.new(MAX_DECALS) { Model.new };
decalCount = 0

SetTargetFPS(60)

until WindowShouldClose()
  if IsMouseButtonDown(MOUSE_BUTTON_RIGHT)
    UpdateCamera(camera, CAMERA_THIRD_PERSON)
  end

  # Display information about closest hit
  collision = RayCollision.new;
  collision.distance = FLT_MAX
  collision.hit = false

  # Get mouse ray
  ray = GetScreenToWorldRay(GetMousePosition(), camera)

  # Check ray collision against bounding box first, before trying the full ray-mesh test
  boxHitInfo = GetRayCollisionBox(ray, modelBBox)

  if (boxHitInfo.hit) && (decalCount < MAX_DECALS)
    # Check ray collision against model meshes
    meshHitInfo = RayCollision.new
    model.meshCount.times do |m|
      # NOTE: We consider the model.transform for the collision check but
      # it can be checked against any transform Matrix, used when checking against same
      # model drawn multiple times with multiple transforms
      meshHitInfo = GetRayCollisionMesh(ray, model.meshes[m], model.transform)
      if meshHitInfo.hit
        # Save the closest hit mesh
        if !collision.hit || (collision.distance > meshHitInfo.distance)
          collision = meshHitInfo
        end
      end
    end

    if meshHitInfo.hit
      collision = meshHitInfo
    end
  end

  # Add decal to mesh on hit point
  if collision.hit && IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && (decalCount < MAX_DECALS)
    # Create the transformation to project the decal
    origin = collision.point + Vector3Scale(collision.normal, 1.0)
    splat = MatrixLookAt(collision.point, origin, Vector3.new( 0.0, 1.0, 0.0 ))

    # Spin the placement around a bit
    splat = MatrixMultiply(splat, MatrixRotateZ(DEG2RAD*(GetRandomValue(-180, 180).to_f)))

    decalMesh = genMeshDecal(model, splat, decalSize, decalOffset)

    if decalMesh.vertexCount > 0
      decalIndex = decalCount
      decalCount += 1

      decalModels[decalIndex] = LoadModelFromMesh(decalMesh)
      decalModels[decalIndex].materials[0].maps[0] = decalMaterial.maps[0]
    end
  end


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      # Draw the model at the origin and default scale
      if showModel
        DrawModel(model, Vector3.zero, 1.0, WHITE)
      end

      # Draw the decal models
      decalCount.times do |i|
        DrawModel(decalModels[i], Vector3.zero, 1.0, WHITE)
      end

      # If we hit the mesh, draw the box for the decal
      if collision.hit
        origin = collision.point + Vector3Scale(collision.normal, 1.0)
        splat = MatrixLookAt(collision.point, origin, Vector3.new(0,1,0))
        placementCube.transform = MatrixInvert(splat)
        DrawModel(placementCube, Vector3.zero, 1.0, Fade(WHITE, 0.5))
      end

      DrawGrid(10, 10.0)
    end

    yPos = 10
    x0 = GetScreenWidth() - 300.0
    x1 = x0 + 100
    x2 = x1 + 100

    DrawText("Vertices", x1, yPos, 10, LIME)
    DrawText("Triangles", x2, yPos, 10, LIME)
    yPos += 15

    vertexCount = 0
    triangleCount = 0

    model.meshCount.times do |i|
      vertexCount += model.meshes[i].vertexCount
      triangleCount += model.meshes[i].triangleCount
    end

    DrawText("Main model", x0, yPos, 10, LIME)
    DrawText("%d" % vertexCount, x1, yPos, 10, LIME)
    DrawText("%d" % triangleCount, x2, yPos, 10, LIME)
    yPos += 15

    decalCount.times do |i|
      if i == 20
        DrawText("...", x0, yPos, 10, LIME)
        yPos += 15
      end

      if i < 20
        DrawText("Decal #%d" % (i+1), x0, yPos, 10, LIME)
        DrawText("%d" % decalModels[i].meshes[0].vertexCount, x1, yPos, 10, LIME)
        DrawText("%d" % decalModels[i].meshes[0].triangleCount, x2, yPos, 10, LIME)
        yPos += 15
      end

      vertexCount += decalModels[i].meshes[0].vertexCount
      triangleCount += decalModels[i].meshes[0].triangleCount
    end

    DrawText("TOTAL", x0, yPos, 10, LIME)
    DrawText("%d" % vertexCount, x1, yPos, 10, LIME)
    DrawText("%d" % triangleCount, x2, yPos, 10, LIME)
    yPos += 15

    DrawText("Hold RMB to move camera", 10, 430, 10, GRAY)
    DrawText("(c) Character model and texture from kenney.nl", screenWidth - 260, screenHeight - 20, 10, GRAY)

    # UI elements
    if customGuiButton(Rectangle.new( 10, screenHeight - 1000.0, 100, 60 ), showModel ? "Hide Model" : "Show Model")
      showModel = !showModel
    end

    if customGuiButton(Rectangle.new( 10 + 110, screenHeight - 100.0, 100, 60 ), "Clear Decals")
      # Clear decals, unload all decal models
      decalCount.times do |i|
        UnloadModel(decalModels[i])
      end
      decalCount = 0
    end

    DrawFPS(10, 10)
  end
end

UnloadModel(model)
UnloadTexture(modelTexture)

# Unload decal models
decalCount.times do |i|
  UnloadModel(decalModels[i])
end

UnloadTexture(decalTexture)

CloseWindow()
