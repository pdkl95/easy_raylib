# raymath Functions

## Vector4

### `Vector4Zero`

<div class="lang_hdr">

```ruby
Raylib.Vector4Zero()
```

```c
Vector4 Vector4Zero();
```

</div>



Get vector zero


### `Vector4One`

<div class="lang_hdr">

```ruby
Raylib.Vector4One()
```

```c
Vector4 Vector4One();
```

</div>



Get vector one


### `Vector4Add`

<div class="lang_hdr">

```ruby
Raylib.Vector4Add(v1, v2)
```

```c
Vector4 Vector4Add(Vector4 v1, Vector4 v2);
```

</div>



Add two vectors


### `Vector4AddValue`

<div class="lang_hdr">

```ruby
Raylib.Vector4AddValue(v, add)
```

```c
Vector4 Vector4AddValue(Vector4 v, float add);
```

</div>



Add value to vector components


### `Vector4Subtract`

<div class="lang_hdr">

```ruby
Raylib.Vector4Subtract(v1, v2)
```

```c
Vector4 Vector4Subtract(Vector4 v1, Vector4 v2);
```

</div>



Substract vectors


### `Vector4SubtractValue`

<div class="lang_hdr">

```ruby
Raylib.Vector4SubtractValue(v, add)
```

```c
Vector4 Vector4SubtractValue(Vector4 v, float add);
```

</div>



Substract value from vector components


### `Vector4Length`

<div class="lang_hdr">

```ruby
Raylib.Vector4Length(v)
```

```c
float Vector4Length(Vector4 v);
```

</div>



Vector length


### `Vector4LengthSqr`

<div class="lang_hdr">

```ruby
Raylib.Vector4LengthSqr(v)
```

```c
float Vector4LengthSqr(Vector4 v);
```

</div>



Vector square length


### `Vector4DotProduct`

<div class="lang_hdr">

```ruby
Raylib.Vector4DotProduct(v1, v2)
```

```c
float Vector4DotProduct(Vector4 v1, Vector4 v2);
```

</div>



Vectors dot product


### `Vector4Distance`

<div class="lang_hdr">

```ruby
Raylib.Vector4Distance(v1, v2)
```

```c
float Vector4Distance(Vector4 v1, Vector4 v2);
```

</div>



Calculate distance between two vectors


### `Vector4DistanceSqr`

<div class="lang_hdr">

```ruby
Raylib.Vector4DistanceSqr(v1, v2)
```

```c
float Vector4DistanceSqr(Vector4 v1, Vector4 v2);
```

</div>



Calculate square distance between two vectors


### `Vector4Scale`

<div class="lang_hdr">

```ruby
Raylib.Vector4Scale(v, scale)
```

```c
Vector4 Vector4Scale(Vector4 v, float scale);
```

</div>



Scale vector components by value (multiply)


### `Vector4Multiply`

<div class="lang_hdr">

```ruby
Raylib.Vector4Multiply(v1, v2)
```

```c
Vector4 Vector4Multiply(Vector4 v1, Vector4 v2);
```

</div>



Multiply vector by vector


### `Vector4Negate`

<div class="lang_hdr">

```ruby
Raylib.Vector4Negate(v)
```

```c
Vector4 Vector4Negate(Vector4 v);
```

</div>



Negate vector


### `Vector4Divide`

<div class="lang_hdr">

```ruby
Raylib.Vector4Divide(v1, v2)
```

```c
Vector4 Vector4Divide(Vector4 v1, Vector4 v2);
```

</div>



Divide vector by vector


### `Vector4Normalize`

<div class="lang_hdr">

```ruby
Raylib.Vector4Normalize(v)
```

```c
Vector4 Vector4Normalize(Vector4 v);
```

</div>



Normalize provided vector


### `Vector4Min`

<div class="lang_hdr">

```ruby
Raylib.Vector4Min(v1, v2)
```

```c
Vector4 Vector4Min(Vector4 v1, Vector4 v2);
```

</div>



Get min value for each pair of components


### `Vector4Max`

<div class="lang_hdr">

```ruby
Raylib.Vector4Max(v1, v2)
```

```c
Vector4 Vector4Max(Vector4 v1, Vector4 v2);
```

</div>



Get max value for each pair of components


### `Vector4Lerp`

<div class="lang_hdr">

```ruby
Raylib.Vector4Lerp(v1, v2, amount)
```

```c
Vector4 Vector4Lerp(Vector4 v1, Vector4 v2, float amount);
```

</div>



Calculate linear interpolation between two vectors


### `Vector4MoveTowards`

<div class="lang_hdr">

```ruby
Raylib.Vector4MoveTowards(v, target, maxDistance)
```

```c
Vector4 Vector4MoveTowards(Vector4 v, Vector4 target, float maxDistance);
```

</div>



Move Vector towards target


### `Vector4Invert`

<div class="lang_hdr">

```ruby
Raylib.Vector4Invert(v)
```

```c
Vector4 Vector4Invert(Vector4 v);
```

</div>



Invert the given vector


### `Vector4Equals`

<div class="lang_hdr">

```ruby
Raylib.Vector4Equals(p, q)
```

```c
int Vector4Equals(Vector4 p, Vector4 q);
```

</div>



Check whether two given vectors are almost equal

