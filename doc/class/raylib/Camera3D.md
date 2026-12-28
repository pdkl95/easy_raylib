# Camera3D (raylib)

### Class Method List

[`initialize_params`](#camera3dinitialize_params), [`new`](#camera3dnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`fovy`](#fovy), [`fovy=`](#fovy_equals), [`get_matrix`](#get_matrix), [`position`](#position), [`position=`](#position_equals), [`projection`](#projection), [`projection=`](#projection_equals), [`projection_name`](#projection_name), [`set`](#set), [`target`](#target), [`target=`](#target_equals), [`up`](#up), [`up=`](#up_equals), [`update`](#update), [`update_pro`](#update_pro), [`world_to_screen`](#world_to_screen), [`world_to_screen_ex`](#world_to_screen_ex)

## Class Methods

### `Camera3D.initialize_params`

```ruby
Camera3D.initialize_params
```



Returns `[:position, :target, :up, :fovy, :projection]`


### `Camera3D.new`

```ruby
Camera3D.new()
Camera3D.new(position, target, up, fovy, projection)
Camera3D.new([position, target, up, fovy, projection])
Camera3D.new(position: Vector3, target: Vector3, up: Vector3, fovy: Float, projection: Integer)
```



Create a new `Camera3D`



## Instance Methods

### `#bytesize`

```ruby
camera3d.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
camera3d.copy( other_object_with_Camera3D_getters )
```



Calls `#position`, `#target`, `#up`, `#fovy`, `#projection` on the given object and writes the returned values to the corresponding attribute on self.


### `#fovy`

```ruby
camera3d.fovy
```



Get field `fovy` of `struct Camera3D`

Camera field-of-view aperture in Y (degrees) in perspective, used as near plane height in world units in orthographic


### `#fovy=` {#fovy_equals}

```ruby
camera3d.fovy = new_value
```



Set field `fovy` of `struct Camera3D` to `new_value`

Camera field-of-view aperture in Y (degrees) in perspective, used as near plane height in world units in orthographic


### `#get_matrix`

```ruby
camera3d.get_matrix
```



Alternative to [`GetCameraMatrix(camera)`](/functions/raylib/rcore.html#getcameramatrix)

Get camera transform matrix (view matrix)


### `#position`

```ruby
camera3d.position
```



Get field `position` of `struct Camera3D`

Camera position


### `#position=` {#position_equals}

```ruby
camera3d.position = new_value
```



Set field `position` of `struct Camera3D` to `new_value`

Camera position


### `#projection`

```ruby
camera3d.projection
```



Get field `projection` of `struct Camera3D`

Camera projection: CAMERA_PERSPECTIVE or CAMERA_ORTHOGRAPHIC


### `#projection=` {#projection_equals}

```ruby
camera3d.projection = new_value
```



Set field `projection` of `struct Camera3D` to `new_value`

Camera projection: CAMERA_PERSPECTIVE or CAMERA_ORTHOGRAPHIC


### `#projection_name`

```ruby
camera3d.projection_name
```



Returns the `String` name of the [`#projection`](#projection).


### `#set`

```ruby
camera3d.set()
```



Writes the given args to self, similar to `.new`


### `#target`

```ruby
camera3d.target
```



Get field `target` of `struct Camera3D`

Camera target it looks-at


### `#target=` {#target_equals}

```ruby
camera3d.target = new_value
```



Set field `target` of `struct Camera3D` to `new_value`

Camera target it looks-at


### `#up`

```ruby
camera3d.up
```



Get field `up` of `struct Camera3D`

Camera up vector (rotation over its axis)


### `#up=` {#up_equals}

```ruby
camera3d.up = new_value
```



Set field `up` of `struct Camera3D` to `new_value`

Camera up vector (rotation over its axis)


### `#update`

```ruby
camera3d.update(mode)
```



Alternative to [`UpdateCamera(camera, mode)`](/functions/raylib/rcore.html#updatecamera)

Update camera position for selected mode


### `#update_pro`

```ruby
camera3d.update_pro(movement, rotation, zoom)
```



Alternative to [`UpdateCameraPro(camera, movement, rotation, zoom)`](/functions/raylib/rcore.html#updatecamerapro)

Update camera movement/rotation


### `#world_to_screen`

```ruby
camera3d.world_to_screen(position)
```



Alternative to [`GetWorldToScreen(position, camera)`](/functions/raylib/rcore.html#getworldtoscreen)

Get screen space position for a 3d world space position


### `#world_to_screen_ex`

```ruby
camera3d.world_to_screen_ex(position, width, height)
```



Alternative to [`GetWorldToScreenEx(position, camera, width, height)`](/functions/raylib/rcore.html#getworldtoscreenex)

Get sized screen space position for a 3d world space position

