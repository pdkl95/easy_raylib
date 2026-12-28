# raymath Functions

## Matrix

### `MatrixDeterminant`

<div class="lang_hdr">

```ruby
Raylib.MatrixDeterminant(mat)
```

```c
float MatrixDeterminant(Matrix mat);
```

</div>



Compute matrix determinant


### `MatrixTrace`

<div class="lang_hdr">

```ruby
Raylib.MatrixTrace(mat)
```

```c
float MatrixTrace(Matrix mat);
```

</div>



Get the trace of the matrix (sum of the values along the diagonal)


### `MatrixTranspose`

<div class="lang_hdr">

```ruby
Raylib.MatrixTranspose(mat)
```

```c
Matrix MatrixTranspose(Matrix mat);
```

</div>



Transposes provided matrix


### `MatrixInvert`

<div class="lang_hdr">

```ruby
Raylib.MatrixInvert(mat)
```

```c
Matrix MatrixInvert(Matrix mat);
```

</div>



Invert provided matrix


### `MatrixIdentity`

<div class="lang_hdr">

```ruby
Raylib.MatrixIdentity()
```

```c
Matrix MatrixIdentity();
```

</div>



Get identity matrix


### `MatrixAdd`

<div class="lang_hdr">

```ruby
Raylib.MatrixAdd(left, right)
```

```c
Matrix MatrixAdd(Matrix left, Matrix right);
```

</div>



Add two matrices


### `MatrixSubtract`

<div class="lang_hdr">

```ruby
Raylib.MatrixSubtract(left, right)
```

```c
Matrix MatrixSubtract(Matrix left, Matrix right);
```

</div>



Subtract two matrices (left - right)


### `MatrixMultiply`

<div class="lang_hdr">

```ruby
Raylib.MatrixMultiply(left, right)
```

```c
Matrix MatrixMultiply(Matrix left, Matrix right);
```

</div>



Get two matrix multiplication<br>NOTE: When multiplying matrices... the order matters!


### `MatrixMultiplyValue`

<div class="lang_hdr">

```ruby
Raylib.MatrixMultiplyValue(left, value)
```

```c
Matrix MatrixMultiplyValue(Matrix left, float value);
```

</div>



Multiply matrix components by value


### `MatrixTranslate`

<div class="lang_hdr">

```ruby
Raylib.MatrixTranslate(x, y, z)
```

```c
Matrix MatrixTranslate(float x, float y, float z);
```

</div>



Get translation matrix


### `MatrixRotate`

<div class="lang_hdr">

```ruby
Raylib.MatrixRotate(axis, angle)
```

```c
Matrix MatrixRotate(Vector3 axis, float angle);
```

</div>



Create rotation matrix from axis and angle<br>NOTE: Angle should be provided in radians


### `MatrixRotateX`

<div class="lang_hdr">

```ruby
Raylib.MatrixRotateX(angle)
```

```c
Matrix MatrixRotateX(float angle);
```

</div>



Get x-rotation matrix<br>NOTE: Angle must be provided in radians


### `MatrixRotateY`

<div class="lang_hdr">

```ruby
Raylib.MatrixRotateY(angle)
```

```c
Matrix MatrixRotateY(float angle);
```

</div>



Get y-rotation matrix<br>NOTE: Angle must be provided in radians


### `MatrixRotateZ`

<div class="lang_hdr">

```ruby
Raylib.MatrixRotateZ(angle)
```

```c
Matrix MatrixRotateZ(float angle);
```

</div>



Get z-rotation matrix<br>NOTE: Angle must be provided in radians


### `MatrixRotateXYZ`

<div class="lang_hdr">

```ruby
Raylib.MatrixRotateXYZ(angle)
```

```c
Matrix MatrixRotateXYZ(Vector3 angle);
```

</div>



Get xyz-rotation matrix<br>NOTE: Angle must be provided in radians


### `MatrixRotateZYX`

<div class="lang_hdr">

```ruby
Raylib.MatrixRotateZYX(angle)
```

```c
Matrix MatrixRotateZYX(Vector3 angle);
```

</div>



Get zyx-rotation matrix<br>NOTE: Angle must be provided in radians


### `MatrixScale`

<div class="lang_hdr">

```ruby
Raylib.MatrixScale(x, y, z)
```

```c
Matrix MatrixScale(float x, float y, float z);
```

</div>



Get scaling matrix


### `MatrixFrustum`

<div class="lang_hdr">

```ruby
Raylib.MatrixFrustum(left, right, bottom, top, nearPlane, farPlane)
```

```c
Matrix MatrixFrustum(double left, double right, double bottom, double top, double nearPlane, double farPlane);
```

</div>



Get perspective projection matrix


### `MatrixPerspective`

<div class="lang_hdr">

```ruby
Raylib.MatrixPerspective(fovY, aspect, nearPlane, farPlane)
```

```c
Matrix MatrixPerspective(double fovY, double aspect, double nearPlane, double farPlane);
```

</div>



Get perspective projection matrix<br>NOTE: Fovy angle must be provided in radians


### `MatrixOrtho`

<div class="lang_hdr">

```ruby
Raylib.MatrixOrtho(left, right, bottom, top, nearPlane, farPlane)
```

```c
Matrix MatrixOrtho(double left, double right, double bottom, double top, double nearPlane, double farPlane);
```

</div>



Get orthographic projection matrix


### `MatrixLookAt`

<div class="lang_hdr">

```ruby
Raylib.MatrixLookAt(eye, target, up)
```

```c
Matrix MatrixLookAt(Vector3 eye, Vector3 target, Vector3 up);
```

</div>



Get camera look-at matrix (view matrix)


### `MatrixToFloatV`

<div class="lang_hdr">

```ruby
Raylib.MatrixToFloatV(mat)
```

```c
float16 MatrixToFloatV(Matrix mat);
```

</div>



Get float array of matrix data


### `MatrixCompose`

<div class="lang_hdr">

```ruby
Raylib.MatrixCompose(translation, rotation, scale)
```

```c
Matrix MatrixCompose(Vector3 translation, Quaternion rotation, Vector3 scale);
```

</div>



Compose a transformation matrix from rotational, translational and scaling components


### `MatrixDecompose`

<div class="lang_hdr">

```ruby
Raylib.MatrixDecompose(mat, translation, rotation, scale)
```

```c
void MatrixDecompose(Matrix mat, Vector3 * translation, Quaternion * rotation, Vector3 * scale);
```

</div>



Decompose a transformation matrix into its rotational, translational and scaling components and remove shear<br>TODO: WARNING: Following raymath convention and make the function self-contained


### `MatrixEquals`

<div class="lang_hdr">

```ruby
Raylib.MatrixEquals(p, q)
```

```c
bool MatrixEquals(Matrix p, Matrix q);
```

</div>





