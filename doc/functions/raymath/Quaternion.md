# raymath Functions

## Quaternion

### `QuaternionAdd`

<div class="lang_hdr">

```ruby
Raylib.QuaternionAdd(q1, q2)
```

```c
Quaternion QuaternionAdd(Quaternion q1, Quaternion q2);
```

</div>



Add two quaternions


### `QuaternionAddValue`

<div class="lang_hdr">

```ruby
Raylib.QuaternionAddValue(q, add)
```

```c
Quaternion QuaternionAddValue(Quaternion q, float add);
```

</div>



Add quaternion and float value


### `QuaternionSubtract`

<div class="lang_hdr">

```ruby
Raylib.QuaternionSubtract(q1, q2)
```

```c
Quaternion QuaternionSubtract(Quaternion q1, Quaternion q2);
```

</div>



Subtract two quaternions


### `QuaternionSubtractValue`

<div class="lang_hdr">

```ruby
Raylib.QuaternionSubtractValue(q, sub)
```

```c
Quaternion QuaternionSubtractValue(Quaternion q, float sub);
```

</div>



Subtract quaternion and float value


### `QuaternionIdentity`

<div class="lang_hdr">

```ruby
Raylib.QuaternionIdentity()
```

```c
Quaternion QuaternionIdentity();
```

</div>



Get identity quaternion


### `QuaternionLength`

<div class="lang_hdr">

```ruby
Raylib.QuaternionLength(q)
```

```c
float QuaternionLength(Quaternion q);
```

</div>



Computes the length of a quaternion


### `QuaternionNormalize`

<div class="lang_hdr">

```ruby
Raylib.QuaternionNormalize(q)
```

```c
Quaternion QuaternionNormalize(Quaternion q);
```

</div>



Normalize provided quaternion


### `QuaternionInvert`

<div class="lang_hdr">

```ruby
Raylib.QuaternionInvert(q)
```

```c
Quaternion QuaternionInvert(Quaternion q);
```

</div>



Invert provided quaternion


### `QuaternionMultiply`

<div class="lang_hdr">

```ruby
Raylib.QuaternionMultiply(q1, q2)
```

```c
Quaternion QuaternionMultiply(Quaternion q1, Quaternion q2);
```

</div>



Calculate two quaternion multiplication


### `QuaternionScale`

<div class="lang_hdr">

```ruby
Raylib.QuaternionScale(q, mul)
```

```c
Quaternion QuaternionScale(Quaternion q, float mul);
```

</div>



Scale quaternion by float value


### `QuaternionDivide`

<div class="lang_hdr">

```ruby
Raylib.QuaternionDivide(q1, q2)
```

```c
Quaternion QuaternionDivide(Quaternion q1, Quaternion q2);
```

</div>



Divide two quaternions


### `QuaternionLerp`

<div class="lang_hdr">

```ruby
Raylib.QuaternionLerp(q1, q2, amount)
```

```c
Quaternion QuaternionLerp(Quaternion q1, Quaternion q2, float amount);
```

</div>



Calculate linear interpolation between two quaternions


### `QuaternionNlerp`

<div class="lang_hdr">

```ruby
Raylib.QuaternionNlerp(q1, q2, amount)
```

```c
Quaternion QuaternionNlerp(Quaternion q1, Quaternion q2, float amount);
```

</div>



Calculate slerp-optimized interpolation between two quaternions


### `QuaternionSlerp`

<div class="lang_hdr">

```ruby
Raylib.QuaternionSlerp(q1, q2, amount)
```

```c
Quaternion QuaternionSlerp(Quaternion q1, Quaternion q2, float amount);
```

</div>



Calculates spherical linear interpolation between two quaternions


### `QuaternionCubicHermiteSpline`

<div class="lang_hdr">

```ruby
Raylib.QuaternionCubicHermiteSpline(q1, outTangent1, q2, inTangent2, t)
```

```c
Quaternion QuaternionCubicHermiteSpline(Quaternion q1, Quaternion outTangent1, Quaternion q2, Quaternion inTangent2, float t);
```

</div>



Calculate quaternion cubic spline interpolation using Cubic Hermite Spline algorithm as described in the GLTF 2.0 specification: https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#interpolation-cubic


### `QuaternionFromVector3ToVector3`

<div class="lang_hdr">

```ruby
Raylib.QuaternionFromVector3ToVector3(from, to)
```

```c
Quaternion QuaternionFromVector3ToVector3(Vector3 from, Vector3 to);
```

</div>



Calculate quaternion based on the rotation from one vector to another


### `QuaternionFromMatrix`

<div class="lang_hdr">

```ruby
Raylib.QuaternionFromMatrix(mat)
```

```c
Quaternion QuaternionFromMatrix(Matrix mat);
```

</div>



Get a quaternion for a given rotation matrix


### `QuaternionToMatrix`

<div class="lang_hdr">

```ruby
Raylib.QuaternionToMatrix(q)
```

```c
Matrix QuaternionToMatrix(Quaternion q);
```

</div>



Get a matrix for a given quaternion


### `QuaternionFromAxisAngle`

<div class="lang_hdr">

```ruby
Raylib.QuaternionFromAxisAngle(axis, angle)
```

```c
Quaternion QuaternionFromAxisAngle(Vector3 axis, float angle);
```

</div>



Get rotation quaternion for an angle and axis<br>NOTE: Angle must be provided in radians


### `QuaternionToAxisAngle`

<div class="lang_hdr">

```ruby
Raylib.QuaternionToAxisAngle(q, outAxis, outAngle)
```

```c
void QuaternionToAxisAngle(Quaternion q, Vector3 * outAxis, float * outAngle);
```

</div>

- `angle` should be a [MutableFloat](/the_pass_by_reference_problem.md#mutablefloat)

Get the rotation angle and axis for a given quaternion


### `QuaternionFromEuler`

<div class="lang_hdr">

```ruby
Raylib.QuaternionFromEuler(pitch, yaw, roll)
```

```c
Quaternion QuaternionFromEuler(float pitch, float yaw, float roll);
```

</div>



Get the quaternion equivalent to Euler angles<br>NOTE: Rotation order is ZYX


### `QuaternionToEuler`

<div class="lang_hdr">

```ruby
Raylib.QuaternionToEuler(q)
```

```c
Vector3 QuaternionToEuler(Quaternion q);
```

</div>



Get the Euler angles equivalent to quaternion (roll, pitch, yaw)<br>NOTE: Angles are returned in a Vector3 struct in radians


### `QuaternionTransform`

<div class="lang_hdr">

```ruby
Raylib.QuaternionTransform(q, mat)
```

```c
Quaternion QuaternionTransform(Quaternion q, Matrix mat);
```

</div>



Transform a quaternion given a transformation matrix


### `QuaternionEquals`

<div class="lang_hdr">

```ruby
Raylib.QuaternionEquals(p, q)
```

```c
int QuaternionEquals(Quaternion p, Quaternion q);
```

</div>



Check whether two given quaternions are almost equal

