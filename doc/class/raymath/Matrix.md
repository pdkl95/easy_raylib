# Matrix (raymath)

### Class Method List

[`frustum`](#matrixfrustum), [`identity`](#matrixidentity), [`initialize_params`](#matrixinitialize_params), [`look_at`](#matrixlook_at), [`ortho`](#matrixortho), [`perspective`](#matrixperspective), [`rotate`](#matrixrotate), [`rotateX`](#matrixrotatex), [`rotateXYZ`](#matrixrotatexyz), [`rotateY`](#matrixrotatey), [`rotateZ`](#matrixrotatez), [`rotateZYX`](#matrixrotatezyx), [`scale`](#matrixscale), [`translate`](#matrixtranslate), [`new`](#matrixnew)

### Instance Method List

[`*`](#op_star), [`[]`](#op_bracket), [`[]=`](#op_bracket_equals), [`add`](#add), [`bytesize`](#bytesize), [`cols`](#cols), [`copy`](#copy), [`determinant`](#determinant), [`invert`](#invert), [`m0`](#m0), [`m0=`](#m0_equals), [`m1`](#m1), [`m10`](#m10), [`m10=`](#m10_equals), [`m11`](#m11), [`m11=`](#m11_equals), [`m12`](#m12), [`m12=`](#m12_equals), [`m13`](#m13), [`m13=`](#m13_equals), [`m14`](#m14), [`m14=`](#m14_equals), [`m15`](#m15), [`m15=`](#m15_equals), [`m1=`](#m1_equals), [`m2`](#m2), [`m2=`](#m2_equals), [`m3`](#m3), [`m3=`](#m3_equals), [`m4`](#m4), [`m4=`](#m4_equals), [`m5`](#m5), [`m5=`](#m5_equals), [`m6`](#m6), [`m6=`](#m6_equals), [`m7`](#m7), [`m7=`](#m7_equals), [`m8`](#m8), [`m8=`](#m8_equals), [`m9`](#m9), [`m9=`](#m9_equals), [`multiply`](#multiply), [`multiply_value`](#multiply_value), [`rows`](#rows), [`set`](#set), [`subtract`](#subtract), [`to_a`](#to_a), [`to_raylib_carray`](#to_raylib_carray), [`trace`](#trace), [`transpose`](#transpose)

## Class Methods

### `Matrix.frustum`

```ruby
Matrix.frustum(left, right, bottom, top, nearPlane, farPlane)
```



Alternative to [`MatrixFrustum(left, right, bottom, top, nearPlane, farPlane)`](/functions/raymath/Matrix.html#matrixfrustum)

Get perspective projection matrix


### `Matrix.identity`

```ruby
Matrix.identity
```



Alternative to [`MatrixIdentity()`](/functions/raymath/Matrix.html#matrixidentity)

Get identity matrix


### `Matrix.initialize_params`

```ruby
Matrix.initialize_params
```



Returns `[:m0, :m1, :m2, :m3, :m4, :m5, :m6, :m7, :m8, :m9, :m10, :m11, :m12, :m13, :m14, :m15]`


### `Matrix.look_at`

```ruby
Matrix.look_at(eye, target, up)
```



Alternative to [`MatrixLookAt(eye, target, up)`](/functions/raymath/Matrix.html#matrixlookat)

Get camera look-at matrix (view matrix)


### `Matrix.ortho`

```ruby
Matrix.ortho(left, right, bottom, top, nearPlane, farPlane)
```



Alternative to [`MatrixOrtho(left, right, bottom, top, nearPlane, farPlane)`](/functions/raymath/Matrix.html#matrixortho)

Get orthographic projection matrix


### `Matrix.perspective`

```ruby
Matrix.perspective(fovY, aspect, nearPlane, farPlane)
```



Alternative to [`MatrixPerspective(fovY, aspect, nearPlane, farPlane)`](/functions/raymath/Matrix.html#matrixperspective)

Get perspective projection matrix<br>NOTE: Fovy angle must be provided in radians


### `Matrix.rotate`

```ruby
Matrix.rotate(axis, angle)
```



Alternative to [`MatrixRotate(axis, angle)`](/functions/raymath/Matrix.html#matrixrotate)

Create rotation matrix from axis and angle<br>NOTE: Angle should be provided in radians


### `Matrix.rotateX`

```ruby
Matrix.rotateX(angle)
```



Alternative to [`MatrixRotateX(angle)`](/functions/raymath/Matrix.html#matrixrotatex)

Get x-rotation matrix<br>NOTE: Angle must be provided in radians


### `Matrix.rotateXYZ`

```ruby
Matrix.rotateXYZ(angle)
```



Alternative to [`MatrixRotateXYZ(angle)`](/functions/raymath/Matrix.html#matrixrotatexyz)

Get xyz-rotation matrix<br>NOTE: Angle must be provided in radians


### `Matrix.rotateY`

```ruby
Matrix.rotateY(angle)
```



Alternative to [`MatrixRotateY(angle)`](/functions/raymath/Matrix.html#matrixrotatey)

Get y-rotation matrix<br>NOTE: Angle must be provided in radians


### `Matrix.rotateZ`

```ruby
Matrix.rotateZ(angle)
```



Alternative to [`MatrixRotateZ(angle)`](/functions/raymath/Matrix.html#matrixrotatez)

Get z-rotation matrix<br>NOTE: Angle must be provided in radians


### `Matrix.rotateZYX`

```ruby
Matrix.rotateZYX(angle)
```



Alternative to [`MatrixRotateZYX(angle)`](/functions/raymath/Matrix.html#matrixrotatezyx)

Get zyx-rotation matrix<br>NOTE: Angle must be provided in radians


### `Matrix.scale`

```ruby
Matrix.scale(x, y, z)
```



Alternative to [`MatrixScale(x, y, z)`](/functions/raymath/Matrix.html#matrixscale)

Get scaling matrix


### `Matrix.translate`

```ruby
Matrix.translate(x, y, z)
```



Alternative to [`MatrixTranslate(x, y, z)`](/functions/raymath/Matrix.html#matrixtranslate)

Get translation matrix


### `Matrix.new`

```ruby
Matrix.new()
Matrix.new(m0, m1, m2, m3, m4, m5, m6, m7, m8, m9, m10, m11, m12, m13, m14, m15)
Matrix.new([m0, m1, m2, m3, m4, m5, m6, m7, m8, m9, m10, m11, m12, m13, m14, m15])
```



Create a new `Matrix`



## Instance Methods

### `#*` {#op_star}

```ruby
result = matrix * other
```



Calls [`#multiply`](#multiply) when called with an object that `respond_to?` the methods `#m0`, `#m1`, `#m2`, `#m3`, `#m4`, `#m5`, `#m6`, `#m7`, `#m8`, `#m9`, `#m10`, `#m11`, `#m12`, `#m13`, `#m14`, `#m15`.

Calls [`#scale`](#scale) when called with a `Float`.


### `#[]` {#op_bracket}

```ruby
matrix[index]
```



Get the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_).


### `#[]=` {#op_bracket_equals}

```ruby
matrix[index] = new_value
```



Set the `index` value in the vector (where 0 is `.x`, 1 is `.y`, _etc_) to `new_value`.


### `#add`

```ruby
matrix.add(other)
```



Alternative to [`MatrixAdd(left, right)`](/functions/raymath/Matrix.html#matrixadd)

Add two matrices

### `#+` {#op_plus}

```ruby
result = matrix + other
```



Alias for [`add`](#add)

### `#bytesize`

```ruby
matrix.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#cols`

```ruby
matrix.cols
```



Returns `m0..m15` as an `Array` of Arrays arraynged as column vectors.


### `#copy`

```ruby
matrix.copy( other_object_with_Matrix_getters )
```



Calls `#m0`, `#m1`, `#m2`, `#m3`, `#m4`, `#m5`, `#m6`, `#m7`, `#m8`, `#m9`, `#m10`, `#m11`, `#m12`, `#m13`, `#m14`, `#m15` on the given object and writes the returned values to the corresponding attribute on self.


### `#determinant`

```ruby
matrix.determinant
```



Alternative to [`MatrixDeterminant(mat)`](/functions/raymath/Matrix.html#matrixdeterminant)

Compute matrix determinant


### `#invert`

```ruby
matrix.invert
```



Alternative to [`MatrixInvert(mat)`](/functions/raymath/Matrix.html#matrixinvert)

Invert provided matrix


### `#m0`

```ruby
matrix.m0
```



Get field `m0` of `struct Matrix`

Matrix first row (4 components)


### `#m0=` {#m0_equals}

```ruby
matrix.m0 = new_value
```



Set field `m0` of `struct Matrix` to `new_value`

Matrix first row (4 components)


### `#m1`

```ruby
matrix.m1
```



Get field `m1` of `struct Matrix`

Matrix second row (4 components)


### `#m10`

```ruby
matrix.m10
```



Get field `m10` of `struct Matrix`

Matrix third row (4 components)


### `#m10=` {#m10_equals}

```ruby
matrix.m10 = new_value
```



Set field `m10` of `struct Matrix` to `new_value`

Matrix third row (4 components)


### `#m11`

```ruby
matrix.m11
```



Get field `m11` of `struct Matrix`

Matrix fourth row (4 components)


### `#m11=` {#m11_equals}

```ruby
matrix.m11 = new_value
```



Set field `m11` of `struct Matrix` to `new_value`

Matrix fourth row (4 components)


### `#m12`

```ruby
matrix.m12
```



Get field `m12` of `struct Matrix`

Matrix first row (4 components)


### `#m12=` {#m12_equals}

```ruby
matrix.m12 = new_value
```



Set field `m12` of `struct Matrix` to `new_value`

Matrix first row (4 components)


### `#m13`

```ruby
matrix.m13
```



Get field `m13` of `struct Matrix`

Matrix second row (4 components)


### `#m13=` {#m13_equals}

```ruby
matrix.m13 = new_value
```



Set field `m13` of `struct Matrix` to `new_value`

Matrix second row (4 components)


### `#m14`

```ruby
matrix.m14
```



Get field `m14` of `struct Matrix`

Matrix third row (4 components)


### `#m14=` {#m14_equals}

```ruby
matrix.m14 = new_value
```



Set field `m14` of `struct Matrix` to `new_value`

Matrix third row (4 components)


### `#m15`

```ruby
matrix.m15
```



Get field `m15` of `struct Matrix`

Matrix fourth row (4 components)


### `#m15=` {#m15_equals}

```ruby
matrix.m15 = new_value
```



Set field `m15` of `struct Matrix` to `new_value`

Matrix fourth row (4 components)


### `#m1=` {#m1_equals}

```ruby
matrix.m1 = new_value
```



Set field `m1` of `struct Matrix` to `new_value`

Matrix second row (4 components)


### `#m2`

```ruby
matrix.m2
```



Get field `m2` of `struct Matrix`

Matrix third row (4 components)


### `#m2=` {#m2_equals}

```ruby
matrix.m2 = new_value
```



Set field `m2` of `struct Matrix` to `new_value`

Matrix third row (4 components)


### `#m3`

```ruby
matrix.m3
```



Get field `m3` of `struct Matrix`

Matrix fourth row (4 components)


### `#m3=` {#m3_equals}

```ruby
matrix.m3 = new_value
```



Set field `m3` of `struct Matrix` to `new_value`

Matrix fourth row (4 components)


### `#m4`

```ruby
matrix.m4
```



Get field `m4` of `struct Matrix`

Matrix first row (4 components)


### `#m4=` {#m4_equals}

```ruby
matrix.m4 = new_value
```



Set field `m4` of `struct Matrix` to `new_value`

Matrix first row (4 components)


### `#m5`

```ruby
matrix.m5
```



Get field `m5` of `struct Matrix`

Matrix second row (4 components)


### `#m5=` {#m5_equals}

```ruby
matrix.m5 = new_value
```



Set field `m5` of `struct Matrix` to `new_value`

Matrix second row (4 components)


### `#m6`

```ruby
matrix.m6
```



Get field `m6` of `struct Matrix`

Matrix third row (4 components)


### `#m6=` {#m6_equals}

```ruby
matrix.m6 = new_value
```



Set field `m6` of `struct Matrix` to `new_value`

Matrix third row (4 components)


### `#m7`

```ruby
matrix.m7
```



Get field `m7` of `struct Matrix`

Matrix fourth row (4 components)


### `#m7=` {#m7_equals}

```ruby
matrix.m7 = new_value
```



Set field `m7` of `struct Matrix` to `new_value`

Matrix fourth row (4 components)


### `#m8`

```ruby
matrix.m8
```



Get field `m8` of `struct Matrix`

Matrix first row (4 components)


### `#m8=` {#m8_equals}

```ruby
matrix.m8 = new_value
```



Set field `m8` of `struct Matrix` to `new_value`

Matrix first row (4 components)


### `#m9`

```ruby
matrix.m9
```



Get field `m9` of `struct Matrix`

Matrix second row (4 components)


### `#m9=` {#m9_equals}

```ruby
matrix.m9 = new_value
```



Set field `m9` of `struct Matrix` to `new_value`

Matrix second row (4 components)


### `#multiply`

```ruby
matrix.multiply(scalar)
```



Alternative to [`MatrixMultiply(left, right)`](/functions/raymath/Matrix.html#matrixmultiply)

Get two matrix multiplication<br>NOTE: When multiplying matrices... the order matters!


### `#multiply_value`

```ruby
matrix.multiply_value(scalar)
```



Alternative to [`MatrixMultiplyValue(left, value)`](/functions/raymath/Matrix.html#matrixmultiplyvalue)

Multiply matrix components by value


### `#rows`

```ruby
matrix.rows
```



Returns `m0..m15` as an `Array` of Arrays arraynged as row vectors.


### `#set`

```ruby
matrix.set()
```



Writes the given args to self, similar to `.new`


### `#subtract`

```ruby
matrix.subtract(other)
```



Alternative to [`MatrixSubtract(left, right)`](/functions/raymath/Matrix.html#matrixsubtract)

Subtract two matrices (left - right)

### `#-` {#op_minus}

```ruby
result = matrix - other
```



Alias for [`subtract`](#subtract)

### `#to_a`

```ruby
matrix.to_a
```



Returns `m0..m15` as an `Array`.

### `#to_ary`

```ruby
matrix.to_ary
```



Alias for [`to_a`](#to_a)

### `#to_raylib_carray`

```ruby
matrix.to_raylib_carray
```



Returns a `Raylib::CArray::Float` of size 16 based on `#to_a`.


### `#trace`

```ruby
matrix.trace
```



Alternative to [`MatrixTrace(mat)`](/functions/raymath/Matrix.html#matrixtrace)

Get the trace of the matrix (sum of the values along the diagonal)


### `#transpose`

```ruby
matrix.transpose
```



Alternative to [`MatrixTranspose(mat)`](/functions/raymath/Matrix.html#matrixtranspose)

Transposes provided matrix

