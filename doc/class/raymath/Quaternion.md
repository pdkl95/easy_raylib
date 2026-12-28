# Quaternion (raymath)

### Class Method List

[`from_axis_angle`](#quaternionfrom_axis_angle), [`from_euler`](#quaternionfrom_euler), [`from_matrix`](#quaternionfrom_matrix), [`from_vector3_to_vector3`](#quaternionfrom_vector3_to_vector3), [`identity`](#quaternionidentity), [`initialize_params`](#quaternioninitialize_params), [`new`](#quaternionnew)

### Instance Method List

[`*`](#op_star), [`+`](#op_plus), [`-`](#op_minus), [`/`](#op_slash), [`add`](#add), [`add!`](#add_bang), [`add_value`](#add_value), [`add_value!`](#add_value_bang), [`almost_equal?`](#almost_equal_qmark), [`bytesize`](#bytesize), [`copy`](#copy), [`cubic_hermite_spline`](#cubic_hermite_spline), [`divide`](#divide), [`divide!`](#divide_bang), [`invert`](#invert), [`length`](#length), [`lerp`](#lerp), [`multiply`](#multiply), [`multiply!`](#multiply_bang), [`nlerp`](#nlerp), [`normalize`](#normalize), [`normalize!`](#normalize_bang), [`scale`](#scale), [`scale!`](#scale_bang), [`set`](#set), [`slerp`](#slerp), [`subtract`](#subtract), [`subtract!`](#subtract_bang), [`subtract_value`](#subtract_value), [`subtract_value!`](#subtract_value_bang), [`to_a`](#to_a), [`to_euler`](#to_euler), [`to_matrix`](#to_matrix), [`to_raylib_carray`](#to_raylib_carray), [`transform`](#transform), [`w`](#w), [`w=`](#w_equals), [`x`](#x), [`x=`](#x_equals), [`y`](#y), [`y=`](#y_equals), [`z`](#z), [`z=`](#z_equals)

## Class Methods

### `Quaternion.from_axis_angle`

```ruby
Quaternion.from_axis_angle(axis, angle)
```



Alternative to [`QuaternionFromAxisAngle(axis, angle)`](/functions/raymath/Quaternion.html#quaternionfromaxisangle)

Get rotation quaternion for an angle and axis<br>NOTE: Angle must be provided in radians


### `Quaternion.from_euler`

```ruby
Quaternion.from_euler(pitch, yaw, roll)
```



Alternative to [`QuaternionFromEuler(pitch, yaw, roll)`](/functions/raymath/Quaternion.html#quaternionfromeuler)

Get the quaternion equivalent to Euler angles<br>NOTE: Rotation order is ZYX


### `Quaternion.from_matrix`

```ruby
Quaternion.from_matrix(mat)
```



Alternative to [`QuaternionFromMatrix(mat)`](/functions/raymath/Quaternion.html#quaternionfrommatrix)

Get a quaternion for a given rotation matrix


### `Quaternion.from_vector3_to_vector3`

```ruby
Quaternion.from_vector3_to_vector3(from, to)
```



Alternative to [`QuaternionFromVector3ToVector3(from, to)`](/functions/raymath/Quaternion.html#quaternionfromvector3tovector3)

Calculate quaternion based on the rotation from one vector to another


### `Quaternion.identity`

```ruby
Quaternion.identity
```



Alternative to [`QuaternionIdentity()`](/functions/raymath/Quaternion.html#quaternionidentity)

Get identity quaternion


### `Quaternion.initialize_params`

```ruby
Quaternion.initialize_params
```



Returns `[:x, :y, :z, :w]`


### `Quaternion.new`

```ruby
Quaternion.new()
Quaternion.new(x, y, z, w)
Quaternion.new([x, y, z, w])
Quaternion.new(x: Float, y: Float, z: Float, w: Float)
```



Create a new `Quaternion`



## Instance Methods

### `#*` {#op_star}

```ruby
result = quaternion * other
```



Calls [`#multiply`](#multiply) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`, `#w`.

Calls [`#scale`](#scale) when called with a `Float`.


### `#+` {#op_plus}

```ruby
result = quaternion + other
```



Calls [`#add`](#add) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`, `#w`.

Calls [`#add_value`](#add_value) when called with a `Float`.


### `#-` {#op_minus}

```ruby
result = quaternion - other
```



Calls [`#subtract`](#subtract) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`, `#w`.

Calls [`#subtract_value`](#subtract_value) when called with a `Float`.


### `#/` {#op_slash}

```ruby
result = quaternion / other
```



Calls [`#divide`](#divide) when called with an object that `respond_to?` the methods `#x`, `#y`, `#z`, `#w`.

Calls [`#scale`](#scale) with the value `1.0 / other` when called with a `Float`.


### `#add`

```ruby
quaternion.add(other)
```



Alternative to [`QuaternionAdd(q1, q2)`](/functions/raymath/Quaternion.html#quaternionadd)

Add two quaternions


### `#add!` {#add_bang}

```ruby
quaternion.add!(other)
```

- Modifies self

Alternative to [`QuaternionAdd(q1, q2)`](/functions/raymath/Quaternion.html#quaternionadd)

Add two quaternions


### `#add_value`

```ruby
quaternion.add_value(add)
```



Alternative to [`QuaternionAddValue(q, add)`](/functions/raymath/Quaternion.html#quaternionaddvalue)

Add quaternion and float value


### `#add_value!` {#add_value_bang}

```ruby
quaternion.add_value!(add)
```

- Modifies self

Alternative to [`QuaternionAddValue(q, add)`](/functions/raymath/Quaternion.html#quaternionaddvalue)

Add quaternion and float value


### `#almost_equal?` {#almost_equal_qmark}

```ruby
quaternion.almost_equal?(other)
```



Alternative to [`QuaternionEquals(p, q)`](/functions/raymath/Quaternion.html#quaternionequals)

Check whether two given quaternions are almost equal


### `#bytesize`

```ruby
quaternion.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
quaternion.copy( other_object_with_Quaternion_getters )
```



Calls `#x`, `#y`, `#z`, `#w` on the given object and writes the returned values to the corresponding attribute on self.


### `#cubic_hermite_spline`

```ruby
quaternion.cubic_hermite_spline(outTangent1, q2, inTangent2, t)
```



Alternative to [`QuaternionCubicHermiteSpline(q1, outTangent1, q2, inTangent2, t)`](/functions/raymath/Quaternion.html#quaternioncubichermitespline)

Calculate quaternion cubic spline interpolation using Cubic Hermite Spline algorithm as described in the GLTF 2.0 specification: https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#interpolation-cubic


### `#divide`

```ruby
quaternion.divide(other)
```



Alternative to [`QuaternionDivide(q1, q2)`](/functions/raymath/Quaternion.html#quaterniondivide)

Divide two quaternions


### `#divide!` {#divide_bang}

```ruby
quaternion.divide!(other)
```

- Modifies self

Alternative to [`QuaternionDivide(q1, q2)`](/functions/raymath/Quaternion.html#quaterniondivide)

Divide two quaternions


### `#invert`

```ruby
quaternion.invert
```



Alternative to [`QuaternionInvert(q)`](/functions/raymath/Quaternion.html#quaternioninvert)

Invert provided quaternion


### `#length`

```ruby
quaternion.length
```



Alternative to [`QuaternionLength(q)`](/functions/raymath/Quaternion.html#quaternionlength)

Computes the length of a quaternion


### `#lerp`

```ruby
quaternion.lerp(other, amount)
```



Alternative to [`QuaternionLerp(q1, q2, amount)`](/functions/raymath/Quaternion.html#quaternionlerp)

Calculate linear interpolation between two quaternions


### `#multiply`

```ruby
quaternion.multiply(other)
```



Alternative to [`QuaternionMultiply(q1, q2)`](/functions/raymath/Quaternion.html#quaternionmultiply)

Calculate two quaternion multiplication


### `#multiply!` {#multiply_bang}

```ruby
quaternion.multiply!(other)
```

- Modifies self

Alternative to [`QuaternionMultiply(q1, q2)`](/functions/raymath/Quaternion.html#quaternionmultiply)

Calculate two quaternion multiplication


### `#nlerp`

```ruby
quaternion.nlerp(other, amount)
```



Alternative to [`QuaternionNlerp(q1, q2, amount)`](/functions/raymath/Quaternion.html#quaternionnlerp)

Calculate slerp-optimized interpolation between two quaternions


### `#normalize`

```ruby
quaternion.normalize
```



Alternative to [`QuaternionNormalize(q)`](/functions/raymath/Quaternion.html#quaternionnormalize)

Normalize provided quaternion


### `#normalize!` {#normalize_bang}

```ruby
quaternion.normalize!
```

- Modifies self

Alternative to [`QuaternionNormalize(q)`](/functions/raymath/Quaternion.html#quaternionnormalize)

Normalize provided quaternion


### `#scale`

```ruby
quaternion.scale(scalar)
```



Alternative to [`QuaternionScale(q, mul)`](/functions/raymath/Quaternion.html#quaternionscale)

Scale quaternion by float value


### `#scale!` {#scale_bang}

```ruby
quaternion.scale!(scalar)
```

- Modifies self

Alternative to [`QuaternionScale(q, mul)`](/functions/raymath/Quaternion.html#quaternionscale)

Scale quaternion by float value


### `#set`

```ruby
quaternion.set()
```



Writes the given args to self, similar to `.new`


### `#slerp`

```ruby
quaternion.slerp(other, amount)
```



Alternative to [`QuaternionSlerp(q1, q2, amount)`](/functions/raymath/Quaternion.html#quaternionslerp)

Calculates spherical linear interpolation between two quaternions


### `#subtract`

```ruby
quaternion.subtract(other)
```



Alternative to [`QuaternionSubtract(q1, q2)`](/functions/raymath/Quaternion.html#quaternionsubtract)

Subtract two quaternions


### `#subtract!` {#subtract_bang}

```ruby
quaternion.subtract!(other)
```

- Modifies self

Alternative to [`QuaternionSubtract(q1, q2)`](/functions/raymath/Quaternion.html#quaternionsubtract)

Subtract two quaternions


### `#subtract_value`

```ruby
quaternion.subtract_value(sub)
```



Alternative to [`QuaternionSubtractValue(q, sub)`](/functions/raymath/Quaternion.html#quaternionsubtractvalue)

Subtract quaternion and float value


### `#subtract_value!` {#subtract_value_bang}

```ruby
quaternion.subtract_value!(sub)
```

- Modifies self

Alternative to [`QuaternionSubtractValue(q, sub)`](/functions/raymath/Quaternion.html#quaternionsubtractvalue)

Subtract quaternion and float value


### `#to_a`

```ruby
quaternion.to_a
```



Returns `[x, y, z, w]`

### `#to_ary`

```ruby
quaternion.to_ary
```



Alias for [`to_a`](#to_a)

### `#to_euler`

```ruby
quaternion.to_euler
```



Alternative to [`QuaternionToEuler(q)`](/functions/raymath/Quaternion.html#quaterniontoeuler)

Get the Euler angles equivalent to quaternion (roll, pitch, yaw)<br>NOTE: Angles are returned in a Vector3 struct in radians


### `#to_matrix`

```ruby
quaternion.to_matrix
```



Alternative to [`QuaternionToMatrix(q)`](/functions/raymath/Quaternion.html#quaterniontomatrix)

Get a matrix for a given quaternion


### `#to_raylib_carray`

```ruby
quaternion.to_raylib_carray
```



Returns a `Raylib::CArray::Float` of size 4 based on `#to_a`.


### `#transform`

```ruby
quaternion.transform(mat)
```



Alternative to [`QuaternionTransform(q, mat)`](/functions/raymath/Quaternion.html#quaterniontransform)

Transform a quaternion given a transformation matrix


### `#w`

```ruby
quaternion.w
```



Get field `w` of `struct Quaternion`




### `#w=` {#w_equals}

```ruby
quaternion.w = new_value
```



Set field `w` of `struct Quaternion` to `new_value`




### `#x`

```ruby
quaternion.x
```



Get field `x` of `struct Quaternion`




### `#x=` {#x_equals}

```ruby
quaternion.x = new_value
```



Set field `x` of `struct Quaternion` to `new_value`




### `#y`

```ruby
quaternion.y
```



Get field `y` of `struct Quaternion`




### `#y=` {#y_equals}

```ruby
quaternion.y = new_value
```



Set field `y` of `struct Quaternion` to `new_value`




### `#z`

```ruby
quaternion.z
```



Get field `z` of `struct Quaternion`




### `#z=` {#z_equals}

```ruby
quaternion.z = new_value
```



Set field `z` of `struct Quaternion` to `new_value`



