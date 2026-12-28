# Vector2 (raymath)

### Class Method List

[`initialize_params`](#vector2initialize_params), [`one`](#vector2one), [`zero`](#vector2zero), [`new`](#vector2new)

### Instance Method List

[`*`](#op_star), [`+`](#op_plus), [`-`](#op_minus), [`/`](#op_slash), [`[]`](#op_bracket), [`[]=`](#op_bracket_equals), [`acos`](#acos), [`add`](#add), [`add!`](#add_bang), [`add_value`](#add_value), [`add_value!`](#add_value_bang), [`almost_equal?`](#almost_equal_qmark), [`angle`](#angle), [`asin`](#asin), [`atan`](#atan), [`bytesize`](#bytesize), [`clamp`](#clamp), [`clamp!`](#clamp_bang), [`copy`](#copy), [`cos`](#cos), [`cross_product`](#cross_product), [`degrees`](#degrees), [`distance`](#distance), [`distance_sqr`](#distance_sqr), [`divide`](#divide), [`divide!`](#divide_bang), [`dot_product`](#dot_product), [`hypot`](#hypot), [`invert`](#invert), [`invert!`](#invert_bang), [`length`](#length), [`length_sqr`](#length_sqr), [`lerp`](#lerp), [`lerp!`](#lerp_bang), [`line_angle`](#line_angle), [`max`](#max), [`midpoint`](#midpoint), [`min`](#min), [`move_towards`](#move_towards), [`move_towards!`](#move_towards_bang), [`multiply`](#multiply), [`multiply!`](#multiply_bang), [`negate`](#negate), [`negate!`](#negate_bang), [`normalize`](#normalize), [`normalize!`](#normalize_bang), [`project`](#project), [`project!`](#project_bang), [`radians`](#radians), [`reflect`](#reflect), [`reflect!`](#reflect_bang), [`refract`](#refract), [`refract!`](#refract_bang), [`rotate`](#rotate), [`rotate!`](#rotate_bang), [`rotateCCW90`](#rotateccw90), [`rotateCCW90!`](#rotateccw90_bang), [`rotateCW90`](#rotatecw90), [`rotateCW90!`](#rotatecw90_bang), [`rotate_around`](#rotate_around), [`rotate_around!`](#rotate_around_bang), [`scale`](#scale), [`scale!`](#scale_bang), [`set`](#set), [`sin`](#sin), [`subtract`](#subtract), [`subtract!`](#subtract_bang), [`subtract_value`](#subtract_value), [`subtract_value!`](#subtract_value_bang), [`tan`](#tan), [`to_a`](#to_a), [`transform`](#transform), [`transform!`](#transform_bang), [`x`](#x), [`x=`](#x_equals), [`y`](#y), [`y=`](#y_equals)

## Class Methods

### `Vector2.initialize_params`

```ruby
Vector2.initialize_params
```



Returns `[:x, :y]`


### `Vector2.one`

```ruby
Vector2.one
```



Alternative to [`Vector2One()`](/functions/raymath/Vector2.html#vector2one)

Vector with components value 1.0f


### `Vector2.zero`

```ruby
Vector2.zero
```



Alternative to [`Vector2Zero()`](/functions/raymath/Vector2.html#vector2zero)

Vector with components value 0.0f


### `Vector2.new`

```ruby
Vector2.new()
Vector2.new(x, y)
Vector2.new([x, y])
Vector2.new(x: Float, y: Float)
```



Create a new `Vector2`



## Instance Methods

### `#*` {#op_star}

```ruby
result = vector2 * other
```



Calls [`#multiply`](#multiply) when called with an object that `respond_to?` the methods `#x`, `#y`.

Calls [`#scale`](#scale) when called with a `Float`.


### `#+` {#op_plus}

```ruby
result = vector2 + other
```



Calls [`#add`](#add) when called with an object that `respond_to?` the methods `#x`, `#y`.

Calls [`#add_value`](#add_value) when called with a `Float`.


### `#-` {#op_minus}

```ruby
result = vector2 - other
```



Calls [`#subtract`](#subtract) when called with an object that `respond_to?` the methods `#x`, `#y`.

Calls [`#subtract_value`](#subtract_value) when called with a `Float`.


### `#/` {#op_slash}

```ruby
result = vector2 / other
```



Calls [`#divide`](#divide) when called with an object that `respond_to?` the methods `#x`, `#y`.

Calls [`#scale`](#scale) with the value `1.0 / other` when called with a `Float`.


### `#[]` {#op_bracket}

```ruby
vector2[index]
```



Get the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_).


### `#[]=` {#op_bracket_equals}

```ruby
vector2[index] = new_value
```



Set the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_) to `new_value`.


### `#acos`

```ruby
vector2.acos
```



Returns the inverse cosine of each component.


### `#add`

```ruby
vector2.add(other)
```



Alternative to [`Vector2Add(v1, v2)`](/functions/raymath/Vector2.html#vector2add)

Add two vectors (v1 + v2)


### `#add!` {#add_bang}

```ruby
vector2.add!(other)
```

- Modifies self

Alternative to [`Vector2Add(v1, v2)`](/functions/raymath/Vector2.html#vector2add)

Add two vectors (v1 + v2)


### `#add_value`

```ruby
vector2.add_value(other)
```



Alternative to [`Vector2AddValue(v, add)`](/functions/raymath/Vector2.html#vector2addvalue)

Add vector and float value


### `#add_value!` {#add_value_bang}

```ruby
vector2.add_value!(other)
```

- Modifies self

Alternative to [`Vector2AddValue(v, add)`](/functions/raymath/Vector2.html#vector2addvalue)

Add vector and float value


### `#almost_equal?` {#almost_equal_qmark}

```ruby
vector2.almost_equal?(other)
```



Alternative to [`Vector2Equals(p, q)`](/functions/raymath/Vector2.html#vector2equals)

Check whether two given vectors are almost equal


### `#angle`

```ruby
vector2.angle(other)
```



Alternative to [`Vector2Angle(v1, v2)`](/functions/raymath/Vector2.html#vector2angle)

Calculate the signed angle from v1 to v2, relative to the origin (0, 0)<br>NOTE: Coordinate system convention: positive X right, positive Y downpositive angles appear clockwise, and negative angles appear counterclockwise


### `#asin`

```ruby
vector2.asin
```



Returns the inverse sine of each component.


### `#atan`

```ruby
vector2.atan
```



Returns the inverse tangent of each component.


### `#bytesize`

```ruby
vector2.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#clamp`

```ruby
vector2.clamp(min, max)
```



If both `min` and `max` are `Float`, returns a copy of `self` with each component clamped between `min` and `max`.<br><br>Otherwise, expects both `min` and `max` to `respond_to?` `#x` and `#y`; then returns a copy of `self` with its magnitude clamped between the magnitude of `min` and `max`.


### `#clamp!` {#clamp_bang}

```ruby
vector2.clamp!(min, max)
```

- Modifies self

Same as [`clamp`](#clamp). but modifies `self`.


### `#copy`

```ruby
vector2.copy( other_object_with_Vector2_getters )
```



Calls `#x`, `#y` on the given object and writes the returned values to the corresponding attribute on self.


### `#cos`

```ruby
vector2.cos
```



Returns the cosine of each component.


### `#cross_product`

```ruby
vector2.cross_product(other)
```



Alternative to [`Vector2CrossProduct(v1, v2)`](/functions/raymath/Vector2.html#vector2crossproduct)

Calculate two vectors cross product

### `#cross`

```ruby
vector2.cross(other)
```



Alias for [`cross_product`](#cross_product)

### `#degrees`

```ruby
vector2.degrees
```



Returns each component converted from radians to degrees.


### `#distance`

```ruby
vector2.distance(other)
```



Alternative to [`Vector2Distance(v1, v2)`](/functions/raymath/Vector2.html#vector2distance)

Calculate distance between two vectors


### `#distance_sqr`

```ruby
vector2.distance_sqr(other)
```



Alternative to [`Vector2DistanceSqr(v1, v2)`](/functions/raymath/Vector2.html#vector2distancesqr)

Calculate square distance between two vectors


### `#divide`

```ruby
vector2.divide(other)
```



Alternative to [`Vector2Divide(v1, v2)`](/functions/raymath/Vector2.html#vector2divide)

Divide vector by vector


### `#divide!` {#divide_bang}

```ruby
vector2.divide!(other)
```

- Modifies self

Alternative to [`Vector2Divide(v1, v2)`](/functions/raymath/Vector2.html#vector2divide)

Divide vector by vector


### `#dot_product`

```ruby
vector2.dot_product(other)
```



Alternative to [`Vector2DotProduct(v1, v2)`](/functions/raymath/Vector2.html#vector2dotproduct)

Calculate two vectors dot product

### `#dot`

```ruby
vector2.dot(other)
```



Alias for [`dot_product`](#dot_product)

### `#hypot`

```ruby
vector2.hypot
```



Returns `Math.sqrt(x * x, y * y)`


### `#invert`

```ruby
vector2.invert
```



Alternative to [`Vector2Invert(v)`](/functions/raymath/Vector2.html#vector2invert)

Invert the given vector


### `#invert!` {#invert_bang}

```ruby
vector2.invert!
```

- Modifies self

Alternative to [`Vector2Invert(v)`](/functions/raymath/Vector2.html#vector2invert)

Invert the given vector


### `#length`

```ruby
vector2.length
```



Alternative to [`Vector2Length(v)`](/functions/raymath/Vector2.html#vector2length)

Calculate vector length


### `#length_sqr`

```ruby
vector2.length_sqr
```



Alternative to [`Vector2LengthSqr(v)`](/functions/raymath/Vector2.html#vector2lengthsqr)

Calculate vector square length


### `#lerp`

```ruby
vector2.lerp(other, amount)
```



Alternative to [`Vector2Lerp(v1, v2, amount)`](/functions/raymath/Vector2.html#vector2lerp)

Calculate linear interpolation between two vectors


### `#lerp!` {#lerp_bang}

```ruby
vector2.lerp!(other, amount)
```

- Modifies self

Alternative to [`Vector2Lerp(v1, v2, amount)`](/functions/raymath/Vector2.html#vector2lerp)

Calculate linear interpolation between two vectors


### `#line_angle`

```ruby
vector2.line_angle(end)
```



Alternative to [`Vector2LineAngle(start, end)`](/functions/raymath/Vector2.html#vector2lineangle)

Calculate angle defined by a two vectors line<br>NOTE: Parameters need to be normalized\n\nCurrent implementation should be aligned with glm::angle


### `#max`

```ruby
vector2.max(other)
```



Alternative to [`Vector2Max(v1, v2)`](/functions/raymath/Vector2.html#vector2max)

Get max value for each pair of components


### `#midpoint`

```ruby
vector2.midpoint(other)
```



Returns the midpoint (average) between `vector2` and `other`.


### `#min`

```ruby
vector2.min(other)
```



Alternative to [`Vector2Min(v1, v2)`](/functions/raymath/Vector2.html#vector2min)

Get min value for each pair of components


### `#move_towards`

```ruby
vector2.move_towards(target, maxDistance)
```



Alternative to [`Vector2MoveTowards(v, target, maxDistance)`](/functions/raymath/Vector2.html#vector2movetowards)

Move Vector towards target


### `#move_towards!` {#move_towards_bang}

```ruby
vector2.move_towards!(target, maxDistance)
```

- Modifies self

Alternative to [`Vector2MoveTowards(v, target, maxDistance)`](/functions/raymath/Vector2.html#vector2movetowards)

Move Vector towards target


### `#multiply`

```ruby
vector2.multiply(other)
```



Alternative to [`Vector2Multiply(v1, v2)`](/functions/raymath/Vector2.html#vector2multiply)

Multiply vector by vector


### `#multiply!` {#multiply_bang}

```ruby
vector2.multiply!(other)
```

- Modifies self

Alternative to [`Vector2Multiply(v1, v2)`](/functions/raymath/Vector2.html#vector2multiply)

Multiply vector by vector


### `#negate`

```ruby
vector2.negate
```



Alternative to [`Vector2Negate(v)`](/functions/raymath/Vector2.html#vector2negate)

Negate vector

### `#-@`

```ruby
-vector2
```



Alias for [`negate`](#negate)

### `#negate!` {#negate_bang}

```ruby
vector2.negate!
```

- Modifies self

Alternative to [`Vector2Negate(v)`](/functions/raymath/Vector2.html#vector2negate)

Negate vector


### `#normalize`

```ruby
vector2.normalize
```



Alternative to [`Vector2Normalize(v)`](/functions/raymath/Vector2.html#vector2normalize)

Normalize provided vector


### `#normalize!` {#normalize_bang}

```ruby
vector2.normalize!
```

- Modifies self

Alternative to [`Vector2Normalize(v)`](/functions/raymath/Vector2.html#vector2normalize)

Normalize provided vector


### `#project`

```ruby
vector2.project(vproj)
```



Returns the projection of `self` on to `vproj`.


### `#project!` {#project_bang}

```ruby
vector2.project!(vproj)
```

- Modifies self

Projects `self` onto vector `vproj`.


### `#radians`

```ruby
vector2.radians
```



Returns each component converted from degrees to radians.


### `#reflect`

```ruby
vector2.reflect(normal)
```



Alternative to [`Vector2Reflect(v, normal)`](/functions/raymath/Vector2.html#vector2reflect)

Calculate reflected vector to normal


### `#reflect!` {#reflect_bang}

```ruby
vector2.reflect!(normal)
```

- Modifies self

Alternative to [`Vector2Reflect(v, normal)`](/functions/raymath/Vector2.html#vector2reflect)

Calculate reflected vector to normal


### `#refract`

```ruby
vector2.refract(n, r)
```



Alternative to [`Vector2Refract(v, n, r)`](/functions/raymath/Vector2.html#vector2refract)

Compute the direction of a refracted ray<br>v: normalized direction of the incoming ray<br>n: normalized normal vector of the interface of two optical media<br>r: ratio of the refractive index of the medium from where the ray comes to the refractive index of the medium on the other side of the surface


### `#refract!` {#refract_bang}

```ruby
vector2.refract!(n, r)
```

- Modifies self

Alternative to [`Vector2Refract(v, n, r)`](/functions/raymath/Vector2.html#vector2refract)

Compute the direction of a refracted ray<br>v: normalized direction of the incoming ray<br>n: normalized normal vector of the interface of two optical media<br>r: ratio of the refractive index of the medium from where the ray comes to the refractive index of the medium on the other side of the surface


### `#rotate`

```ruby
vector2.rotate(angle)
```



Alternative to [`Vector2Rotate(v, angle)`](/functions/raymath/Vector2.html#vector2rotate)

Rotate vector by angle


### `#rotate!` {#rotate_bang}

```ruby
vector2.rotate!(angle)
```

- Modifies self

Alternative to [`Vector2Rotate(v, angle)`](/functions/raymath/Vector2.html#vector2rotate)

Rotate vector by angle


### `#rotateCCW90`

```ruby
vector2.rotateCCW90
```



Returns a `Vector2` that is `self` rotated 90 degrees *counter* clockwise.<br><br>Simply returns `[-y, x]`, which is much faster than [`rotate`](#rotate).


### `#rotateCCW90!` {#rotateccw90_bang}

```ruby
vector2.rotateCCW90!
```

- Modifies self

Rotates `self` 90 degrees *counter* clockwise.<br><br>Simply swaps `[x, y]` for `[-y, x]`, which is much faster than [`rotate!`](#rotate_bang).


### `#rotateCW90`

```ruby
vector2.rotateCW90
```



Returns a `Vector2` that is `self` rotated 90 degrees clockwise.<br><br>Simply returns `[y, -x]`, which is much faster than [`rotate`](#rotate).


### `#rotateCW90!` {#rotatecw90_bang}

```ruby
vector2.rotateCW90!
```

- Modifies self

Rotates `self` 90 degrees clockwise.<br><br>Simply swaps `[x, y]` for `[y, -x]`, which is much faster than [`rotate!!`](#rotate_bang).


### `#rotate_around`

```ruby
vector2.rotate_around(angle, center)
```



Returns a `Vector2` that is `self` rotated around `center` by `angle` radians.


### `#rotate_around!` {#rotate_around_bang}

```ruby
vector2.rotate_around!(angle, center)
```

- Modifies self

Rotates `self` around `center` by `angle` radians.


### `#scale`

```ruby
vector2.scale(scale)
```



Alternative to [`Vector2Scale(v, scale)`](/functions/raymath/Vector2.html#vector2scale)

Scale vector (multiply by value)


### `#scale!` {#scale_bang}

```ruby
vector2.scale!(scale)
```

- Modifies self

Alternative to [`Vector2Scale(v, scale)`](/functions/raymath/Vector2.html#vector2scale)

Scale vector (multiply by value)


### `#set`

```ruby
vector2.set()
```



Writes the given args to self, similar to `.new`


### `#sin`

```ruby
vector2.sin
```



Returns the sine of each component.


### `#subtract`

```ruby
vector2.subtract(other)
```



Alternative to [`Vector2Subtract(v1, v2)`](/functions/raymath/Vector2.html#vector2subtract)

Subtract two vectors (v1 - v2)


### `#subtract!` {#subtract_bang}

```ruby
vector2.subtract!(other)
```

- Modifies self

Alternative to [`Vector2Subtract(v1, v2)`](/functions/raymath/Vector2.html#vector2subtract)

Subtract two vectors (v1 - v2)


### `#subtract_value`

```ruby
vector2.subtract_value(other)
```



Alternative to [`Vector2SubtractValue(v, sub)`](/functions/raymath/Vector2.html#vector2subtractvalue)

Subtract vector by float value


### `#subtract_value!` {#subtract_value_bang}

```ruby
vector2.subtract_value!(other)
```

- Modifies self

Alternative to [`Vector2SubtractValue(v, sub)`](/functions/raymath/Vector2.html#vector2subtractvalue)

Subtract vector by float value


### `#tan`

```ruby
vector2.tan
```



Returns the tangent of each component.


### `#to_a`

```ruby
vector2.to_a
```



Returns `[x, y]`

### `#to_ary`

```ruby
vector2.to_ary
```



Alias for [`to_a`](#to_a)

### `#transform`

```ruby
vector2.transform(mat)
```



Alternative to [`Vector2Transform(v, mat)`](/functions/raymath/Vector2.html#vector2transform)

Transforms a Vector2 by a given Matrix


### `#transform!` {#transform_bang}

```ruby
vector2.transform!(mat)
```

- Modifies self

Alternative to [`Vector2Transform(v, mat)`](/functions/raymath/Vector2.html#vector2transform)

Transforms a Vector2 by a given Matrix


### `#x`

```ruby
vector2.x
```



Get field `x` of `struct Vector2`




### `#x=` {#x_equals}

```ruby
vector2.x = new_value
```



Set field `x` of `struct Vector2` to `new_value`




### `#y`

```ruby
vector2.y
```



Get field `y` of `struct Vector2`




### `#y=` {#y_equals}

```ruby
vector2.y = new_value
```



Set field `y` of `struct Vector2` to `new_value`



