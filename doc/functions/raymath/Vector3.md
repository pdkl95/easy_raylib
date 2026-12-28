# raymath Functions

## Vector3

### `Vector3Zero`

<div class="lang_hdr">

```ruby
Raylib.Vector3Zero()
```

```c
Vector3 Vector3Zero();
```

</div>



Vector with components value 0.0f


### `Vector3One`

<div class="lang_hdr">

```ruby
Raylib.Vector3One()
```

```c
Vector3 Vector3One();
```

</div>



Vector with components value 1.0f


### `Vector3Add`

<div class="lang_hdr">

```ruby
Raylib.Vector3Add(v1, v2)
```

```c
Vector3 Vector3Add(Vector3 v1, Vector3 v2);
```

</div>



Add two vectors


### `Vector3AddValue`

<div class="lang_hdr">

```ruby
Raylib.Vector3AddValue(v, add)
```

```c
Vector3 Vector3AddValue(Vector3 v, float add);
```

</div>



Add vector and float value


### `Vector3Subtract`

<div class="lang_hdr">

```ruby
Raylib.Vector3Subtract(v1, v2)
```

```c
Vector3 Vector3Subtract(Vector3 v1, Vector3 v2);
```

</div>



Subtract two vectors


### `Vector3SubtractValue`

<div class="lang_hdr">

```ruby
Raylib.Vector3SubtractValue(v, sub)
```

```c
Vector3 Vector3SubtractValue(Vector3 v, float sub);
```

</div>



Subtract vector by float value


### `Vector3Scale`

<div class="lang_hdr">

```ruby
Raylib.Vector3Scale(v, scalar)
```

```c
Vector3 Vector3Scale(Vector3 v, float scalar);
```

</div>



Multiply vector by scalar


### `Vector3Multiply`

<div class="lang_hdr">

```ruby
Raylib.Vector3Multiply(v1, v2)
```

```c
Vector3 Vector3Multiply(Vector3 v1, Vector3 v2);
```

</div>



Multiply vector by vector


### `Vector3CrossProduct`

<div class="lang_hdr">

```ruby
Raylib.Vector3CrossProduct(v1, v2)
```

```c
Vector3 Vector3CrossProduct(Vector3 v1, Vector3 v2);
```

</div>



Calculate two vectors cross product


### `Vector3Perpendicular`

<div class="lang_hdr">

```ruby
Raylib.Vector3Perpendicular(v)
```

```c
Vector3 Vector3Perpendicular(Vector3 v);
```

</div>



Calculate one vector perpendicular vector


### `Vector3Length`

<div class="lang_hdr">

```ruby
Raylib.Vector3Length(v)
```

```c
float Vector3Length(const Vector3 v);
```

</div>



Calculate vector length


### `Vector3LengthSqr`

<div class="lang_hdr">

```ruby
Raylib.Vector3LengthSqr(v)
```

```c
float Vector3LengthSqr(const Vector3 v);
```

</div>



Calculate vector square length


### `Vector3DotProduct`

<div class="lang_hdr">

```ruby
Raylib.Vector3DotProduct(v1, v2)
```

```c
float Vector3DotProduct(Vector3 v1, Vector3 v2);
```

</div>



Calculate two vectors dot product


### `Vector3Distance`

<div class="lang_hdr">

```ruby
Raylib.Vector3Distance(v1, v2)
```

```c
float Vector3Distance(Vector3 v1, Vector3 v2);
```

</div>



Calculate distance between two vectors


### `Vector3DistanceSqr`

<div class="lang_hdr">

```ruby
Raylib.Vector3DistanceSqr(v1, v2)
```

```c
float Vector3DistanceSqr(Vector3 v1, Vector3 v2);
```

</div>



Calculate square distance between two vectors


### `Vector3Angle`

<div class="lang_hdr">

```ruby
Raylib.Vector3Angle(v1, v2)
```

```c
float Vector3Angle(Vector3 v1, Vector3 v2);
```

</div>



Calculate angle between two vectors


### `Vector3Negate`

<div class="lang_hdr">

```ruby
Raylib.Vector3Negate(v)
```

```c
Vector3 Vector3Negate(Vector3 v);
```

</div>



Negate provided vector (invert direction)


### `Vector3Divide`

<div class="lang_hdr">

```ruby
Raylib.Vector3Divide(v1, v2)
```

```c
Vector3 Vector3Divide(Vector3 v1, Vector3 v2);
```

</div>



Divide vector by vector


### `Vector3Normalize`

<div class="lang_hdr">

```ruby
Raylib.Vector3Normalize(v)
```

```c
Vector3 Vector3Normalize(Vector3 v);
```

</div>



Normalize provided vector


### `Vector3Project`

<div class="lang_hdr">

```ruby
Raylib.Vector3Project(v1, v2)
```

```c
Vector3 Vector3Project(Vector3 v1, Vector3 v2);
```

</div>



Calculate the projection of the vector v1 on to v2


### `Vector3Reject`

<div class="lang_hdr">

```ruby
Raylib.Vector3Reject(v1, v2)
```

```c
Vector3 Vector3Reject(Vector3 v1, Vector3 v2);
```

</div>



Calculate the rejection of the vector v1 on to v2


### `Vector3OrthoNormalize`

<div class="lang_hdr">

```ruby
Raylib.Vector3OrthoNormalize(v1, v2)
```

```c
void Vector3OrthoNormalize(Vector3 * v1, Vector3 * v2);
```

</div>



Orthonormalize provided vectors<br>Makes vectors normalized and orthogonal to each other<br>Gram-Schmidt function implementation


### `Vector3Transform`

<div class="lang_hdr">

```ruby
Raylib.Vector3Transform(v, mat)
```

```c
Vector3 Vector3Transform(Vector3 v, Matrix mat);
```

</div>



Transforms a Vector3 by a given Matrix


### `Vector3RotateByQuaternion`

<div class="lang_hdr">

```ruby
Raylib.Vector3RotateByQuaternion(v, q)
```

```c
Vector3 Vector3RotateByQuaternion(Vector3 v, Quaternion q);
```

</div>



Transform a vector by quaternion rotation


### `Vector3RotateByAxisAngle`

<div class="lang_hdr">

```ruby
Raylib.Vector3RotateByAxisAngle(v, axis, angle)
```

```c
Vector3 Vector3RotateByAxisAngle(Vector3 v, Vector3 axis, float angle);
```

</div>



Rotates a vector around an axis


### `Vector3MoveTowards`

<div class="lang_hdr">

```ruby
Raylib.Vector3MoveTowards(v, target, maxDistance)
```

```c
Vector3 Vector3MoveTowards(Vector3 v, Vector3 target, float maxDistance);
```

</div>



Move Vector towards target


### `Vector3Lerp`

<div class="lang_hdr">

```ruby
Raylib.Vector3Lerp(v1, v2, amount)
```

```c
Vector3 Vector3Lerp(Vector3 v1, Vector3 v2, float amount);
```

</div>



Calculate linear interpolation between two vectors


### `Vector3CubicHermite`

<div class="lang_hdr">

```ruby
Raylib.Vector3CubicHermite(v1, tangent1, v2, tangent2, amount)
```

```c
Vector3 Vector3CubicHermite(Vector3 v1, Vector3 tangent1, Vector3 v2, Vector3 tangent2, float amount);
```

</div>



Calculate cubic hermite interpolation between two vectors and their tangents as described in the GLTF 2.0 specification: https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#interpolation-cubic


### `Vector3Reflect`

<div class="lang_hdr">

```ruby
Raylib.Vector3Reflect(v, normal)
```

```c
Vector3 Vector3Reflect(Vector3 v, Vector3 normal);
```

</div>



Calculate reflected vector to normal


### `Vector3Min`

<div class="lang_hdr">

```ruby
Raylib.Vector3Min(v1, v2)
```

```c
Vector3 Vector3Min(Vector3 v1, Vector3 v2);
```

</div>



Get min value for each pair of components


### `Vector3Max`

<div class="lang_hdr">

```ruby
Raylib.Vector3Max(v1, v2)
```

```c
Vector3 Vector3Max(Vector3 v1, Vector3 v2);
```

</div>



Get max value for each pair of components


### `Vector3Barycenter`

<div class="lang_hdr">

```ruby
Raylib.Vector3Barycenter(p, a, b, c)
```

```c
Vector3 Vector3Barycenter(Vector3 p, Vector3 a, Vector3 b, Vector3 c);
```

</div>



Compute barycenter coordinates (u, v, w) for point p with respect to triangle (a, b, c)<br>NOTE: Assumes P is on the plane of the triangle


### `Vector3Unproject`

<div class="lang_hdr">

```ruby
Raylib.Vector3Unproject(source, projection, view)
```

```c
Vector3 Vector3Unproject(Vector3 source, Matrix projection, Matrix view);
```

</div>



Projects a Vector3 from screen space into object space<br>NOTE: Self-contained function, no other raymath functions are called


### `Vector3ToFloatV`

<div class="lang_hdr">

```ruby
Raylib.Vector3ToFloatV(v)
```

```c
float3 Vector3ToFloatV(Vector3 v);
```

</div>



Get Vector3 as float array


### `Vector3Invert`

<div class="lang_hdr">

```ruby
Raylib.Vector3Invert(v)
```

```c
Vector3 Vector3Invert(Vector3 v);
```

</div>



Invert the given vector


### `Vector3Clamp`

<div class="lang_hdr">

```ruby
Raylib.Vector3Clamp(v, min, max)
```

```c
Vector3 Vector3Clamp(Vector3 v, Vector3 min, Vector3 max);
```

</div>



Clamp the components of the vector between min and max values specified by the given vectors


### `Vector3ClampValue`

<div class="lang_hdr">

```ruby
Raylib.Vector3ClampValue(v, min, max)
```

```c
Vector3 Vector3ClampValue(Vector3 v, float min, float max);
```

</div>



Clamp the magnitude of the vector between two values


### `Vector3Equals`

<div class="lang_hdr">

```ruby
Raylib.Vector3Equals(p, q)
```

```c
int Vector3Equals(Vector3 p, Vector3 q);
```

</div>



Check whether two given vectors are almost equal


### `Vector3Refract`

<div class="lang_hdr">

```ruby
Raylib.Vector3Refract(v, n, r)
```

```c
Vector3 Vector3Refract(Vector3 v, Vector3 n, float r);
```

</div>



Compute the direction of a refracted ray<br>v: normalized direction of the incoming ray<br>n: normalized normal vector of the interface of two optical media<br>r: ratio of the refractive index of the medium from where the ray comes to the refractive index of the medium on the other side of the surface

