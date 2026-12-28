# Camera2D (raylib)

### Class Method List

[`initialize_params`](#camera2dinitialize_params), [`new`](#camera2dnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`get_matrix_2d`](#get_matrix_2d), [`offset`](#offset), [`offset=`](#offset_equals), [`rotation`](#rotation), [`rotation=`](#rotation_equals), [`screen_to_world_2d`](#screen_to_world_2d), [`screen_to_world_ray`](#screen_to_world_ray), [`screen_to_world_ray_ex`](#screen_to_world_ray_ex), [`set`](#set), [`target`](#target), [`target=`](#target_equals), [`world_to_screen_2d`](#world_to_screen_2d), [`zoom`](#zoom), [`zoom=`](#zoom_equals)

## Class Methods

### `Camera2D.initialize_params`

```ruby
Camera2D.initialize_params
```



Returns `[:offset, :target, :rotation, :zoom]`


### `Camera2D.new`

```ruby
Camera2D.new()
Camera2D.new(offset, target, rotation, zoom)
Camera2D.new([offset, target, rotation, zoom])
Camera2D.new(offset: Vector2, target: Vector2, rotation: Float, zoom: Float)
```



Create a new `Camera2D`



## Instance Methods

### `#bytesize`

```ruby
camera2d.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
camera2d.copy( other_object_with_Camera2D_getters )
```



Calls `#offset`, `#target`, `#rotation`, `#zoom` on the given object and writes the returned values to the corresponding attribute on self.


### `#get_matrix_2d`

```ruby
camera2d.get_matrix_2d
```



Alternative to [`GetCameraMatrix2D(camera)`](/functions/raylib/rcore.html#getcameramatrix2d)

Get camera 2d transform matrix


### `#offset`

```ruby
camera2d.offset
```



Get field `offset` of `struct Camera2D`

Camera offset (screen space offset from window origin, unscaled by DPI, real pixel size)


### `#offset=` {#offset_equals}

```ruby
camera2d.offset = new_value
```



Set field `offset` of `struct Camera2D` to `new_value`

Camera offset (screen space offset from window origin, unscaled by DPI, real pixel size)


### `#rotation`

```ruby
camera2d.rotation
```



Get field `rotation` of `struct Camera2D`

Camera rotation in degrees (pivots around target)


### `#rotation=` {#rotation_equals}

```ruby
camera2d.rotation = new_value
```



Set field `rotation` of `struct Camera2D` to `new_value`

Camera rotation in degrees (pivots around target)


### `#screen_to_world_2d`

```ruby
camera2d.screen_to_world_2d(position)
```



Alternative to [`GetScreenToWorld2D(position, camera)`](/functions/raylib/rcore.html#getscreentoworld2d)

Get world space position for a 2d camera screen space position


### `#screen_to_world_ray`

```ruby
camera2d.screen_to_world_ray(position)
```



Alternative to [`GetScreenToWorldRay(position, camera)`](/functions/raylib/rcore.html#getscreentoworldray)

Get a ray trace from screen position (i.e mouse)


### `#screen_to_world_ray_ex`

```ruby
camera2d.screen_to_world_ray_ex(position, width, height)
```



Alternative to [`GetScreenToWorldRayEx(position, camera, width, height)`](/functions/raylib/rcore.html#getscreentoworldrayex)

Get a ray trace from screen position (i.e mouse) in a viewport


### `#set`

```ruby
camera2d.set()
```



Writes the given args to self, similar to `.new`


### `#target`

```ruby
camera2d.target
```



Get field `target` of `struct Camera2D`

Camera target (world space target point that is mapped to screen space offset)


### `#target=` {#target_equals}

```ruby
camera2d.target = new_value
```



Set field `target` of `struct Camera2D` to `new_value`

Camera target (world space target point that is mapped to screen space offset)


### `#world_to_screen_2d`

```ruby
camera2d.world_to_screen_2d(position)
```



Alternative to [`GetWorldToScreen2D(position, camera)`](/functions/raylib/rcore.html#getworldtoscreen2d)

Get screen space position for a 2d camera world space position


### `#zoom`

```ruby
camera2d.zoom
```



Get field `zoom` of `struct Camera2D`

Camera zoom (scaling around target), must not be set to 0, set to 1.0f for no scale


### `#zoom=` {#zoom_equals}

```ruby
camera2d.zoom = new_value
```



Set field `zoom` of `struct Camera2D` to `new_value`

Camera zoom (scaling around target), must not be set to 0, set to 1.0f for no scale

