# raylib Functions

## rmodels

### `DrawLine3D`

<div class="lang_hdr">

```ruby
Raylib.DrawLine3D(startPos, endPos, color)
```

```c
void DrawLine3D(Vector3 startPos, Vector3 endPos, Color color);
```

</div>



Draw a line in 3D world space


### `DrawPoint3D`

<div class="lang_hdr">

```ruby
Raylib.DrawPoint3D(position, color)
```

```c
void DrawPoint3D(Vector3 position, Color color);
```

</div>



Draw a point in 3D space, actually a small line


### `DrawCircle3D`

<div class="lang_hdr">

```ruby
Raylib.DrawCircle3D(center, radius, rotationAxis, rotationAngle, color)
```

```c
void DrawCircle3D(Vector3 center, float radius, Vector3 rotationAxis, float rotationAngle, Color color);
```

</div>



Draw a circle in 3D world space


### `DrawTriangle3D`

<div class="lang_hdr">

```ruby
Raylib.DrawTriangle3D(v1, v2, v3, color)
```

```c
void DrawTriangle3D(Vector3 v1, Vector3 v2, Vector3 v3, Color color);
```

</div>



Draw a color-filled triangle, counter-clockwise vertex order


### `DrawTriangleStrip3D`

<div class="lang_hdr">

```ruby
Raylib.DrawTriangleStrip3D(points, pointCount, color)
```

```c
void DrawTriangleStrip3D(const Vector3 * points, int pointCount, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw a triangle strip defined by points


### `DrawCube`

<div class="lang_hdr">

```ruby
Raylib.DrawCube(position, width, height, length, color)
```

```c
void DrawCube(Vector3 position, float width, float height, float length, Color color);
```

</div>



Draw cube


### `DrawCubeV`

<div class="lang_hdr">

```ruby
Raylib.DrawCubeV(position, size, color)
```

```c
void DrawCubeV(Vector3 position, Vector3 size, Color color);
```

</div>



Draw cube (Vector version)


### `DrawCubeWires`

<div class="lang_hdr">

```ruby
Raylib.DrawCubeWires(position, width, height, length, color)
```

```c
void DrawCubeWires(Vector3 position, float width, float height, float length, Color color);
```

</div>



Draw cube wires


### `DrawCubeWiresV`

<div class="lang_hdr">

```ruby
Raylib.DrawCubeWiresV(position, size, color)
```

```c
void DrawCubeWiresV(Vector3 position, Vector3 size, Color color);
```

</div>



Draw cube wires (Vector version)


### `DrawSphere`

<div class="lang_hdr">

```ruby
Raylib.DrawSphere(centerPos, radius, color)
```

```c
void DrawSphere(Vector3 centerPos, float radius, Color color);
```

</div>



Draw sphere


### `DrawSphereEx`

<div class="lang_hdr">

```ruby
Raylib.DrawSphereEx(centerPos, radius, rings, slices, color)
```

```c
void DrawSphereEx(Vector3 centerPos, float radius, int rings, int slices, Color color);
```

</div>



Draw sphere with defined rings and slices


### `DrawSphereWires`

<div class="lang_hdr">

```ruby
Raylib.DrawSphereWires(centerPos, radius, rings, slices, color)
```

```c
void DrawSphereWires(Vector3 centerPos, float radius, int rings, int slices, Color color);
```

</div>



Draw sphere wires


### `DrawCylinder`

<div class="lang_hdr">

```ruby
Raylib.DrawCylinder(position, radiusTop, radiusBottom, height, sides, color)
```

```c
void DrawCylinder(Vector3 position, float radiusTop, float radiusBottom, float height, int sides, Color color);
```

</div>



Draw a cylinder/cone


### `DrawCylinderEx`

<div class="lang_hdr">

```ruby
Raylib.DrawCylinderEx(startPos, endPos, startRadius, endRadius, sides, color)
```

```c
void DrawCylinderEx(Vector3 startPos, Vector3 endPos, float startRadius, float endRadius, int sides, Color color);
```

</div>



Draw a cylinder with base at startPos and top at endPos


### `DrawCylinderWires`

<div class="lang_hdr">

```ruby
Raylib.DrawCylinderWires(position, radiusTop, radiusBottom, height, sides, color)
```

```c
void DrawCylinderWires(Vector3 position, float radiusTop, float radiusBottom, float height, int sides, Color color);
```

</div>



Draw a cylinder/cone wires


### `DrawCylinderWiresEx`

<div class="lang_hdr">

```ruby
Raylib.DrawCylinderWiresEx(startPos, endPos, startRadius, endRadius, sides, color)
```

```c
void DrawCylinderWiresEx(Vector3 startPos, Vector3 endPos, float startRadius, float endRadius, int sides, Color color);
```

</div>



Draw a cylinder wires with base at startPos and top at endPos


### `DrawCapsule`

<div class="lang_hdr">

```ruby
Raylib.DrawCapsule(startPos, endPos, radius, rings, slices, color)
```

```c
void DrawCapsule(Vector3 startPos, Vector3 endPos, float radius, int rings, int slices, Color color);
```

</div>



Draw a capsule with the center of its sphere caps at startPos and endPos


### `DrawCapsuleWires`

<div class="lang_hdr">

```ruby
Raylib.DrawCapsuleWires(startPos, endPos, radius, rings, slices, color)
```

```c
void DrawCapsuleWires(Vector3 startPos, Vector3 endPos, float radius, int rings, int slices, Color color);
```

</div>



Draw capsule wireframe with the center of its sphere caps at startPos and endPos


### `DrawPlane`

<div class="lang_hdr">

```ruby
Raylib.DrawPlane(centerPos, size, color)
```

```c
void DrawPlane(Vector3 centerPos, Vector2 size, Color color);
```

</div>



Draw a plane XZ


### `DrawRay`

<div class="lang_hdr">

```ruby
Raylib.DrawRay(ray, color)
```

```c
void DrawRay(Ray ray, Color color);
```

</div>



Draw a ray line


### `DrawGrid`

<div class="lang_hdr">

```ruby
Raylib.DrawGrid(slices, spacing)
```

```c
void DrawGrid(int slices, float spacing);
```

</div>



Draw a grid (centered at (0, 0, 0))


### `LoadModel`

<div class="lang_hdr">

```ruby
Raylib.LoadModel(fileName)
```

```c
Model LoadModel(const char * fileName);
```

</div>



Load model from files (meshes and materials)


### `LoadModelFromMesh`

<div class="lang_hdr">

```ruby
Raylib.LoadModelFromMesh(mesh)
```

```c
Model LoadModelFromMesh(Mesh mesh);
```

</div>



Load model from generated mesh (default material)


### `IsModelValid`

<div class="lang_hdr">

```ruby
Raylib.IsModelValid(model)
```

```c
bool IsModelValid(Model model);
```

</div>



Check if model is valid (loaded in GPU, VAO/VBOs)


### `UnloadModel`

<div class="lang_hdr">

```ruby
Raylib.UnloadModel(model)
```

```c
void UnloadModel(Model model);
```

</div>



Unload model (including meshes) from memory (RAM and/or VRAM)


### `GetModelBoundingBox`

<div class="lang_hdr">

```ruby
Raylib.GetModelBoundingBox(model)
```

```c
BoundingBox GetModelBoundingBox(Model model);
```

</div>



Compute model bounding box limits (considers all meshes)


### `DrawModel`

<div class="lang_hdr">

```ruby
Raylib.DrawModel(model, position, scale, tint)
```

```c
void DrawModel(Model model, Vector3 position, float scale, Color tint);
```

</div>



Draw a model (with texture if set)


### `DrawModelEx`

<div class="lang_hdr">

```ruby
Raylib.DrawModelEx(model, position, rotationAxis, rotationAngle, scale, tint)
```

```c
void DrawModelEx(Model model, Vector3 position, Vector3 rotationAxis, float rotationAngle, Vector3 scale, Color tint);
```

</div>



Draw a model with custom transform


### `DrawModelWires`

<div class="lang_hdr">

```ruby
Raylib.DrawModelWires(model, position, scale, tint)
```

```c
void DrawModelWires(Model model, Vector3 position, float scale, Color tint);
```

</div>



Draw a model wires (with texture if set)


### `DrawModelWiresEx`

<div class="lang_hdr">

```ruby
Raylib.DrawModelWiresEx(model, position, rotationAxis, rotationAngle, scale, tint)
```

```c
void DrawModelWiresEx(Model model, Vector3 position, Vector3 rotationAxis, float rotationAngle, Vector3 scale, Color tint);
```

</div>



Draw a model wires with custom transform


### `DrawBoundingBox`

<div class="lang_hdr">

```ruby
Raylib.DrawBoundingBox(box, color)
```

```c
void DrawBoundingBox(BoundingBox box, Color color);
```

</div>



Draw bounding box (wires)


### `DrawBillboard`

<div class="lang_hdr">

```ruby
Raylib.DrawBillboard(camera, texture, position, scale, tint)
```

```c
void DrawBillboard(Camera camera, Texture2D texture, Vector3 position, float scale, Color tint);
```

</div>



Draw a billboard texture


### `DrawBillboardRec`

<div class="lang_hdr">

```ruby
Raylib.DrawBillboardRec(camera, texture, rec, position, size, tint)
```

```c
void DrawBillboardRec(Camera camera, Texture2D texture, Rectangle rec, Vector3 position, Vector2 size, Color tint);
```

</div>



Draw a billboard texture defined by rectangle


### `DrawBillboardPro`

<div class="lang_hdr">

```ruby
Raylib.DrawBillboardPro(camera, texture, rec, position, up, size, origin, rotation, tint)
```

```c
void DrawBillboardPro(Camera camera, Texture2D texture, Rectangle rec, Vector3 position, Vector3 up, Vector2 size, Vector2 origin, float rotation, Color tint);
```

</div>



Draw a billboard texture defined by source rectangle with scaling and rotation


### `UploadMesh`

<div class="lang_hdr">

```ruby
Raylib.UploadMesh(mesh, dynamic)
```

```c
void UploadMesh(Mesh * mesh, bool dynamic);
```

</div>



Upload mesh vertex data in GPU and provide VAO/VBO ids


### `UnloadMesh`

<div class="lang_hdr">

```ruby
Raylib.UnloadMesh(mesh)
```

```c
void UnloadMesh(Mesh mesh);
```

</div>



Unload mesh data from CPU and GPU


### `DrawMesh`

<div class="lang_hdr">

```ruby
Raylib.DrawMesh(mesh, material, transform)
```

```c
void DrawMesh(Mesh mesh, Material material, Matrix transform);
```

</div>



Draw a 3d mesh with material and transform


### `DrawMeshInstanced`

<div class="lang_hdr">

```ruby
Raylib.DrawMeshInstanced(mesh, material, transforms, instances)
```

```c
void DrawMeshInstanced(Mesh mesh, Material material, const Matrix * transforms, int instances);
```

</div>

- `transforms` should be a [CArray](/c_array.md)
- `transforms` will create a [CArray](/c_array.md) when given an Array

Draw multiple mesh instances with material and different transforms


### `GetMeshBoundingBox`

<div class="lang_hdr">

```ruby
Raylib.GetMeshBoundingBox(mesh)
```

```c
BoundingBox GetMeshBoundingBox(Mesh mesh);
```

</div>



Compute mesh bounding box limits


### `GenMeshTangents`

<div class="lang_hdr">

```ruby
Raylib.GenMeshTangents(mesh)
```

```c
void GenMeshTangents(Mesh * mesh);
```

</div>



Compute mesh tangents


### `ExportMesh`

<div class="lang_hdr">

```ruby
Raylib.ExportMesh(mesh, fileName)
```

```c
bool ExportMesh(Mesh mesh, const char * fileName);
```

</div>



Export mesh data to file, returns true on success


### `ExportMeshAsCode`

<div class="lang_hdr">

```ruby
Raylib.ExportMeshAsCode(mesh, fileName)
```

```c
bool ExportMeshAsCode(Mesh mesh, const char * fileName);
```

</div>



Export mesh as code file (.h) defining multiple arrays of vertex attributes


### `GenMeshPoly`

<div class="lang_hdr">

```ruby
Raylib.GenMeshPoly(sides, radius)
```

```c
Mesh GenMeshPoly(int sides, float radius);
```

</div>



Generate polygonal mesh


### `GenMeshPlane`

<div class="lang_hdr">

```ruby
Raylib.GenMeshPlane(width, length, resX, resZ)
```

```c
Mesh GenMeshPlane(float width, float length, int resX, int resZ);
```

</div>



Generate plane mesh (with subdivisions)


### `GenMeshCube`

<div class="lang_hdr">

```ruby
Raylib.GenMeshCube(width, height, length)
```

```c
Mesh GenMeshCube(float width, float height, float length);
```

</div>



Generate cuboid mesh


### `GenMeshSphere`

<div class="lang_hdr">

```ruby
Raylib.GenMeshSphere(radius, rings, slices)
```

```c
Mesh GenMeshSphere(float radius, int rings, int slices);
```

</div>



Generate sphere mesh (standard sphere)


### `GenMeshHemiSphere`

<div class="lang_hdr">

```ruby
Raylib.GenMeshHemiSphere(radius, rings, slices)
```

```c
Mesh GenMeshHemiSphere(float radius, int rings, int slices);
```

</div>



Generate half-sphere mesh (no bottom cap)


### `GenMeshCylinder`

<div class="lang_hdr">

```ruby
Raylib.GenMeshCylinder(radius, height, slices)
```

```c
Mesh GenMeshCylinder(float radius, float height, int slices);
```

</div>



Generate cylinder mesh


### `GenMeshCone`

<div class="lang_hdr">

```ruby
Raylib.GenMeshCone(radius, height, slices)
```

```c
Mesh GenMeshCone(float radius, float height, int slices);
```

</div>



Generate cone/pyramid mesh


### `GenMeshTorus`

<div class="lang_hdr">

```ruby
Raylib.GenMeshTorus(radius, size, radSeg, sides)
```

```c
Mesh GenMeshTorus(float radius, float size, int radSeg, int sides);
```

</div>



Generate torus mesh


### `GenMeshKnot`

<div class="lang_hdr">

```ruby
Raylib.GenMeshKnot(radius, size, radSeg, sides)
```

```c
Mesh GenMeshKnot(float radius, float size, int radSeg, int sides);
```

</div>



Generate trefoil knot mesh


### `GenMeshHeightmap`

<div class="lang_hdr">

```ruby
Raylib.GenMeshHeightmap(heightmap, size)
```

```c
Mesh GenMeshHeightmap(Image heightmap, Vector3 size);
```

</div>



Generate heightmap mesh from image data


### `GenMeshCubicmap`

<div class="lang_hdr">

```ruby
Raylib.GenMeshCubicmap(cubicmap, cubeSize)
```

```c
Mesh GenMeshCubicmap(Image cubicmap, Vector3 cubeSize);
```

</div>



Generate cubes-based map mesh from image data


### `LoadMaterials`

<div class="lang_hdr">

```ruby
Raylib.LoadMaterials(fileName, materialCount)
```

```c
Material * LoadMaterials(const char * fileName, int * materialCount);
```

</div>



Load materials from model file


### `LoadMaterialDefault`

<div class="lang_hdr">

```ruby
Raylib.LoadMaterialDefault()
```

```c
Material LoadMaterialDefault();
```

</div>



Load default material (Supports: DIFFUSE, SPECULAR, NORMAL maps)


### `IsMaterialValid`

<div class="lang_hdr">

```ruby
Raylib.IsMaterialValid(material)
```

```c
bool IsMaterialValid(Material material);
```

</div>



Check if material is valid (shader assigned, map textures loaded in GPU)


### `UnloadMaterial`

<div class="lang_hdr">

```ruby
Raylib.UnloadMaterial(material)
```

```c
void UnloadMaterial(Material material);
```

</div>



Unload material from GPU memory (VRAM)


### `SetMaterialTexture`

<div class="lang_hdr">

```ruby
Raylib.SetMaterialTexture(material, mapType, texture)
```

```c
void SetMaterialTexture(Material * material, int mapType, Texture2D texture);
```

</div>



Set texture for a material map type (MATERIAL_MAP_DIFFUSE, MATERIAL_MAP_SPECULAR...)


### `SetModelMeshMaterial`

<div class="lang_hdr">

```ruby
Raylib.SetModelMeshMaterial(model, meshId, materialId)
```

```c
void SetModelMeshMaterial(Model * model, int meshId, int materialId);
```

</div>



Set material for a mesh


### `UpdateModelAnimation`

<div class="lang_hdr">

```ruby
Raylib.UpdateModelAnimation(model, anim, frame)
```

```c
void UpdateModelAnimation(Model model, ModelAnimation anim, float frame);
```

</div>



Update model animation pose (vertex buffers and bone matrices)


### `UpdateModelAnimationEx`

<div class="lang_hdr">

```ruby
Raylib.UpdateModelAnimationEx(model, animA, frameA, animB, frameB, blend)
```

```c
void UpdateModelAnimationEx(Model model, ModelAnimation animA, float frameA, ModelAnimation animB, float frameB, float blend);
```

</div>



Update model animation pose, blending two animations


### `IsModelAnimationValid`

<div class="lang_hdr">

```ruby
Raylib.IsModelAnimationValid(model, anim)
```

```c
bool IsModelAnimationValid(Model model, ModelAnimation anim);
```

</div>



Check model animation skeleton match


### `CheckCollisionSpheres`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionSpheres(center1, radius1, center2, radius2)
```

```c
bool CheckCollisionSpheres(Vector3 center1, float radius1, Vector3 center2, float radius2);
```

</div>



Check collision between two spheres


### `CheckCollisionBoxes`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionBoxes(box1, box2)
```

```c
bool CheckCollisionBoxes(BoundingBox box1, BoundingBox box2);
```

</div>



Check collision between two bounding boxes


### `CheckCollisionBoxSphere`

<div class="lang_hdr">

```ruby
Raylib.CheckCollisionBoxSphere(box, center, radius)
```

```c
bool CheckCollisionBoxSphere(BoundingBox box, Vector3 center, float radius);
```

</div>



Check collision between box and sphere


### `GetRayCollisionSphere`

<div class="lang_hdr">

```ruby
Raylib.GetRayCollisionSphere(ray, center, radius)
```

```c
RayCollision GetRayCollisionSphere(Ray ray, Vector3 center, float radius);
```

</div>



Get collision info between ray and sphere


### `GetRayCollisionBox`

<div class="lang_hdr">

```ruby
Raylib.GetRayCollisionBox(ray, box)
```

```c
RayCollision GetRayCollisionBox(Ray ray, BoundingBox box);
```

</div>



Get collision info between ray and box


### `GetRayCollisionMesh`

<div class="lang_hdr">

```ruby
Raylib.GetRayCollisionMesh(ray, mesh, transform)
```

```c
RayCollision GetRayCollisionMesh(Ray ray, Mesh mesh, Matrix transform);
```

</div>



Get collision info between ray and mesh


### `GetRayCollisionTriangle`

<div class="lang_hdr">

```ruby
Raylib.GetRayCollisionTriangle(ray, p1, p2, p3)
```

```c
RayCollision GetRayCollisionTriangle(Ray ray, Vector3 p1, Vector3 p2, Vector3 p3);
```

</div>



Get collision info between ray and triangle


### `GetRayCollisionQuad`

<div class="lang_hdr">

```ruby
Raylib.GetRayCollisionQuad(ray, p1, p2, p3, p4)
```

```c
RayCollision GetRayCollisionQuad(Ray ray, Vector3 p1, Vector3 p2, Vector3 p3, Vector3 p4);
```

</div>



Get collision info between ray and quad

