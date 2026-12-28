# Vector3 (raymath)

### Class Method List

[`initialize_params`](#vector3initialize_params), [`one`](#vector3one), [`zero`](#vector3zero), [`new`](#vector3new)

### Instance Method List

[`*`](#op_star), [`+`](#op_plus), [`-`](#op_minus), [`/`](#op_slash), [`[]`](#op_bracket), [`[]=`](#op_bracket_equals), [`acos`](#acos), [`add`](#add), [`add!`](#add_bang), [`add_value`](#add_value), [`add_value!`](#add_value_bang), [`almost_equal?`](#almost_equal_qmark), [`angle`](#angle), [`asin`](#asin), [`atan`](#atan), [`barycenter`](#barycenter), [`barycenter!`](#barycenter_bang), [`bytesize`](#bytesize), [`clamp`](#clamp), [`clamp!`](#clamp_bang), [`copy`](#copy), [`cos`](#cos), [`cross_product`](#cross_product), [`cubic_hermite`](#cubic_hermite), [`cubic_hermite!`](#cubic_hermite_bang), [`degrees`](#degrees), [`distance`](#distance), [`distance_sqr`](#distance_sqr), [`divide`](#divide), [`divide!`](#divide_bang), [`dot_product`](#dot_product), [`invert`](#invert), [`invert!`](#invert_bang), [`length`](#length), [`length_sqr`](#length_sqr), [`lerp`](#lerp), [`lerp!`](#lerp_bang), [`max`](#max), [`min`](#min), [`move_towards`](#move_towards), [`move_towards!`](#move_towards_bang), [`multiply`](#multiply), [`multiply!`](#multiply_bang), [`negate`](#negate), [`negate!`](#negate_bang), [`normalize`](#normalize), [`normalize!`](#normalize_bang), [`ortho_normalize!`](#ortho_normalize_bang), [`perpendicular`](#perpendicular), [`perpendicular!`](#perpendicular_bang), [`project`](#project), [`project!`](#project_bang), [`radians`](#radians), [`reflect`](#reflect), [`reflect!`](#reflect_bang), [`refract`](#refract), [`refract!`](#refract_bang), [`reject`](#reject), [`reject!`](#reject_bang), [`rotate_by_axis_angle`](#rotate_by_axis_angle), [`rotate_by_axis_angle!`](#rotate_by_axis_angle_bang), [`rotate_by_quaternion`](#rotate_by_quaternion), [`rotate_by_quaternion!`](#rotate_by_quaternion_bang), [`scale`](#scale), [`scale!`](#scale_bang), [`set`](#set), [`sin`](#sin), [`subtract`](#subtract), [`subtract!`](#subtract_bang), [`subtract_value`](#subtract_value), [`subtract_value!`](#subtract_value_bang), [`tan`](#tan), [`to_a`](#to_a), [`to_color`](#to_color), [`to_vec2`](#to_vec2), [`transform`](#transform), [`transform!`](#transform_bang), [`unproject`](#unproject), [`unproject!`](#unproject_bang), [`x`](#x), [`x=`](#x_equals), [`y`](#y), [`y=`](#y_equals), [`z`](#z), [`z=`](#z_equals)

## Class Methods

### `Vector3.initialize_params`

```ruby
Vector3.initialize_params
```



Returns `[:x, :y, :z]`


### `Vector3.one`

```ruby
Vector3.one
```



Alternative to [`Vector3One()`](/functions/raymath/Vector3.html#vector3one)

Vector with components value 1.0f


### `Vector3.zero`

```ruby
Vector3.zero
```



Alternative to [`Vector3Zero()`](/functions/raymath/Vector3.html#vector3zero)

Vector with components value 0.0f


### `Vector3.new`

```ruby
Vector3.new()
Vector3.new(x, y, z)
Vector3.new([x, y, z])
Vector3.new(x: Float, y: Float, z: Float)
```



Create a new `Vector3`



## Instance Methods

### `#*` {#op_star}

```ruby
result = vector3 * other
```



Calls [`#multiply`](#multiply) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`.

Calls [`#scale`](#scale) when called with a `Float`.


### `#+` {#op_plus}

```ruby
result = vector3 + other
```



Calls [`#add`](#add) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`.

Calls [`#add_value`](#add_value) when called with a `Float`.


### `#-` {#op_minus}

```ruby
result = vector3 - other
```



Calls [`#subtract`](#subtract) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`.

Calls [`#subtract_value`](#subtract_value) when called with a `Float`.


### `#/` {#op_slash}

```ruby
result = vector3 / other
```



Calls [`#divide`](#divide) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`.

Calls [`#scale`](#scale) with the value `1.0 / other` when called with a `Float`.


### `#[]` {#op_bracket}

```ruby
vector3[index]
```



Get the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_).


### `#[]=` {#op_bracket_equals}

```ruby
vector3[index] = new_value
```



Set the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_) to `new_value`.


### `#acos`

```ruby
vector3.acos
```



Returns the inverse cosine of each component.


### `#add`

```ruby
vector3.add(other)
```



Alternative to [`Vector3Add(v1, v2)`](/functions/raymath/Vector3.html#vector3add)

Add two vectors


### `#add!` {#add_bang}

```ruby
vector3.add!(other)
```

- Modifies self

Alternative to [`Vector3Add(v1, v2)`](/functions/raymath/Vector3.html#vector3add)

Add two vectors


### `#add_value`

```ruby
vector3.add_value(add)
```



Alternative to [`Vector3AddValue(v, add)`](/functions/raymath/Vector3.html#vector3addvalue)

Add vector and float value


### `#add_value!` {#add_value_bang}

```ruby
vector3.add_value!(add)
```

- Modifies self

Alternative to [`Vector3AddValue(v, add)`](/functions/raymath/Vector3.html#vector3addvalue)

Add vector and float value


### `#almost_equal?` {#almost_equal_qmark}

```ruby
vector3.almost_equal?(other)
```



Alternative to [`Vector3Equals(p, q)`](/functions/raymath/Vector3.html#vector3equals)

Check whether two given vectors are almost equal


### `#angle`

```ruby
vector3.angle(other)
```



Alternative to [`Vector3Angle(v1, v2)`](/functions/raymath/Vector3.html#vector3angle)

Calculate angle between two vectors


### `#asin`

```ruby
vector3.asin
```



Returns the inverse sine of each component.


### `#atan`

```ruby
vector3.atan
```



Returns the inverse tangent of each component.


### `#barycenter`

```ruby
vector3.barycenter(a, b, c)
```



Alternative to [`Vector3Barycenter(p, a, b, c)`](/functions/raymath/Vector3.html#vector3barycenter)

Compute barycenter coordinates (u, v, w) for point p with respect to triangle (a, b, c)<br>NOTE: Assumes P is on the plane of the triangle


### `#barycenter!` {#barycenter_bang}

```ruby
vector3.barycenter!(a, b, c)
```

- Modifies self

Alternative to [`Vector3Barycenter(p, a, b, c)`](/functions/raymath/Vector3.html#vector3barycenter)

Compute barycenter coordinates (u, v, w) for point p with respect to triangle (a, b, c)<br>NOTE: Assumes P is on the plane of the triangle


### `#bytesize`

```ruby
vector3.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#clamp`

```ruby
vector3.clamp(min, max)
```



If both `min` and `max` are `Float`, returns a copy of `self` with each component clamped between `min` and `max`.<br><br>Otherwise, expects both `min` and `max` to `respond_to?` `#x`, `#y`, and `#z`; then returns a copy of `self` with its magnitude clamped between the magnitude of `min` and `max`.


### `#clamp!` {#clamp_bang}

```ruby
vector3.clamp!(min, max)
```

- Modifies self

Same as [`clamp`](#clamp). but modifies `self`.


### `#copy`

```ruby
vector3.copy( other_object_with_Vector3_getters )
```



Calls `#x`, `#y`, `#z` on the given object and writes the returned values to the corresponding attribute on self.


### `#cos`

```ruby
vector3.cos
```



Returns the cosine of each component.


### `#cross_product`

```ruby
vector3.cross_product(other)
```



Alternative to [`Vector3CrossProduct(v1, v2)`](/functions/raymath/Vector3.html#vector3crossproduct)

Calculate two vectors cross product

### `#cross`

```ruby
vector3.cross(other)
```



Alias for [`cross_product`](#cross_product)

### `#cubic_hermite`

```ruby
vector3.cubic_hermite(tangent1, v2, tangent2, amount)
```



Alternative to [`Vector3CubicHermite(v1, tangent1, v2, tangent2, amount)`](/functions/raymath/Vector3.html#vector3cubichermite)

Calculate cubic hermite interpolation between two vectors and their tangents as described in the GLTF 2.0 specification: https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#interpolation-cubic


### `#cubic_hermite!` {#cubic_hermite_bang}

```ruby
vector3.cubic_hermite!(tangent1, v2, tangent2, amount)
```

- Modifies self

Alternative to [`Vector3CubicHermite(v1, tangent1, v2, tangent2, amount)`](/functions/raymath/Vector3.html#vector3cubichermite)

Calculate cubic hermite interpolation between two vectors and their tangents as described in the GLTF 2.0 specification: https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#interpolation-cubic


### `#degrees`

```ruby
vector3.degrees
```



Returns each component converted from radians to degrees.


### `#distance`

```ruby
vector3.distance(other)
```



Alternative to [`Vector3Distance(v1, v2)`](/functions/raymath/Vector3.html#vector3distance)

Calculate distance between two vectors


### `#distance_sqr`

```ruby
vector3.distance_sqr(other)
```



Alternative to [`Vector3DistanceSqr(v1, v2)`](/functions/raymath/Vector3.html#vector3distancesqr)

Calculate square distance between two vectors


### `#divide`

```ruby
vector3.divide(other)
```



Alternative to [`Vector3Divide(v1, v2)`](/functions/raymath/Vector3.html#vector3divide)

Divide vector by vector


### `#divide!` {#divide_bang}

```ruby
vector3.divide!(other)
```

- Modifies self

Alternative to [`Vector3Divide(v1, v2)`](/functions/raymath/Vector3.html#vector3divide)

Divide vector by vector


### `#dot_product`

```ruby
vector3.dot_product(other)
```



Alternative to [`Vector3DotProduct(v1, v2)`](/functions/raymath/Vector3.html#vector3dotproduct)

Calculate two vectors dot product

### `#dot`

```ruby
vector3.dot(other)
```



Alias for [`dot_product`](#dot_product)

### `#invert`

```ruby
vector3.invert
```



Alternative to [`Vector3Invert(v)`](/functions/raymath/Vector3.html#vector3invert)

Invert the given vector


### `#invert!` {#invert_bang}

```ruby
vector3.invert!
```

- Modifies self

Alternative to [`Vector3Invert(v)`](/functions/raymath/Vector3.html#vector3invert)

Invert the given vector


### `#length`

```ruby
vector3.length
```



Alternative to [`Vector3Length(v)`](/functions/raymath/Vector3.html#vector3length)

Calculate vector length


### `#length_sqr`

```ruby
vector3.length_sqr
```



Alternative to [`Vector3LengthSqr(v)`](/functions/raymath/Vector3.html#vector3lengthsqr)

Calculate vector square length


### `#lerp`

```ruby
vector3.lerp(other, amount)
```



Alternative to [`Vector3Lerp(v1, v2, amount)`](/functions/raymath/Vector3.html#vector3lerp)

Calculate linear interpolation between two vectors


### `#lerp!` {#lerp_bang}

```ruby
vector3.lerp!(other, amount)
```

- Modifies self

Alternative to [`Vector3Lerp(v1, v2, amount)`](/functions/raymath/Vector3.html#vector3lerp)

Calculate linear interpolation between two vectors


### `#max`

```ruby
vector3.max(other)
```



Alternative to [`Vector3Max(v1, v2)`](/functions/raymath/Vector3.html#vector3max)

Get max value for each pair of components


### `#min`

```ruby
vector3.min(other)
```



Alternative to [`Vector3Min(v1, v2)`](/functions/raymath/Vector3.html#vector3min)

Get min value for each pair of components


### `#move_towards`

```ruby
vector3.move_towards(target, maxDistance)
```



Alternative to [`Vector3MoveTowards(v, target, maxDistance)`](/functions/raymath/Vector3.html#vector3movetowards)

Move Vector towards target


### `#move_towards!` {#move_towards_bang}

```ruby
vector3.move_towards!(target, maxDistance)
```

- Modifies self

Alternative to [`Vector3MoveTowards(v, target, maxDistance)`](/functions/raymath/Vector3.html#vector3movetowards)

Move Vector towards target


### `#multiply`

```ruby
vector3.multiply(other)
```



Alternative to [`Vector3Multiply(v1, v2)`](/functions/raymath/Vector3.html#vector3multiply)

Multiply vector by vector


### `#multiply!` {#multiply_bang}

```ruby
vector3.multiply!(other)
```

- Modifies self

Alternative to [`Vector3Multiply(v1, v2)`](/functions/raymath/Vector3.html#vector3multiply)

Multiply vector by vector


### `#negate`

```ruby
vector3.negate
```



Alternative to [`Vector3Negate(v)`](/functions/raymath/Vector3.html#vector3negate)

Negate provided vector (invert direction)

### `#-@`

```ruby
-vector3
```



Alias for [`negate`](#negate)

### `#negate!` {#negate_bang}

```ruby
vector3.negate!
```

- Modifies self

Alternative to [`Vector3Negate(v)`](/functions/raymath/Vector3.html#vector3negate)

Negate provided vector (invert direction)


### `#normalize`

```ruby
vector3.normalize
```



Alternative to [`Vector3Normalize(v)`](/functions/raymath/Vector3.html#vector3normalize)

Normalize provided vector


### `#normalize!` {#normalize_bang}

```ruby
vector3.normalize!
```

- Modifies self

Alternative to [`Vector3Normalize(v)`](/functions/raymath/Vector3.html#vector3normalize)

Normalize provided vector


### `#ortho_normalize!` {#ortho_normalize_bang}

```ruby
vector3.ortho_normalize!(other)
```



Alternative to [`Vector3OrthoNormalize(v1, v2)`](/functions/raymath/Vector3.html#vector3orthonormalize)

Orthonormalize provided vectors<br>Makes vectors normalized and orthogonal to each other<br>Gram-Schmidt function implementation


### `#perpendicular`

```ruby
vector3.perpendicular
```



Alternative to [`Vector3Perpendicular(v)`](/functions/raymath/Vector3.html#vector3perpendicular)

Calculate one vector perpendicular vector


### `#perpendicular!` {#perpendicular_bang}

```ruby
vector3.perpendicular!
```

- Modifies self

Alternative to [`Vector3Perpendicular(v)`](/functions/raymath/Vector3.html#vector3perpendicular)

Calculate one vector perpendicular vector


### `#project`

```ruby
vector3.project(other)
```



Alternative to [`Vector3Project(v1, v2)`](/functions/raymath/Vector3.html#vector3project)

Calculate the projection of the vector v1 on to v2


### `#project!` {#project_bang}

```ruby
vector3.project!(other)
```

- Modifies self

Alternative to [`Vector3Project(v1, v2)`](/functions/raymath/Vector3.html#vector3project)

Calculate the projection of the vector v1 on to v2


### `#radians`

```ruby
vector3.radians
```



Returns each component converted from degrees to radians.


### `#reflect`

```ruby
vector3.reflect(other)
```



Alternative to [`Vector3Reflect(v, normal)`](/functions/raymath/Vector3.html#vector3reflect)

Calculate reflected vector to normal


### `#reflect!` {#reflect_bang}

```ruby
vector3.reflect!(other)
```

- Modifies self

Alternative to [`Vector3Reflect(v, normal)`](/functions/raymath/Vector3.html#vector3reflect)

Calculate reflected vector to normal


### `#refract`

```ruby
vector3.refract(n, r)
```



Alternative to [`Vector3Refract(v, n, r)`](/functions/raymath/Vector3.html#vector3refract)

Compute the direction of a refracted ray<br>v: normalized direction of the incoming ray<br>n: normalized normal vector of the interface of two optical media<br>r: ratio of the refractive index of the medium from where the ray comes to the refractive index of the medium on the other side of the surface


### `#refract!` {#refract_bang}

```ruby
vector3.refract!(n, r)
```

- Modifies self

Alternative to [`Vector3Refract(v, n, r)`](/functions/raymath/Vector3.html#vector3refract)

Compute the direction of a refracted ray<br>v: normalized direction of the incoming ray<br>n: normalized normal vector of the interface of two optical media<br>r: ratio of the refractive index of the medium from where the ray comes to the refractive index of the medium on the other side of the surface


### `#reject`

```ruby
vector3.reject(other)
```



Alternative to [`Vector3Reject(v1, v2)`](/functions/raymath/Vector3.html#vector3reject)

Calculate the rejection of the vector v1 on to v2


### `#reject!` {#reject_bang}

```ruby
vector3.reject!(other)
```

- Modifies self

Alternative to [`Vector3Reject(v1, v2)`](/functions/raymath/Vector3.html#vector3reject)

Calculate the rejection of the vector v1 on to v2


### `#rotate_by_axis_angle`

```ruby
vector3.rotate_by_axis_angle(axis, angle)
```



Alternative to [`Vector3RotateByAxisAngle(v, axis, angle)`](/functions/raymath/Vector3.html#vector3rotatebyaxisangle)

Rotates a vector around an axis


### `#rotate_by_axis_angle!` {#rotate_by_axis_angle_bang}

```ruby
vector3.rotate_by_axis_angle!(axis, angle)
```

- Modifies self

Alternative to [`Vector3RotateByAxisAngle(v, axis, angle)`](/functions/raymath/Vector3.html#vector3rotatebyaxisangle)

Rotates a vector around an axis


### `#rotate_by_quaternion`

```ruby
vector3.rotate_by_quaternion(quat)
```



Alternative to [`Vector3RotateByQuaternion(v, q)`](/functions/raymath/Vector3.html#vector3rotatebyquaternion)

Transform a vector by quaternion rotation


### `#rotate_by_quaternion!` {#rotate_by_quaternion_bang}

```ruby
vector3.rotate_by_quaternion!(quat)
```

- Modifies self

Alternative to [`Vector3RotateByQuaternion(v, q)`](/functions/raymath/Vector3.html#vector3rotatebyquaternion)

Transform a vector by quaternion rotation


### `#scale`

```ruby
vector3.scale(scalar)
```



Alternative to [`Vector3Scale(v, scalar)`](/functions/raymath/Vector3.html#vector3scale)

Multiply vector by scalar


### `#scale!` {#scale_bang}

```ruby
vector3.scale!(scalar)
```

- Modifies self

Alternative to [`Vector3Scale(v, scalar)`](/functions/raymath/Vector3.html#vector3scale)

Multiply vector by scalar


### `#set`

```ruby
vector3.set()
```



Writes the given args to self, similar to `.new`


### `#sin`

```ruby
vector3.sin
```



Returns the sine of each component.


### `#subtract`

```ruby
vector3.subtract(other)
```



Alternative to [`Vector3Subtract(v1, v2)`](/functions/raymath/Vector3.html#vector3subtract)

Subtract two vectors


### `#subtract!` {#subtract_bang}

```ruby
vector3.subtract!(other)
```

- Modifies self

Alternative to [`Vector3Subtract(v1, v2)`](/functions/raymath/Vector3.html#vector3subtract)

Subtract two vectors


### `#subtract_value`

```ruby
vector3.subtract_value(sub)
```



Alternative to [`Vector3SubtractValue(v, sub)`](/functions/raymath/Vector3.html#vector3subtractvalue)

Subtract vector by float value


### `#subtract_value!` {#subtract_value_bang}

```ruby
vector3.subtract_value!(sub)
```

- Modifies self

Alternative to [`Vector3SubtractValue(v, sub)`](/functions/raymath/Vector3.html#vector3subtractvalue)

Subtract vector by float value


### `#tan`

```ruby
vector3.tan
```



Returns the tangent of each component.


### `#to_a`

```ruby
vector3.to_a
```



Returns `[x, y, z]`

### `#to_ary`

```ruby
vector3.to_ary
```



Alias for [`to_a`](#to_a)

### `#to_color`

```ruby
vector3.to_color
```



Expects each component to be in the range `0.0..1.0`. Multiplies each component by 255 and returns the results as a [`Color`](../raylib/Color.md). The alpha channel is always set to `255`.

### `#to_rgb`

```ruby
vector3.to_rgb
```



Alias for [`to_color`](#to_color)

### `#to_vec2`

```ruby
vector3.to_vec2
```



Returns `[x, y]` as a [`Vector2`](Vector2.md).


### `#transform`

```ruby
vector3.transform(mat)
```



Alternative to [`Vector3Transform(v, mat)`](/functions/raymath/Vector3.html#vector3transform)

Transforms a Vector3 by a given Matrix


### `#transform!` {#transform_bang}

```ruby
vector3.transform!(mat)
```

- Modifies self

Alternative to [`Vector3Transform(v, mat)`](/functions/raymath/Vector3.html#vector3transform)

Transforms a Vector3 by a given Matrix


### `#unproject`

```ruby
vector3.unproject(projection, view)
```



Alternative to [`Vector3Unproject(source, projection, view)`](/functions/raymath/Vector3.html#vector3unproject)

Projects a Vector3 from screen space into object space<br>NOTE: Self-contained function, no other raymath functions are called


### `#unproject!` {#unproject_bang}

```ruby
vector3.unproject!(projection, view)
```

- Modifies self

Alternative to [`Vector3Unproject(source, projection, view)`](/functions/raymath/Vector3.html#vector3unproject)

Projects a Vector3 from screen space into object space<br>NOTE: Self-contained function, no other raymath functions are called


### `#x`

```ruby
vector3.x
```



Get field `x` of `struct Vector3`




### `#x=` {#x_equals}

```ruby
vector3.x = new_value
```



Set field `x` of `struct Vector3` to `new_value`




### `#y`

```ruby
vector3.y
```



Get field `y` of `struct Vector3`




### `#y=` {#y_equals}

```ruby
vector3.y = new_value
```



Set field `y` of `struct Vector3` to `new_value`




### `#z`

```ruby
vector3.z
```



Get field `z` of `struct Vector3`




### `#z=` {#z_equals}

```ruby
vector3.z = new_value
```



Set field `z` of `struct Vector3` to `new_value`



