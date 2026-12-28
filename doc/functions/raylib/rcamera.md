# raylib Functions

## rcamera

### `GetCameraForward`

<div class="lang_hdr">

```ruby
Raylib.GetCameraForward(camera)
```

```c
Vector3 GetCameraForward(Camera * camera);
```

</div>



Returns the cameras forward vector (normalized)


### `GetCameraUp`

<div class="lang_hdr">

```ruby
Raylib.GetCameraUp(camera)
```

```c
Vector3 GetCameraUp(Camera * camera);
```

</div>



Returns the normalized cameras up vector<br>Note: The up vector might not be perpendicular to the forward vector


### `GetCameraRight`

<div class="lang_hdr">

```ruby
Raylib.GetCameraRight(camera)
```

```c
Vector3 GetCameraRight(Camera * camera);
```

</div>



Returns the cameras right vector (normalized)


### `CameraMoveForward`

<div class="lang_hdr">

```ruby
Raylib.CameraMoveForward(camera, distance, moveInWorldPlane)
```

```c
void CameraMoveForward(Camera * camera, float distance, bool moveInWorldPlane);
```

</div>



Moves the camera in its forward direction


### `CameraMoveUp`

<div class="lang_hdr">

```ruby
Raylib.CameraMoveUp(camera, distance)
```

```c
void CameraMoveUp(Camera * camera, float distance);
```

</div>



Moves the camera in its up direction


### `CameraMoveRight`

<div class="lang_hdr">

```ruby
Raylib.CameraMoveRight(camera, distance, moveInWorldPlane)
```

```c
void CameraMoveRight(Camera * camera, float distance, bool moveInWorldPlane);
```

</div>



Moves the camera target in its current right direction


### `CameraMoveToTarget`

<div class="lang_hdr">

```ruby
Raylib.CameraMoveToTarget(camera, delta)
```

```c
void CameraMoveToTarget(Camera * camera, float delta);
```

</div>



Moves the camera position closer/farther to/from the camera target


### `CameraYaw`

<div class="lang_hdr">

```ruby
Raylib.CameraYaw(camera, angle, rotateAroundTarget)
```

```c
void CameraYaw(Camera * camera, float angle, bool rotateAroundTarget);
```

</div>



Rotates the camera around its up vector<br>Yaw is "looking left and right"<br>If rotateAroundTarget is false, the camera rotates around its position<br>Note: angle must be provided in radians


### `CameraPitch`

<div class="lang_hdr">

```ruby
Raylib.CameraPitch(camera, angle, lockView, rotateAroundTarget, rotateUp)
```

```c
void CameraPitch(Camera * camera, float angle, bool lockView, bool rotateAroundTarget, bool rotateUp);
```

</div>



Rotates the camera around its right vector, pitch is "looking up and down"<br> - lockView prevents camera overrotation (aka "somersaults")<br> - rotateAroundTarget defines if rotation is around target or around its position<br> - rotateUp rotates the up direction as well (typically only useful in CAMERA_FREE)<br>NOTE: [angle] must be provided in radians


### `CameraRoll`

<div class="lang_hdr">

```ruby
Raylib.CameraRoll(camera, angle)
```

```c
void CameraRoll(Camera * camera, float angle);
```

</div>



Rotates the camera around its forward vector<br>Roll is "turning your head sideways to the left or right"<br>Note: angle must be provided in radians


### `GetCameraViewMatrix`

<div class="lang_hdr">

```ruby
Raylib.GetCameraViewMatrix(camera)
```

```c
Matrix GetCameraViewMatrix(Camera * camera);
```

</div>



Returns the camera view matrix


### `GetCameraProjectionMatrix`

<div class="lang_hdr">

```ruby
Raylib.GetCameraProjectionMatrix(camera, aspect)
```

```c
Matrix GetCameraProjectionMatrix(Camera * camera, float aspect);
```

</div>



Returns the camera projection matrix

