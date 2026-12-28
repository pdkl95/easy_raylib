# Vector4 (raymath)

### Class Method List

[`initialize_params`](#vector4initialize_params), [`one`](#vector4one), [`zero`](#vector4zero), [`new`](#vector4new)

### Instance Method List

[`*`](#op_star), [`+`](#op_plus), [`-`](#op_minus), [`/`](#op_slash), [`[]`](#op_bracket), [`[]=`](#op_bracket_equals), [`acos`](#acos), [`add`](#add), [`add!`](#add_bang), [`add_value`](#add_value), [`add_value!`](#add_value_bang), [`almost_equal?`](#almost_equal_qmark), [`asin`](#asin), [`atan`](#atan), [`bytesize`](#bytesize), [`copy`](#copy), [`cos`](#cos), [`degrees`](#degrees), [`distance`](#distance), [`distance_sqr`](#distance_sqr), [`divide`](#divide), [`divide!`](#divide_bang), [`dot_product`](#dot_product), [`invert`](#invert), [`invert!`](#invert_bang), [`length`](#length), [`length_sqr`](#length_sqr), [`lerp`](#lerp), [`lerp!`](#lerp_bang), [`max`](#max), [`min`](#min), [`move_towards`](#move_towards), [`move_towards!`](#move_towards_bang), [`multiply`](#multiply), [`multiply!`](#multiply_bang), [`negate`](#negate), [`negate!`](#negate_bang), [`normalize`](#normalize), [`normalize!`](#normalize_bang), [`radians`](#radians), [`scale`](#scale), [`scale!`](#scale_bang), [`set`](#set), [`sin`](#sin), [`subtract`](#subtract), [`subtract!`](#subtract_bang), [`subtract_value`](#subtract_value), [`subtract_value!`](#subtract_value_bang), [`tan`](#tan), [`to_a`](#to_a), [`to_color`](#to_color), [`to_rgb`](#to_rgb), [`to_vec2`](#to_vec2), [`to_vec3`](#to_vec3), [`w`](#w), [`w=`](#w_equals), [`x`](#x), [`x=`](#x_equals), [`y`](#y), [`y=`](#y_equals), [`z`](#z), [`z=`](#z_equals)

## Class Methods

### `Vector4.initialize_params`

```ruby
Vector4.initialize_params
```



Returns `[:x, :y, :z, :w]`


### `Vector4.one`

```ruby
Vector4.one
```



Alternative to [`Vector4One()`](/functions/raymath/Vector4.html#vector4one)

Get vector one


### `Vector4.zero`

```ruby
Vector4.zero
```



Alternative to [`Vector4Zero()`](/functions/raymath/Vector4.html#vector4zero)

Get vector zero


### `Vector4.new`

```ruby
Vector4.new()
Vector4.new(x, y, z, w)
Vector4.new([x, y, z, w])
Vector4.new(x: Float, y: Float, z: Float, w: Float)
```



Create a new `Vector4`



## Instance Methods

### `#*` {#op_star}

```ruby
result = vector4 * other
```



Calls [`#multiply`](#multiply) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`, `#w`.

Calls [`#scale`](#scale) when called with a `Float`.


### `#+` {#op_plus}

```ruby
result = vector4 + other
```



Calls [`#add`](#add) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`, `#w`.

Calls [`#add_value`](#add_value) when called with a `Float`.


### `#-` {#op_minus}

```ruby
result = vector4 - other
```



Calls [`#subtract`](#subtract) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`, `#w`.

Calls [`#subtract_value`](#subtract_value) when called with a `Float`.


### `#/` {#op_slash}

```ruby
result = vector4 / other
```



Calls [`#divide`](#divide) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`, `#w`.

Calls [`#scale`](#scale) with the value `1.0 / other` when called with a `Float`.


### `#[]` {#op_bracket}

```ruby
vector4[index]
```



Get the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_).


### `#[]=` {#op_bracket_equals}

```ruby
vector4[index] = new_value
```



Set the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_) to `new_value`.


### `#acos`

```ruby
vector4.acos
```



Returns the inverse cosine of each component.


### `#add`

```ruby
vector4.add(other)
```



Alternative to [`Vector4Add(v1, v2)`](/functions/raymath/Vector4.html#vector4add)

Add two vectors


### `#add!` {#add_bang}

```ruby
vector4.add!(other)
```

- Modifies self

Alternative to [`Vector4Add(v1, v2)`](/functions/raymath/Vector4.html#vector4add)

Add two vectors


### `#add_value`

```ruby
vector4.add_value(add)
```



Alternative to [`Vector4AddValue(v, add)`](/functions/raymath/Vector4.html#vector4addvalue)

Add value to vector components


### `#add_value!` {#add_value_bang}

```ruby
vector4.add_value!(add)
```

- Modifies self

Alternative to [`Vector4AddValue(v, add)`](/functions/raymath/Vector4.html#vector4addvalue)

Add value to vector components


### `#almost_equal?` {#almost_equal_qmark}

```ruby
vector4.almost_equal?(other)
```



Alternative to [`Vector4Equals(p, q)`](/functions/raymath/Vector4.html#vector4equals)

Check whether two given vectors are almost equal


### `#asin`

```ruby
vector4.asin
```



Returns the inverse sine of each component.


### `#atan`

```ruby
vector4.atan
```



Returns the inverse tangent of each component.


### `#bytesize`

```ruby
vector4.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
vector4.copy( other_object_with_Vector4_getters )
```



Calls `#x`, `#y`, `#z`, `#w` on the given object and writes the returned values to the corresponding attribute on self.


### `#cos`

```ruby
vector4.cos
```



Returns the cosine of each component.


### `#degrees`

```ruby
vector4.degrees
```



Returns each component converted from radians to degrees.


### `#distance`

```ruby
vector4.distance(other)
```



Alternative to [`Vector4Distance(v1, v2)`](/functions/raymath/Vector4.html#vector4distance)

Calculate distance between two vectors


### `#distance_sqr`

```ruby
vector4.distance_sqr(other)
```



Alternative to [`Vector4DistanceSqr(v1, v2)`](/functions/raymath/Vector4.html#vector4distancesqr)

Calculate square distance between two vectors


### `#divide`

```ruby
vector4.divide(other)
```



Alternative to [`Vector4Divide(v1, v2)`](/functions/raymath/Vector4.html#vector4divide)

Divide vector by vector


### `#divide!` {#divide_bang}

```ruby
vector4.divide!(other)
```

- Modifies self

Alternative to [`Vector4Divide(v1, v2)`](/functions/raymath/Vector4.html#vector4divide)

Divide vector by vector


### `#dot_product`

```ruby
vector4.dot_product(other)
```



Alternative to [`Vector4DotProduct(v1, v2)`](/functions/raymath/Vector4.html#vector4dotproduct)

Vectors dot product

### `#dot`

```ruby
vector4.dot(other)
```



Alias for [`dot_product`](#dot_product)

### `#invert`

```ruby
vector4.invert
```



Alternative to [`Vector4Invert(v)`](/functions/raymath/Vector4.html#vector4invert)

Invert the given vector


### `#invert!` {#invert_bang}

```ruby
vector4.invert!
```

- Modifies self

Alternative to [`Vector4Invert(v)`](/functions/raymath/Vector4.html#vector4invert)

Invert the given vector


### `#length`

```ruby
vector4.length
```



Alternative to [`Vector4Length(v)`](/functions/raymath/Vector4.html#vector4length)

Vector length


### `#length_sqr`

```ruby
vector4.length_sqr
```



Alternative to [`Vector4LengthSqr(v)`](/functions/raymath/Vector4.html#vector4lengthsqr)

Vector square length


### `#lerp`

```ruby
vector4.lerp(other, amount)
```



Alternative to [`Vector4Lerp(v1, v2, amount)`](/functions/raymath/Vector4.html#vector4lerp)

Calculate linear interpolation between two vectors


### `#lerp!` {#lerp_bang}

```ruby
vector4.lerp!(other, amount)
```

- Modifies self

Alternative to [`Vector4Lerp(v1, v2, amount)`](/functions/raymath/Vector4.html#vector4lerp)

Calculate linear interpolation between two vectors


### `#max`

```ruby
vector4.max(other)
```



Alternative to [`Vector4Max(v1, v2)`](/functions/raymath/Vector4.html#vector4max)

Get max value for each pair of components


### `#min`

```ruby
vector4.min(other)
```



Alternative to [`Vector4Min(v1, v2)`](/functions/raymath/Vector4.html#vector4min)

Get min value for each pair of components


### `#move_towards`

```ruby
vector4.move_towards(target, maxDistance)
```



Alternative to [`Vector4MoveTowards(v, target, maxDistance)`](/functions/raymath/Vector4.html#vector4movetowards)

Move Vector towards target


### `#move_towards!` {#move_towards_bang}

```ruby
vector4.move_towards!(target, maxDistance)
```

- Modifies self

Alternative to [`Vector4MoveTowards(v, target, maxDistance)`](/functions/raymath/Vector4.html#vector4movetowards)

Move Vector towards target


### `#multiply`

```ruby
vector4.multiply(other)
```



Alternative to [`Vector4Multiply(v1, v2)`](/functions/raymath/Vector4.html#vector4multiply)

Multiply vector by vector


### `#multiply!` {#multiply_bang}

```ruby
vector4.multiply!(other)
```

- Modifies self

Alternative to [`Vector4Multiply(v1, v2)`](/functions/raymath/Vector4.html#vector4multiply)

Multiply vector by vector


### `#negate`

```ruby
vector4.negate
```



Alternative to [`Vector4Negate(v)`](/functions/raymath/Vector4.html#vector4negate)

Negate vector

### `#-@`

```ruby
-vector4
```



Alias for [`negate`](#negate)

### `#negate!` {#negate_bang}

```ruby
vector4.negate!
```

- Modifies self

Alternative to [`Vector4Negate(v)`](/functions/raymath/Vector4.html#vector4negate)

Negate vector


### `#normalize`

```ruby
vector4.normalize
```



Alternative to [`Vector4Normalize(v)`](/functions/raymath/Vector4.html#vector4normalize)

Normalize provided vector


### `#normalize!` {#normalize_bang}

```ruby
vector4.normalize!
```

- Modifies self

Alternative to [`Vector4Normalize(v)`](/functions/raymath/Vector4.html#vector4normalize)

Normalize provided vector


### `#radians`

```ruby
vector4.radians
```



Returns each component converted from degrees to radians.


### `#scale`

```ruby
vector4.scale(scalar)
```



Alternative to [`Vector4Scale(v, scale)`](/functions/raymath/Vector4.html#vector4scale)

Scale vector components by value (multiply)


### `#scale!` {#scale_bang}

```ruby
vector4.scale!(scalar)
```

- Modifies self

Alternative to [`Vector4Scale(v, scale)`](/functions/raymath/Vector4.html#vector4scale)

Scale vector components by value (multiply)


### `#set`

```ruby
vector4.set()
```



Writes the given args to self, similar to `.new`


### `#sin`

```ruby
vector4.sin
```



Returns the sine of each component.


### `#subtract`

```ruby
vector4.subtract(other)
```



Alternative to [`Vector4Subtract(v1, v2)`](/functions/raymath/Vector4.html#vector4subtract)

Substract vectors


### `#subtract!` {#subtract_bang}

```ruby
vector4.subtract!(other)
```

- Modifies self

Alternative to [`Vector4Subtract(v1, v2)`](/functions/raymath/Vector4.html#vector4subtract)

Substract vectors


### `#subtract_value`

```ruby
vector4.subtract_value(sub)
```



Alternative to [`Vector4SubtractValue(v, add)`](/functions/raymath/Vector4.html#vector4subtractvalue)

Substract value from vector components


### `#subtract_value!` {#subtract_value_bang}

```ruby
vector4.subtract_value!(sub)
```

- Modifies self

Alternative to [`Vector4SubtractValue(v, add)`](/functions/raymath/Vector4.html#vector4subtractvalue)

Substract value from vector components


### `#tan`

```ruby
vector4.tan
```



Returns the tangent of each component.


### `#to_a`

```ruby
vector4.to_a
```



Returns `[x, y, z, w]`

### `#to_ary`

```ruby
vector4.to_ary
```



Alias for [`to_a`](#to_a)

### `#to_color`

```ruby
vector4.to_color
```



Expects each component to be in the range `0.0..1.0`. Multiplies each component by 255 and returns the results as a [`Color`](../raylib/Color.md).

### `#to_rgba`

```ruby
vector4.to_rgba
```



Alias for [`to_color`](#to_color)

### `#to_rgb`

```ruby
vector4.to_rgb
```



Same as [`to_color`](#to_color), but the alpha channel is always `255`.


### `#to_vec2`

```ruby
vector4.to_vec2
```



Returns `[x, y]` as a [`Vector2`](Vector2.md).


### `#to_vec3`

```ruby
vector4.to_vec3
```



Returns `[x, y, z]` as a [`Vector3`](Vector3.md).


### `#w`

```ruby
vector4.w
```



Get field `w` of `struct Vector4`

Vector w component


### `#w=` {#w_equals}

```ruby
vector4.w = new_value
```



Set field `w` of `struct Vector4` to `new_value`

Vector w component


### `#x`

```ruby
vector4.x
```



Get field `x` of `struct Vector4`

Vector x component


### `#x=` {#x_equals}

```ruby
vector4.x = new_value
```



Set field `x` of `struct Vector4` to `new_value`

Vector x component


### `#y`

```ruby
vector4.y
```



Get field `y` of `struct Vector4`

Vector y component


### `#y=` {#y_equals}

```ruby
vector4.y = new_value
```



Set field `y` of `struct Vector4` to `new_value`

Vector y component


### `#z`

```ruby
vector4.z
```



Get field `z` of `struct Vector4`

Vector z component


### `#z=` {#z_equals}

```ruby
vector4.z = new_value
```



Set field `z` of `struct Vector4` to `new_value`

Vector z component

