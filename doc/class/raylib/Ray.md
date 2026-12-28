# Ray (raylib)

### Class Method List

[`initialize_params`](#rayinitialize_params), [`new`](#raynew)

### Instance Method List

[`bytesize`](#bytesize), [`check_collision_box`](#check_collision_box), [`check_collision_mesh`](#check_collision_mesh), [`check_collision_quad`](#check_collision_quad), [`check_collision_sphere`](#check_collision_sphere), [`check_collision_triangle`](#check_collision_triangle), [`copy`](#copy), [`direction`](#direction), [`direction=`](#direction_equals), [`position`](#position), [`position=`](#position_equals), [`set`](#set)

## Class Methods

### `Ray.initialize_params`

```ruby
Ray.initialize_params
```



Returns `[:position, :direction]`


### `Ray.new`

```ruby
Ray.new()
Ray.new(position, direction)
Ray.new([position, direction])
Ray.new(position: Vector3, direction: Vector3)
```



Create a new `Ray`



## Instance Methods

### `#bytesize`

```ruby
ray.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#check_collision_box`

```ruby
ray.check_collision_box(box)
```



Alternative to [`GetRayCollisionBox(ray, box)`](/functions/raylib/rmodels.html#getraycollisionbox)

Get collision info between ray and box


### `#check_collision_mesh`

```ruby
ray.check_collision_mesh(mesh, transform)
```



Alternative to [`GetRayCollisionMesh(ray, mesh, transform)`](/functions/raylib/rmodels.html#getraycollisionmesh)

Get collision info between ray and mesh


### `#check_collision_quad`

```ruby
ray.check_collision_quad(p1, p2, p3, p4)
```



Alternative to [`GetRayCollisionQuad(ray, p1, p2, p3, p4)`](/functions/raylib/rmodels.html#getraycollisionquad)

Get collision info between ray and quad


### `#check_collision_sphere`

```ruby
ray.check_collision_sphere(center, radius)
```



Alternative to [`GetRayCollisionSphere(ray, center, radius)`](/functions/raylib/rmodels.html#getraycollisionsphere)

Get collision info between ray and sphere


### `#check_collision_triangle`

```ruby
ray.check_collision_triangle(p1, p2, p3)
```



Alternative to [`GetRayCollisionTriangle(ray, p1, p2, p3)`](/functions/raylib/rmodels.html#getraycollisiontriangle)

Get collision info between ray and triangle


### `#copy`

```ruby
ray.copy( other_object_with_Ray_getters )
```



Calls `#position`, `#direction` on the given object and writes the returned values to the corresponding attribute on self.


### `#direction`

```ruby
ray.direction
```



Get field `direction` of `struct Ray`

Ray direction (normalized)


### `#direction=` {#direction_equals}

```ruby
ray.direction = new_value
```



Set field `direction` of `struct Ray` to `new_value`

Ray direction (normalized)


### `#position`

```ruby
ray.position
```



Get field `position` of `struct Ray`

Ray position (origin)


### `#position=` {#position_equals}

```ruby
ray.position = new_value
```



Set field `position` of `struct Ray` to `new_value`

Ray position (origin)


### `#set`

```ruby
ray.set()
```



Writes the given args to self, similar to `.new`

