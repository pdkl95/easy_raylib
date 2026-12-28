# raymath Functions

## Vector2

### `Vector2Zero`

<div class="lang_hdr">

```ruby
Raylib.Vector2Zero()
```

```c
Vector2 Vector2Zero();
```

</div>



Vector with components value 0.0f


### `Vector2One`

<div class="lang_hdr">

```ruby
Raylib.Vector2One()
```

```c
Vector2 Vector2One();
```

</div>



Vector with components value 1.0f


### `Vector2Add`

<div class="lang_hdr">

```ruby
Raylib.Vector2Add(v1, v2)
```

```c
Vector2 Vector2Add(Vector2 v1, Vector2 v2);
```

</div>



Add two vectors (v1 + v2)


### `Vector2AddValue`

<div class="lang_hdr">

```ruby
Raylib.Vector2AddValue(v, add)
```

```c
Vector2 Vector2AddValue(Vector2 v, float add);
```

</div>



Add vector and float value


### `Vector2Subtract`

<div class="lang_hdr">

```ruby
Raylib.Vector2Subtract(v1, v2)
```

```c
Vector2 Vector2Subtract(Vector2 v1, Vector2 v2);
```

</div>



Subtract two vectors (v1 - v2)


### `Vector2SubtractValue`

<div class="lang_hdr">

```ruby
Raylib.Vector2SubtractValue(v, sub)
```

```c
Vector2 Vector2SubtractValue(Vector2 v, float sub);
```

</div>



Subtract vector by float value


### `Vector2Length`

<div class="lang_hdr">

```ruby
Raylib.Vector2Length(v)
```

```c
float Vector2Length(Vector2 v);
```

</div>



Calculate vector length


### `Vector2LengthSqr`

<div class="lang_hdr">

```ruby
Raylib.Vector2LengthSqr(v)
```

```c
float Vector2LengthSqr(Vector2 v);
```

</div>



Calculate vector square length


### `Vector2DotProduct`

<div class="lang_hdr">

```ruby
Raylib.Vector2DotProduct(v1, v2)
```

```c
float Vector2DotProduct(Vector2 v1, Vector2 v2);
```

</div>



Calculate two vectors dot product


### `Vector2CrossProduct`

<div class="lang_hdr">

```ruby
Raylib.Vector2CrossProduct(v1, v2)
```

```c
float Vector2CrossProduct(Vector2 v1, Vector2 v2);
```

</div>



Calculate two vectors cross product


### `Vector2Distance`

<div class="lang_hdr">

```ruby
Raylib.Vector2Distance(v1, v2)
```

```c
float Vector2Distance(Vector2 v1, Vector2 v2);
```

</div>



Calculate distance between two vectors


### `Vector2DistanceSqr`

<div class="lang_hdr">

```ruby
Raylib.Vector2DistanceSqr(v1, v2)
```

```c
float Vector2DistanceSqr(Vector2 v1, Vector2 v2);
```

</div>



Calculate square distance between two vectors


### `Vector2Angle`

<div class="lang_hdr">

```ruby
Raylib.Vector2Angle(v1, v2)
```

```c
float Vector2Angle(Vector2 v1, Vector2 v2);
```

</div>



Calculate the signed angle from v1 to v2, relative to the origin (0, 0)<br>NOTE: Coordinate system convention: positive X right, positive Y downpositive angles appear clockwise, and negative angles appear counterclockwise


### `Vector2LineAngle`

<div class="lang_hdr">

```ruby
Raylib.Vector2LineAngle(start, end)
```

```c
float Vector2LineAngle(Vector2 start, Vector2 end);
```

</div>



Calculate angle defined by a two vectors line<br>NOTE: Parameters need to be normalized\n\nCurrent implementation should be aligned with glm::angle


### `Vector2Scale`

<div class="lang_hdr">

```ruby
Raylib.Vector2Scale(v, scale)
```

```c
Vector2 Vector2Scale(Vector2 v, float scale);
```

</div>



Scale vector (multiply by value)


### `Vector2Multiply`

<div class="lang_hdr">

```ruby
Raylib.Vector2Multiply(v1, v2)
```

```c
Vector2 Vector2Multiply(Vector2 v1, Vector2 v2);
```

</div>



Multiply vector by vector


### `Vector2Negate`

<div class="lang_hdr">

```ruby
Raylib.Vector2Negate(v)
```

```c
Vector2 Vector2Negate(Vector2 v);
```

</div>



Negate vector


### `Vector2Divide`

<div class="lang_hdr">

```ruby
Raylib.Vector2Divide(v1, v2)
```

```c
Vector2 Vector2Divide(Vector2 v1, Vector2 v2);
```

</div>



Divide vector by vector


### `Vector2Normalize`

<div class="lang_hdr">

```ruby
Raylib.Vector2Normalize(v)
```

```c
Vector2 Vector2Normalize(Vector2 v);
```

</div>



Normalize provided vector


### `Vector2Transform`

<div class="lang_hdr">

```ruby
Raylib.Vector2Transform(v, mat)
```

```c
Vector2 Vector2Transform(Vector2 v, Matrix mat);
```

</div>



Transforms a Vector2 by a given Matrix


### `Vector2Lerp`

<div class="lang_hdr">

```ruby
Raylib.Vector2Lerp(v1, v2, amount)
```

```c
Vector2 Vector2Lerp(Vector2 v1, Vector2 v2, float amount);
```

</div>



Calculate linear interpolation between two vectors


### `Vector2Reflect`

<div class="lang_hdr">

```ruby
Raylib.Vector2Reflect(v, normal)
```

```c
Vector2 Vector2Reflect(Vector2 v, Vector2 normal);
```

</div>



Calculate reflected vector to normal


### `Vector2Min`

<div class="lang_hdr">

```ruby
Raylib.Vector2Min(v1, v2)
```

```c
Vector2 Vector2Min(Vector2 v1, Vector2 v2);
```

</div>



Get min value for each pair of components


### `Vector2Max`

<div class="lang_hdr">

```ruby
Raylib.Vector2Max(v1, v2)
```

```c
Vector2 Vector2Max(Vector2 v1, Vector2 v2);
```

</div>



Get max value for each pair of components


### `Vector2Rotate`

<div class="lang_hdr">

```ruby
Raylib.Vector2Rotate(v, angle)
```

```c
Vector2 Vector2Rotate(Vector2 v, float angle);
```

</div>



Rotate vector by angle


### `Vector2MoveTowards`

<div class="lang_hdr">

```ruby
Raylib.Vector2MoveTowards(v, target, maxDistance)
```

```c
Vector2 Vector2MoveTowards(Vector2 v, Vector2 target, float maxDistance);
```

</div>



Move Vector towards target


### `Vector2Invert`

<div class="lang_hdr">

```ruby
Raylib.Vector2Invert(v)
```

```c
Vector2 Vector2Invert(Vector2 v);
```

</div>



Invert the given vector


### `Vector2Clamp`

<div class="lang_hdr">

```ruby
Raylib.Vector2Clamp(v, min, max)
```

```c
Vector2 Vector2Clamp(Vector2 v, Vector2 min, Vector2 max);
```

</div>



Clamp the components of the vector between min and max values specified by the given vectors


### `Vector2ClampValue`

<div class="lang_hdr">

```ruby
Raylib.Vector2ClampValue(v, min, max)
```

```c
Vector2 Vector2ClampValue(Vector2 v, float min, float max);
```

</div>



Clamp the magnitude of the vector between two min and max values


### `Vector2Equals`

<div class="lang_hdr">

```ruby
Raylib.Vector2Equals(p, q)
```

```c
int Vector2Equals(Vector2 p, Vector2 q);
```

</div>



Check whether two given vectors are almost equal


### `Vector2Refract`

<div class="lang_hdr">

```ruby
Raylib.Vector2Refract(v, n, r)
```

```c
Vector2 Vector2Refract(Vector2 v, Vector2 n, float r);
```

</div>



Compute the direction of a refracted ray<br>v: normalized direction of the incoming ray<br>n: normalized normal vector of the interface of two optical media<br>r: ratio of the refractive index of the medium from where the ray comes to the refractive index of the medium on the other side of the surface


### `Vector2Project`

<div class="lang_hdr">

```ruby
Raylib.Vector2Project(v1, v2)
```

```c
Vector2 Vector2Project(Vector2 v1, Vector2 v2);
```

</div>



Calculate the projection of the vector v1 on to v2

