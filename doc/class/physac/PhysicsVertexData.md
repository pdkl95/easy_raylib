# PhysicsVertexData (physac)

### Class Method List

[`initialize_params`](#physicsvertexdatainitialize_params), [`new`](#physicsvertexdatanew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`normals`](#normals), [`normals=`](#normals_equals), [`positions`](#positions), [`positions=`](#positions_equals), [`set`](#set), [`vertexCount`](#vertexcount), [`vertexCount=`](#vertexcount_equals)

## Class Methods

### `PhysicsVertexData.initialize_params`

```ruby
PhysicsVertexData.initialize_params
```



Returns `[:vertexCount, :positions, :normals]`


### `PhysicsVertexData.new`

```ruby
PhysicsVertexData.new()
PhysicsVertexData.new(vertexCount, positions, normals)
PhysicsVertexData.new([vertexCount, positions, normals])
PhysicsVertexData.new(vertexCount: UnsignedInteger, positions: Vector2[PHYSAC_MAX_VERTICES], normals: Vector2[PHYSAC_MAX_VERTICES])
```



Create a new `PhysicsVertexData`



## Instance Methods

### `#bytesize`

```ruby
physicsvertexdata.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
physicsvertexdata.copy( other_object_with_PhysicsVertexData_getters )
```



Calls `#vertexCount`, `#positions`, `#normals` on the given object and writes the returned values to the corresponding attribute on self.


### `#normals`

```ruby
physicsvertexdata.normals
```



Get field `normals` of `struct PhysicsVertexData`

Vertex normals vectors


### `#normals=` {#normals_equals}

```ruby
physicsvertexdata.normals = new_value
```



Set field `normals` of `struct PhysicsVertexData` to `new_value`

Vertex normals vectors


### `#positions`

```ruby
physicsvertexdata.positions
```



Get field `positions` of `struct PhysicsVertexData`

Vertex positions vectors


### `#positions=` {#positions_equals}

```ruby
physicsvertexdata.positions = new_value
```



Set field `positions` of `struct PhysicsVertexData` to `new_value`

Vertex positions vectors


### `#set`

```ruby
physicsvertexdata.set()
```



Writes the given args to self, similar to `.new`


### `#vertexCount`

```ruby
physicsvertexdata.vertexCount
```



Get field `vertexCount` of `struct PhysicsVertexData`

Vertex count (positions and normals)


### `#vertexCount=` {#vertexcount_equals}

```ruby
physicsvertexdata.vertexCount = new_value
```



Set field `vertexCount` of `struct PhysicsVertexData` to `new_value`

Vertex count (positions and normals)

