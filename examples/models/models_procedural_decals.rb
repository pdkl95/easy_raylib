#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

class TrueClass  ; def to_i ; 1 ; end ; end
class FalseClass ; def to_i ; 0 ; end ; end

MAX_DECALS = 256

# Growable triangle-soup buffer used while building a clipped decal mesh
class MeshBuilder
  attr_accessor :vertexCount, :vertexCapacity, :vertices, :uvs

  def initialize
    @vertexCount = 0
    @vertexCapacity = 0
    @vertices = nil
    @uvs = nil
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

# Clips the segment [v0, v1] against the plane p.x = s, returning the intersection point
def clipSegment(v0, v1, p, s)
  d0 = Vector3DotProduct(v0, p) - s
  d1 = Vector3DotProduct(v1, p) - s
  t = d0/(d0 - d1)

  Vector3Lerp(v0, v1, t)
end

# Builds a decal mesh: the model's triangles are transformed into the decal's local space
# (so the decal sits at the origin, facing +Z) and clipped against a decalSize-sided box,
# following the same clip-space projection idea used by engines' decal systems (and by
# three.js' DecalGeometry, which the technique is commonly traced back to). What's left
# after clipping becomes the decal's own small mesh, UV-mapped from its local coordinates
def GenMeshDecal(model, projection, decalSize, decalOffset)
  invProj = MatrixInvert(projection)
  meshBuilders = [
    MeshBuilder.new,
    MeshBuilder.new
  ]
  mbIndex = 0

  # Ugly way of telling us to free the static MeshBuilder data
  # RUBY NOTE: reworked to just use nil and moved up
  #return nil if model.meshCount == -1

  # Gather triangles that land anywhere near the decal box; this is a loose, cheap
  # pre-filter meant to skip most of the model, the precise clip happens below
  model.meshCount.times do |meshIndex|
    mesh = model.meshes[meshIndex]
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

      total = v1Out.to_i + v2Out.to_i + v3Out.to_i

      case total
      when 0
        # Whole triangle is inside this face, keep it as-is
        outMesh.addTriangle([inMesh.vertices[i], inMesh.vertices[i+1], inMesh.vertices[i+2]])

      when 1
        # One corner is outside; clip it off, turning the triangle into a quad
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
        # All 3 corners are outside this face, the triangle is fully clipped away
      end

      i += 3
    end
  end

  # Now we just need to re-transform the vertices
  finalMesh = meshBuilders[mbIndex]
  decalMesh = nil

  # Allocate room for UVs
  if finalMesh.vertexCount > 0
    finalMesh.uvs = Raylib::CArray::Vector3.create(finalMesh.vertexCount)

    finalMesh.vertexCount.times do |i|
      # Clipped coordinates run roughly (-decalSize/2 .. decalSize/2); remap to (0..1)
      finalMesh.uvs[i].x = (finalMesh.vertices[i].x/decalSize + 0.5)
      finalMesh.uvs[i].y = (finalMesh.vertices[i].y/decalSize + 0.5)

      # Nudge slightly along the normal so the decal doesn't z-fight with the surface
      finalMesh.vertices[i].z -= decalOffset
      finalMesh.vertices[i] = Vector3Transform(finalMesh.vertices[i], invProj)
    end

    decalNesh = finalMesh.build
  end

  meshBuilders.each(&:free)

  decalNesh
end

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [models] example - procedural decals")

camera = Camera3D.new
camera.position   = Vector3.new  0.0, 2.5, 5.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Target model: a procedurally generated knot with a checkerboard skin
model = LoadModelFromMesh(GenMeshTorus(0.8, 1.8, 32, 64))

checkerImage = GenImageChecked(512, 512, 32, 32, LIGHTGRAY, GRAY)
modelTexture = LoadTextureFromImage(checkerImage)
UnloadImage(checkerImage)
SetTextureFilter(modelTexture, TEXTURE_FILTER_BILINEAR)
model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = modelTexture

modelBBox = GetMeshBoundingBox(model.meshes[0])
camera.target = Vector3Lerp(modelBBox.min, modelBBox.max, 0.5)

modelSize = [
  (modelBBox.max.x - modelBBox.min.x).abs,
  (modelBBox.max.y - modelBBox.min.y).abs,
  (modelBBox.max.z - modelBBox.min.z).abs
].min

decalSize = modelSize*0.35
decalOffset = 0.01

# Translucent cube previewing where the next decal will land
placementCube = LoadModelFromMesh(GenMeshCube(decalSize, decalSize, decalSize))
placementCube.materials[0].maps[0].color = LIME

# Decal texture: a procedurally drawn target/bullseye, no image file needed
decalImage = GenImageColor(128, 128, BLANK)
ImageDrawCircle(decalImage, 64, 64, 60, RED)
ImageDrawCircle(decalImage, 64, 64, 45, WHITE)
ImageDrawCircle(decalImage, 64, 64, 30, RED)
ImageDrawCircle(decalImage, 64, 64, 15, YELLOW)

decalTexture = LoadTextureFromImage(decalImage)
UnloadImage(decalImage)
SetTextureFilter(decalTexture, TEXTURE_FILTER_BILINEAR)

decalMaterial = LoadMaterialDefault()
decalMaterial.maps[MATERIAL_MAP_DIFFUSE].texture = decalTexture
decalMaterial.maps[MATERIAL_MAP_DIFFUSE].color = RAYWHITE

showModel = true

decals = Array.new(MAX_DECALS) { Model.new }
decalCount = 0

SetTargetFPS(60)

vec3zero = Vector3.zero
vec3up = Vector3.new( 0.0, 1.0, 0.0 )

until WindowShouldClose()
  if IsMouseButtonDown(MOUSE_BUTTON_RIGHT)
    UpdateCamera(camera, CAMERA_THIRD_PERSON)
  end

  # Cast a ray from the mouse and keep the closest point it hits on the model
  ray = GetScreenToWorldRay(GetMousePosition(), camera)

  collision = RayCollision.new

  if GetRayCollisionBox(ray, modelBBox).hit && (decalCount < MAX_DECALS)
    model.meshCount.times do |m|
      meshHit = GetRayCollisionMesh(ray, model.meshes[m], model.transform)
      if meshHit.hit && (!collision.hit || (meshHit.distance < collision.distance))
        collision = meshHit
      end
    end
  end

  # Project a new decal at the hit point, facing along the surface normal
  if collision && collision.hit && IsMouseButtonPressed(MOUSE_BUTTON_LEFT) && (decalCount < MAX_DECALS)
    lookTarget = collision.point + collision.normal
    splat = MatrixLookAt(collision.point, lookTarget, vec3up)
    splat = MatrixMultiply(splat, MatrixRotateZ(DEG2RAD * GetRandomValue(-180, 180).to_f))

    decalMesh = GenMeshDecal(model, splat, decalSize, decalOffset)

    if decalMesh.vertexCount > 0
      decals[decalCount].copy LoadModelFromMesh(decalMesh)
      decals[decalCount].materials[0].maps[0] = decalMaterial.maps[0]
      decalCount += 1
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      if showModel
        DrawModel(model, vec3zero, 1.0, WHITE)
      end

      decalCount.times do |i|
        DrawModel(decals[i], vec3zero, 1.0, WHITE)
      end

      # Preview cube at the surface point currently under the mouse
      if collision && collision.hit
        lookTarget = collision.point + collision.normal
        splat = MatrixLookAt(collision.point, lookTarget, vec3up)
        placementCube.transform.copy MatrixInvert(splat)
        DrawModel(placementCube, vec3zero, 1.0, Fade(WHITE, 0.5))
      end

      DrawGrid(10, 1.0)
    end

    # Vertex/triangle counts: base model vs total once decal geometry is added
    baseVertices = 0
    baseTriangles = 0
    model.meshCount.times do |i|
      baseVertices += model.meshes[i].vertexCount
      baseTriangles += model.meshes[i].triangleCount
    end

    totalVertices = baseVertices
    totalTriangles = baseTriangles

    decalCount.times do |i|
      totalVertices += decals[i].meshes[0].vertexCount
      totalTriangles += decals[i].meshes[0].triangleCount
    end

    statX = screenWidth - 280
    DrawText("Vertices", statX + 90, 10, 10, LIME)
    DrawText("Triangles", statX + 180, 10, 10, LIME)
    DrawText("Base Model", statX, 25, 10, LIME)
    DrawText(baseVertices.to_s, statX + 90, 25, 10, LIME)
    DrawText(baseTriangles.to_s, statX + 180, 25, 10, LIME)
    DrawText("TOTAL", statX, 40, 10, LIME)
    DrawText(totalVertices.to_s, statX + 90, 40, 10, LIME)
    DrawText(totalTriangles.to_s, statX + 180, 40, 10, LIME)

    if GuiButton(Rectangle.new( 10, screenHeight - 80.0, 100, 40 ), showModel ? "Hide Model" : "Show Model")
      showModel = !showModel
    end

    if GuiButton(Rectangle.new( 120, screenHeight - 80.0, 100, 40 ), "Clear Decals")
      decalCount.times do |i|
        UnloadModel(decals[i])
      end
      decalCount = 0
    end

    DrawText("Left click: place decal   |   Right drag: orbit camera", 10, screenHeight - 25, 10, DARKGRAY)
    DrawFPS(10, 10)
  end
end

# Unload decal models
decals.each do |decal|
  decal.unload!
end

UnloadModel(placementCube)
UnloadTexture(decalTexture)
UnloadTexture(modelTexture)
UnloadModel(model)

CloseWindow()
