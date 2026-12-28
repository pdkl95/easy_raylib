# RayCollision (raylib)

### Class Method List

[`initialize_params`](#raycollisioninitialize_params), [`new`](#raycollisionnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`distance`](#distance), [`distance=`](#distance_equals), [`hit`](#hit), [`hit=`](#hit_equals), [`normal`](#normal), [`normal=`](#normal_equals), [`point`](#point), [`point=`](#point_equals), [`set`](#set)

## Class Methods

### `RayCollision.initialize_params`

```ruby
RayCollision.initialize_params
```



Returns `[:hit, :distance, :point, :normal]`


### `RayCollision.new`

```ruby
RayCollision.new()
RayCollision.new(hit, distance, point, normal)
RayCollision.new([hit, distance, point, normal])
RayCollision.new(hit: bool, distance: Float, point: Vector3, normal: Vector3)
```



Create a new `RayCollision`



## Instance Methods

### `#bytesize`

```ruby
raycollision.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
raycollision.copy( other_object_with_RayCollision_getters )
```



Calls `#hit`, `#distance`, `#point`, `#normal` on the given object and writes the returned values to the corresponding attribute on self.


### `#distance`

```ruby
raycollision.distance
```



Get field `distance` of `struct RayCollision`

Distance to the nearest hit


### `#distance=` {#distance_equals}

```ruby
raycollision.distance = new_value
```



Set field `distance` of `struct RayCollision` to `new_value`

Distance to the nearest hit


### `#hit`

```ruby
raycollision.hit
```



Get field `hit` of `struct RayCollision`

Did the ray hit something?


### `#hit=` {#hit_equals}

```ruby
raycollision.hit = new_value
```



Set field `hit` of `struct RayCollision` to `new_value`

Did the ray hit something?


### `#normal`

```ruby
raycollision.normal
```



Get field `normal` of `struct RayCollision`

Surface normal of hit


### `#normal=` {#normal_equals}

```ruby
raycollision.normal = new_value
```



Set field `normal` of `struct RayCollision` to `new_value`

Surface normal of hit


### `#point`

```ruby
raycollision.point
```



Get field `point` of `struct RayCollision`

Point of the nearest hit


### `#point=` {#point_equals}

```ruby
raycollision.point = new_value
```



Set field `point` of `struct RayCollision` to `new_value`

Point of the nearest hit


### `#set`

```ruby
raycollision.set()
```



Writes the given args to self, similar to `.new`

