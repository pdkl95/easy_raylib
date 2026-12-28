# PhysicsShape (physac)

### Class Method List

[`initialize_params`](#physicsshapeinitialize_params), [`new`](#physicsshapenew)

### Instance Method List

[`body`](#body), [`body=`](#body_equals), [`bytesize`](#bytesize), [`copy`](#copy), [`radius`](#radius), [`radius=`](#radius_equals), [`set`](#set), [`transform`](#transform), [`transform=`](#transform_equals), [`type`](#type), [`type=`](#type_equals), [`vertexData`](#vertexdata), [`vertexData=`](#vertexdata_equals)

## Class Methods

### `PhysicsShape.initialize_params`

```ruby
PhysicsShape.initialize_params
```



Returns `[:type, :body, :vertexData, :radius, :transform]`


### `PhysicsShape.new`

```ruby
PhysicsShape.new()
PhysicsShape.new(type, body, vertexData, radius, transform)
PhysicsShape.new([type, body, vertexData, radius, transform])
PhysicsShape.new(type: PhysicsShapeType, body: PhysicsBody, vertexData: PhysicsVertexData, radius: Float, transform: Matrix2x2)
```



Create a new `PhysicsShape`



## Instance Methods

### `#body`

```ruby
physicsshape.body
```



Get field `body` of `struct PhysicsShape`

Shape physics body data pointer


### `#body=` {#body_equals}

```ruby
physicsshape.body = new_value
```



Set field `body` of `struct PhysicsShape` to `new_value`

Shape physics body data pointer


### `#bytesize`

```ruby
physicsshape.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
physicsshape.copy( other_object_with_PhysicsShape_getters )
```



Calls `#type`, `#body`, `#vertexData`, `#radius`, `#transform` on the given object and writes the returned values to the corresponding attribute on self.


### `#radius`

```ruby
physicsshape.radius
```



Get field `radius` of `struct PhysicsShape`

Shape radius (used for circle shapes)


### `#radius=` {#radius_equals}

```ruby
physicsshape.radius = new_value
```



Set field `radius` of `struct PhysicsShape` to `new_value`

Shape radius (used for circle shapes)


### `#set`

```ruby
physicsshape.set()
```



Writes the given args to self, similar to `.new`


### `#transform`

```ruby
physicsshape.transform
```



Get field `transform` of `struct PhysicsShape`

Vertices transform matrix 2x2


### `#transform=` {#transform_equals}

```ruby
physicsshape.transform = new_value
```



Set field `transform` of `struct PhysicsShape` to `new_value`

Vertices transform matrix 2x2


### `#type`

```ruby
physicsshape.type
```



Get field `type` of `struct PhysicsShape`

Shape type (circle or polygon)


### `#type=` {#type_equals}

```ruby
physicsshape.type = new_value
```



Set field `type` of `struct PhysicsShape` to `new_value`

Shape type (circle or polygon)


### `#vertexData`

```ruby
physicsshape.vertexData
```



Get field `vertexData` of `struct PhysicsShape`

Shape vertices data (used for polygon shapes)


### `#vertexData=` {#vertexdata_equals}

```ruby
physicsshape.vertexData = new_value
```



Set field `vertexData` of `struct PhysicsShape` to `new_value`

Shape vertices data (used for polygon shapes)

