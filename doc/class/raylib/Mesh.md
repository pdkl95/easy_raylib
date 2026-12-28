# Mesh (raylib)

### Class Method List

[`initialize_params`](#meshinitialize_params), [`new`](#meshnew)

### Instance Method List

[`animNormals`](#animnormals), [`animNormals=`](#animnormals_equals), [`animVertices`](#animvertices), [`animVertices=`](#animvertices_equals), [`boneCount`](#bonecount), [`boneCount=`](#bonecount_equals), [`boneIndices`](#boneindices), [`boneIndices=`](#boneindices_equals), [`boneWeights`](#boneweights), [`boneWeights=`](#boneweights_equals), [`bytesize`](#bytesize), [`colors`](#colors), [`colors=`](#colors_equals), [`copy`](#copy), [`draw!`](#draw_bang), [`export`](#export), [`gen_tangents!`](#gen_tangents_bang), [`get_bounding_box`](#get_bounding_box), [`indices`](#indices), [`indices=`](#indices_equals), [`normals`](#normals), [`normals=`](#normals_equals), [`set`](#set), [`tangents`](#tangents), [`tangents=`](#tangents_equals), [`texcoords`](#texcoords), [`texcoords2`](#texcoords2), [`texcoords2=`](#texcoords2_equals), [`texcoords=`](#texcoords_equals), [`to_model`](#to_model), [`triangleCount`](#trianglecount), [`triangleCount=`](#trianglecount_equals), [`unload!`](#unload_bang), [`upload!`](#upload_bang), [`vaoId`](#vaoid), [`vaoId=`](#vaoid_equals), [`vboId`](#vboid), [`vboId=`](#vboid_equals), [`vertexCount`](#vertexcount), [`vertexCount=`](#vertexcount_equals), [`vertices`](#vertices), [`vertices=`](#vertices_equals)

## Class Methods

### `Mesh.initialize_params`

```ruby
Mesh.initialize_params
```



Returns `[:vertexCount, :triangleCount, :vertices, :texcoords, :texcoords, :normals, :tangents, :colors, :indices, :boneCount, :boneIndices, :boneWeights, :animVertices, :animNormals, :vaoId, :vboId]`


### `Mesh.new`

```ruby
Mesh.new()
Mesh.new(vertexCount, triangleCount, vertices, texcoords, texcoords, normals, tangents, colors, indices, boneCount, boneIndices, boneWeights, animVertices, animNormals, vaoId, vboId)
Mesh.new([vertexCount, triangleCount, vertices, texcoords, texcoords, normals, tangents, colors, indices, boneCount, boneIndices, boneWeights, animVertices, animNormals, vaoId, vboId])
Mesh.new(vertexCount: Integer, triangleCount: Integer, vertices: Float[], texcoords: Float[], texcoords: Float[], normals: Float[], tangents: Float[], colors: Integer0to255[], indices: UnsignedInteger[], boneCount: Integer, boneIndices: Integer0to255[], boneWeights: Float[], animVertices: Float[], animNormals: Float[], vaoId: UnsignedInteger, vboId: UnsignedInteger[])
```



Create a new `Mesh`



## Instance Methods

### `#animNormals`

```ruby
mesh.animNormals
```



Get field `animNormals` of `struct Mesh`

Animated normals (after bones transformations)


### `#animNormals=` {#animnormals_equals}

```ruby
mesh.animNormals = new_value
```



Set field `animNormals` of `struct Mesh` to `new_value`

Animated normals (after bones transformations)


### `#animVertices`

```ruby
mesh.animVertices
```



Get field `animVertices` of `struct Mesh`

Animated vertex positions (after bones transformations)


### `#animVertices=` {#animvertices_equals}

```ruby
mesh.animVertices = new_value
```



Set field `animVertices` of `struct Mesh` to `new_value`

Animated vertex positions (after bones transformations)


### `#boneCount`

```ruby
mesh.boneCount
```



Get field `boneCount` of `struct Mesh`

Number of bones (MAX: 256 bones)


### `#boneCount=` {#bonecount_equals}

```ruby
mesh.boneCount = new_value
```



Set field `boneCount` of `struct Mesh` to `new_value`

Number of bones (MAX: 256 bones)


### `#boneIndices`

```ruby
mesh.boneIndices
```



Get field `boneIndices` of `struct Mesh`

Vertex bone indices, up to 4 bones influence by vertex (skinning) (shader-location = 6)


### `#boneIndices=` {#boneindices_equals}

```ruby
mesh.boneIndices = new_value
```



Set field `boneIndices` of `struct Mesh` to `new_value`

Vertex bone indices, up to 4 bones influence by vertex (skinning) (shader-location = 6)


### `#boneWeights`

```ruby
mesh.boneWeights
```



Get field `boneWeights` of `struct Mesh`

Vertex bone weight, up to 4 bones influence by vertex (skinning) (shader-location = 7)


### `#boneWeights=` {#boneweights_equals}

```ruby
mesh.boneWeights = new_value
```



Set field `boneWeights` of `struct Mesh` to `new_value`

Vertex bone weight, up to 4 bones influence by vertex (skinning) (shader-location = 7)


### `#bytesize`

```ruby
mesh.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#colors`

```ruby
mesh.colors
```



Get field `colors` of `struct Mesh`

Vertex colors (RGBA - 4 components per vertex) (shader-location = 3)


### `#colors=` {#colors_equals}

```ruby
mesh.colors = new_value
```



Set field `colors` of `struct Mesh` to `new_value`

Vertex colors (RGBA - 4 components per vertex) (shader-location = 3)


### `#copy`

```ruby
mesh.copy( other_object_with_Mesh_getters )
```



Calls `#vertexCount`, `#triangleCount`, `#vertices`, `#texcoords`, `#texcoords`, `#normals`, `#tangents`, `#colors`, `#indices`, `#boneCount`, `#boneIndices`, `#boneWeights`, `#animVertices`, `#animNormals`, `#vaoId`, `#vboId` on the given object and writes the returned values to the corresponding attribute on self.


### `#draw!` {#draw_bang}

```ruby
mesh.draw!(material, transform)
```



Alternative to [`DrawMesh(mesh, material, transform)`](/functions/raylib/rmodels.html#drawmesh)

Draw a 3d mesh with material and transform


### `#export`

```ruby
mesh.export(fileName)
```



Alternative to [`ExportMesh(mesh, fileName)`](/functions/raylib/rmodels.html#exportmesh)

Export mesh data to file, returns true on success


### `#gen_tangents!` {#gen_tangents_bang}

```ruby
mesh.gen_tangents!
```



Alternative to [`GenMeshTangents(mesh)`](/functions/raylib/rmodels.html#genmeshtangents)

Compute mesh tangents


### `#get_bounding_box`

```ruby
mesh.get_bounding_box
```



Alternative to [`GetMeshBoundingBox(mesh)`](/functions/raylib/rmodels.html#getmeshboundingbox)

Compute mesh bounding box limits


### `#indices`

```ruby
mesh.indices
```



Get field `indices` of `struct Mesh`

Vertex indices (in case vertex data comes indexed)


### `#indices=` {#indices_equals}

```ruby
mesh.indices = new_value
```



Set field `indices` of `struct Mesh` to `new_value`

Vertex indices (in case vertex data comes indexed)


### `#normals`

```ruby
mesh.normals
```



Get field `normals` of `struct Mesh`

Vertex normals (XYZ - 3 components per vertex) (shader-location = 2)


### `#normals=` {#normals_equals}

```ruby
mesh.normals = new_value
```



Set field `normals` of `struct Mesh` to `new_value`

Vertex normals (XYZ - 3 components per vertex) (shader-location = 2)


### `#set`

```ruby
mesh.set()
```



Writes the given args to self, similar to `.new`


### `#tangents`

```ruby
mesh.tangents
```



Get field `tangents` of `struct Mesh`

Vertex tangents (XYZW - 4 components per vertex) (shader-location = 4)


### `#tangents=` {#tangents_equals}

```ruby
mesh.tangents = new_value
```



Set field `tangents` of `struct Mesh` to `new_value`

Vertex tangents (XYZW - 4 components per vertex) (shader-location = 4)


### `#texcoords`

```ruby
mesh.texcoords
```



Get field `texcoords` of `struct Mesh`

Vertex texture coordinates (UV - 2 components per vertex) (shader-location = 1)


### `#texcoords2`

```ruby
mesh.texcoords2
```



Get field `texcoords2` of `struct Mesh`

Vertex texture second coordinates (UV - 2 components per vertex) (shader-location = 5)


### `#texcoords2=` {#texcoords2_equals}

```ruby
mesh.texcoords2 = new_value
```



Set field `texcoords2` of `struct Mesh` to `new_value`

Vertex texture second coordinates (UV - 2 components per vertex) (shader-location = 5)


### `#texcoords=` {#texcoords_equals}

```ruby
mesh.texcoords = new_value
```



Set field `texcoords` of `struct Mesh` to `new_value`

Vertex texture coordinates (UV - 2 components per vertex) (shader-location = 1)


### `#to_model`

```ruby
mesh.to_model
```



Alternative to [`LoadModelFromMesh(mesh)`](/functions/raylib/rmodels.html#loadmodelfrommesh)

Load model from generated mesh (default material)


### `#triangleCount`

```ruby
mesh.triangleCount
```



Get field `triangleCount` of `struct Mesh`

Number of triangles stored (indexed or not)


### `#triangleCount=` {#trianglecount_equals}

```ruby
mesh.triangleCount = new_value
```



Set field `triangleCount` of `struct Mesh` to `new_value`

Number of triangles stored (indexed or not)


### `#unload!` {#unload_bang}

```ruby
mesh.unload!
```



Alternative to [`UnloadMesh(mesh)`](/functions/raylib/rmodels.html#unloadmesh)

Unload mesh data from CPU and GPU


### `#upload!` {#upload_bang}

```ruby
mesh.upload!(dynamic)
```



Alternative to [`UploadMesh(mesh, dynamic)`](/functions/raylib/rmodels.html#uploadmesh)

Upload mesh vertex data in GPU and provide VAO/VBO ids


### `#vaoId`

```ruby
mesh.vaoId
```



Get field `vaoId` of `struct Mesh`

OpenGL Vertex Array Object id


### `#vaoId=` {#vaoid_equals}

```ruby
mesh.vaoId = new_value
```



Set field `vaoId` of `struct Mesh` to `new_value`

OpenGL Vertex Array Object id


### `#vboId`

```ruby
mesh.vboId
```



Get field `vboId` of `struct Mesh`

OpenGL Vertex Buffer Objects id (default vertex data)


### `#vboId=` {#vboid_equals}

```ruby
mesh.vboId = new_value
```



Set field `vboId` of `struct Mesh` to `new_value`

OpenGL Vertex Buffer Objects id (default vertex data)


### `#vertexCount`

```ruby
mesh.vertexCount
```



Get field `vertexCount` of `struct Mesh`

Number of vertices stored in arrays


### `#vertexCount=` {#vertexcount_equals}

```ruby
mesh.vertexCount = new_value
```



Set field `vertexCount` of `struct Mesh` to `new_value`

Number of vertices stored in arrays


### `#vertices`

```ruby
mesh.vertices
```



Get field `vertices` of `struct Mesh`

Vertex position (XYZ - 3 components per vertex) (shader-location = 0)


### `#vertices=` {#vertices_equals}

```ruby
mesh.vertices = new_value
```



Set field `vertices` of `struct Mesh` to `new_value`

Vertex position (XYZ - 3 components per vertex) (shader-location = 0)

