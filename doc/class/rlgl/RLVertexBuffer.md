# RLVertexBuffer (rlgl)

### Class Method List

[`new`](#rlvertexbuffernew)

### Instance Method List

[`colors`](#colors), [`colors=`](#colors_equals), [`elementCount`](#elementcount), [`elementCount=`](#elementcount_equals), [`indices`](#indices), [`indices=`](#indices_equals), [`normals`](#normals), [`normals=`](#normals_equals), [`texcoords`](#texcoords), [`texcoords=`](#texcoords_equals), [`vaoId`](#vaoid), [`vaoId=`](#vaoid_equals), [`vboId`](#vboid), [`vboId=`](#vboid_equals), [`vertices`](#vertices), [`vertices=`](#vertices_equals)

## Class Methods

### `RLVertexBuffer.new`

```ruby
RLVertexBuffer.new()
RLVertexBuffer.new(elementCount, vertices, texcoords, normals, colors, indices, vaoId, vboId)
RLVertexBuffer.new([elementCount, vertices, texcoords, normals, colors, indices, vaoId, vboId])
RLVertexBuffer.new(elementCount: Integer, vertices: Float[], texcoords: Float[], normals: Float[], colors: Integer0to255[], indices: UnsignedInteger[], vaoId: UnsignedInteger, vboId: UnsignedInteger[5])
```



Create a new `RLVertexBuffer`



## Instance Methods

### `#colors`

```ruby
rlvertexbuffer.colors
```



Get field `colors` of `struct RLVertexBuffer`

Vertex colors (RGBA - 4 components per vertex) (shader-location = 3)


### `#colors=` {#colors_equals}

```ruby
rlvertexbuffer.colors = new_value
```



Set field `colors` of `struct RLVertexBuffer` to `new_value`

Vertex colors (RGBA - 4 components per vertex) (shader-location = 3)


### `#elementCount`

```ruby
rlvertexbuffer.elementCount
```



Get field `elementCount` of `struct RLVertexBuffer`

Number of elements in the buffer (QUADS)


### `#elementCount=` {#elementcount_equals}

```ruby
rlvertexbuffer.elementCount = new_value
```



Set field `elementCount` of `struct RLVertexBuffer` to `new_value`

Number of elements in the buffer (QUADS)


### `#indices`

```ruby
rlvertexbuffer.indices
```



Get field `indices` of `struct RLVertexBuffer`

Vertex indices (in case vertex data comes indexed) (6 indices per quad)


### `#indices=` {#indices_equals}

```ruby
rlvertexbuffer.indices = new_value
```



Set field `indices` of `struct RLVertexBuffer` to `new_value`

Vertex indices (in case vertex data comes indexed) (6 indices per quad)


### `#normals`

```ruby
rlvertexbuffer.normals
```



Get field `normals` of `struct RLVertexBuffer`

Vertex normal (XYZ - 3 components per vertex) (shader-location = 2)


### `#normals=` {#normals_equals}

```ruby
rlvertexbuffer.normals = new_value
```



Set field `normals` of `struct RLVertexBuffer` to `new_value`

Vertex normal (XYZ - 3 components per vertex) (shader-location = 2)


### `#texcoords`

```ruby
rlvertexbuffer.texcoords
```



Get field `texcoords` of `struct RLVertexBuffer`

Vertex texture coordinates (UV - 2 components per vertex) (shader-location = 1)


### `#texcoords=` {#texcoords_equals}

```ruby
rlvertexbuffer.texcoords = new_value
```



Set field `texcoords` of `struct RLVertexBuffer` to `new_value`

Vertex texture coordinates (UV - 2 components per vertex) (shader-location = 1)


### `#vaoId`

```ruby
rlvertexbuffer.vaoId
```



Get field `vaoId` of `struct RLVertexBuffer`

OpenGL Vertex Array Object id


### `#vaoId=` {#vaoid_equals}

```ruby
rlvertexbuffer.vaoId = new_value
```



Set field `vaoId` of `struct RLVertexBuffer` to `new_value`

OpenGL Vertex Array Object id


### `#vboId`

```ruby
rlvertexbuffer.vboId
```



Get field `vboId` of `struct RLVertexBuffer`

OpenGL Vertex Buffer Objects id (5 types of vertex data)


### `#vboId=` {#vboid_equals}

```ruby
rlvertexbuffer.vboId = new_value
```



Set field `vboId` of `struct RLVertexBuffer` to `new_value`

OpenGL Vertex Buffer Objects id (5 types of vertex data)


### `#vertices`

```ruby
rlvertexbuffer.vertices
```



Get field `vertices` of `struct RLVertexBuffer`

Vertex position (XYZ - 3 components per vertex) (shader-location = 0)


### `#vertices=` {#vertices_equals}

```ruby
rlvertexbuffer.vertices = new_value
```



Set field `vertices` of `struct RLVertexBuffer` to `new_value`

Vertex position (XYZ - 3 components per vertex) (shader-location = 0)

