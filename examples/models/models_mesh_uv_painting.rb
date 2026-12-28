#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

CANVAS_SIZE   = 512
PALETTE_COUNT = 8

TOOL_PAINT  = 0
TOOL_PICKER = 1

SHAPE_SPHERE   = 0
SHAPE_CUBE     = 1
SHAPE_CYLINDER = 2
SHAPE_TORUS    = 3

BACKGROUND_COLOR = Color.new( 30, 32, 40, 255 )

screenWidth = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - mesh uv painting")

# Unloads the current model and builds a new primitive shape in its place, sharing the
# same canvas texture, and recomputes the transformed bounding box used for ray testing
def ChangeShape(model, bbox, currentShape, newShape, canvasTexture)
    UnloadModel(model);

    mesh = case newShape
           when SHAPE_SPHERE   then GenMeshSphere(1.5, 32, 32)
           when SHAPE_CUBE     then GenMeshCube(2.2, 2.2, 2.2)
           when SHAPE_CYLINDER then GenMeshCylinder(1.2, 2.5, 24)
           when SHAPE_TORUS    then GenMeshTorus(0.6, 1.6, 24, 36)
           else                     GenMeshSphere(1.5, 32, 32)
           end
    model.copy LoadModelFromMesh(mesh)

    # GenMeshCylinder builds upward from y = 0; shift it down to center on the origin
    if newShape == SHAPE_CYLINDER
      model.transform = MatrixTranslate(0.0, -1.25, 0.0)
    end
    model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = canvasTexture

    box = GetMeshBoundingBox(model.meshes[0])
    bbox.set(
      box.min.transform(model.transform),
      box.max.transform(model.transform)
    )

    newShape
end

# Raycasts against the model's mesh triangles and returns the UV coordinate of the
# closest hit, interpolated from the hit triangle's vertices with barycentric weights
def GetMeshHitUV(ray, model, bbox, outUV)
  if !GetRayCollisionBox(ray, bbox).hit
    return false # Fast reject
  end

  mesh = model.meshes[0]
  closestDistance = 1e9
  found = false
  hitUV = Vector2.new

  mesh.triangleCount.times do |tri|
    i0 = 0
    i1 = 0
    i2 = 0

    unless mesh.indices.nil?
      i0 = mesh.indices[3*tri + 0]
      i1 = mesh.indices[3*tri + 1]
      i2 = mesh.indices[3*tri + 2]
    else
      i0 = 3*tri
      i1 = 3*tri + 1
      i2 = 3*tri + 2
    end

    a = Vector3Transform(Vector3.new( mesh.vertices[3*i0], mesh.vertices[3*i0 + 1], mesh.vertices[3*i0 + 2] ), model.transform)
    b = Vector3Transform(Vector3.new( mesh.vertices[3*i1], mesh.vertices[3*i1 + 1], mesh.vertices[3*i1 + 2] ), model.transform)
    c = Vector3Transform(Vector3.new( mesh.vertices[3*i2], mesh.vertices[3*i2 + 1], mesh.vertices[3*i2 + 2] ), model.transform)

    hit = GetRayCollisionTriangle(ray, a, b, c)

    if hit.hit && (hit.distance < closestDistance)
      closestDistance = hit.distance
      found = true

      uvA = Vector2.new( mesh.texcoords[2*i0], mesh.texcoords[2*i0 + 1] )
      uvB = Vector2.new( mesh.texcoords[2*i1], mesh.texcoords[2*i1 + 1] )
      uvC = Vector2.new( mesh.texcoords[2*i2], mesh.texcoords[2*i2 + 1] )

      w = Vector3Barycenter(hit.point, a, b, c)

      hitUV.x = w.x*uvA.x + w.y*uvB.x + w.z*uvC.x
      hitUV.y = w.x*uvA.y + w.y*uvB.y + w.z*uvC.y

      # Wrap into [0, 1] in case of minor floating point drift at UV seams
      hitUV.x -= hitUV.x.floor
      hitUV.y -= hitUV.y.floor
    end
  end

  if found && (outUV != nil)
    outUV.copy hitUV
  end

  found
end

camera = Camera3D.new
camera.position = Vector3.new( 0.0, 3.5, 6.5 )
camera.target   = Vector3.new( 0.0, 0.0, 0.0 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 45.0
camera.projection = CAMERA_PERSPECTIVE

# CPU-side canvas plus the GPU texture it gets pushed to after every stroke
canvasImage = GenImageColor(CANVAS_SIZE, CANVAS_SIZE, RAYWHITE)
canvasTexture = LoadTextureFromImage(canvasImage)
SetTextureFilter(canvasTexture, TEXTURE_FILTER_BILINEAR)

model = Model.new
modelBBox = BoundingBox.new
currentShape = SHAPE_SPHERE
currentShape = ChangeShape(model, modelBBox, currentShape, SHAPE_SPHERE, canvasTexture)

currentTool = TOOL_PAINT
activeColor = RED
brushRadius = 12
lastHitUV = Vector2.new
hasLastHit = false

palette = [ RED, ORANGE, GOLD, LIME, SKYBLUE, PURPLE, DARKGRAY, WHITE ]
uiPanelRec = Rectangle.new( 10.0, 10.0, 230.0, 490.0 )

SetTargetFPS(60)

vec3zero = Vector3.zero

until WindowShouldClose()
  mousePos = GetMousePosition()
  isMouseOverUI = CheckCollisionPointRec(mousePos, uiPanelRec)

  if IsMouseButtonDown(MOUSE_BUTTON_RIGHT)
    UpdateCamera(camera, CAMERA_THIRD_PERSON)
  end

  if !isMouseOverUI && IsMouseButtonDown(MOUSE_BUTTON_LEFT)
    ray = GetScreenToWorldRay(mousePos, camera)
    hitUV = Vector2.new

    if GetMeshHitUV(ray, model, modelBBox, hitUV)
      px = (hitUV.x * CANVAS_SIZE).to_i
      py = (hitUV.y * CANVAS_SIZE).to_i

      if currentTool == TOOL_PAINT
        # Stroke from the last hit to this one, guarding against jumps across a UV seam
        if hasLastHit && ((hitUV.x - lastHitUV.x).abs < 0.25) && ((hitUV.y - lastHitUV.y).abs < 0.25)
          lastPx = (lastHitUV.x * CANVAS_SIZE).to_i
          lastPy = (lastHitUV.y * CANVAS_SIZE).to_i
          dist = Vector2Distance(Vector2.new( lastPx, lastPy ), Vector2.new( px, py ))
          steps = (dist / 2.0).to_i + 1

          steps.times do |i|
            t = i.to_f / steps
            ImageDrawCircle(canvasImage,
                            Lerp(lastPx, px, t),
                            Lerp(lastPy, py, t),
                            brushRadius,
                            activeColor)
          end
        else
          ImageDrawCircle(canvasImage, px, py, brushRadius, activeColor)
        end

        UpdateTexture(canvasTexture, canvasImage.data)
        lastHitUV = hitUV
        hasLastHit = true
      else
        activeColor = GetImageColor(canvasImage, px, py)
        currentTool = TOOL_PAINT
        hasLastHit = false
      end
    else
      hasLastHit = false
    end
  else
    hasLastHit = false
  end

  BeginDrawing() do
    ClearBackground(BACKGROUND_COLOR)

    BeginMode3D(camera) do
      DrawModel(model, vec3zero, 1.0, WHITE)
      DrawGrid(10, 1.0)
    end

    # Side panel
    DrawRectangleRec(uiPanelRec, Fade(BLACK, 0.8))
    DrawRectangleLinesEx(uiPanelRec, 2.0, DARKGRAY)
    DrawText("MESH UV PAINTER", 25, 22, 20, GOLD)

    # Tool selection toggles
    paintActive = (currentTool == TOOL_PAINT)
    pickerActive = (currentTool == TOOL_PICKER)
    if GuiToggle(Rectangle.new( 25, 55, 95, 32 ), "PAINT", paintActive)
      currentTool = TOOL_PAINT
    end
    if GuiToggle(Rectangle.new( 125, 55, 95, 32 ), "PICKER", pickerActive)
      currentTool = TOOL_PICKER
    end

    # Shape selection toggles
    DrawText("Mesh Shape:", 25, 100, 10, LIGHTGRAY)
    sphereActive = (currentShape == SHAPE_SPHERE)
    cubeActive = (currentShape == SHAPE_CUBE)
    cylinderActive = (currentShape == SHAPE_CYLINDER)
    torusActive = (currentShape == SHAPE_TORUS)

    if GuiToggle(Rectangle.new( 25, 120, 95, 28 ), "SPHERE", sphereActive)
      ChangeShape(model, modelBBox, currentShape, SHAPE_SPHERE, canvasTexture)
    end

    if GuiToggle(Rectangle.new( 125, 120, 95, 28 ), "CUBE", cubeActive)
      ChangeShape(model, modelBBox, currentShape, SHAPE_CUBE, canvasTexture)
    end

    if GuiToggle(Rectangle.new( 25, 153, 95, 28 ), "CYLINDER", cylinderActive)
      ChangeShape(model, modelBBox, currentShape, SHAPE_CYLINDER, canvasTexture)
    end

    if GuiToggle(Rectangle.new( 125, 153, 95, 28 ), "TORUS", torusActive)
      ChangeShape(model, modelBBox, currentShape, SHAPE_TORUS, canvasTexture)
    end

    # Color display
    DrawText("Active Color:", 25, 195, 10, LIGHTGRAY)
    DrawRectangle(125, 193, 95, 20, activeColor)
    DrawRectangleLines(125, 193, 95, 20, WHITE)

    # Color swatches
    DrawText("Palette Swatches:", 25, 225, 10, LIGHTGRAY)
    PALETTE_COUNT.times do |i|
      swatchRec = Rectangle.new( 25.0 + (i%4)*48, 245.0 + (i/4)*45, 40.0, 38.0 )
      DrawRectangleRec(swatchRec, palette[i])
      DrawRectangleLinesEx(swatchRec, 1.0, WHITE)
      if CheckCollisionPointRec(mousePos, swatchRec) && IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
        activeColor = palette[i]
      end
    end

    # Brush size buttons
    DrawText("Brush Size: %dpx" % brushRadius, 25, 345, 10, LIGHTGRAY)
    if GuiButton(Rectangle.new( 25, 365, 95, 30 ), "SIZE -") && (brushRadius > 2)
      brushRadius -= 2
    end
    if GuiButton(Rectangle.new( 125, 365, 95, 30 ), "SIZE +") && (brushRadius < 64)
      brushRadius += 2
    end

    # Canvas action buttons
    if GuiButton(Rectangle.new( 25, 410, 95, 30 ), "CLEAR")
      ImageClearBackground(canvasImage, RAYWHITE)
      UpdateTexture(canvasTexture, canvasImage.data)
    end
    if GuiButton(Rectangle.new( 125, 410, 95, 30 ), "FILL")
      ImageClearBackground(canvasImage, activeColor)
      UpdateTexture(canvasTexture, canvasImage.data)
    end

    DrawText("Left click: paint / pick color   |   Right drag: orbit camera", 260, screenHeight - 25, 10, RAYWHITE)
    DrawFPS(screenWidth - 90, 15)
  end
end

UnloadModel(model)
UnloadImage(canvasImage)
UnloadTexture(canvasTexture)

CloseWindow()
