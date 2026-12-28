# Matrix2x2 (physac)

### Class Method List

[`initialize_params`](#matrix2x2initialize_params), [`new`](#matrix2x2new)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`m00`](#m00), [`m00=`](#m00_equals), [`m01`](#m01), [`m01=`](#m01_equals), [`m10`](#m10), [`m10=`](#m10_equals), [`m11`](#m11), [`m11=`](#m11_equals), [`set`](#set)

## Class Methods

### `Matrix2x2.initialize_params`

```ruby
Matrix2x2.initialize_params
```



Returns `[:m00, :m01, :m10, :m11]`


### `Matrix2x2.new`

```ruby
Matrix2x2.new()
Matrix2x2.new(m00, m01, m10, m11)
Matrix2x2.new([m00, m01, m10, m11])
Matrix2x2.new(m00: Float, m01: Float, m10: Float, m11: Float)
```



Create a new `Matrix2x2`



## Instance Methods

### `#bytesize`

```ruby
matrix2x2.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
matrix2x2.copy( other_object_with_Matrix2x2_getters )
```



Calls `#m00`, `#m01`, `#m10`, `#m11` on the given object and writes the returned values to the corresponding attribute on self.


### `#m00`

```ruby
matrix2x2.m00
```



Get field `m00` of `struct Matrix2x2`




### `#m00=` {#m00_equals}

```ruby
matrix2x2.m00 = new_value
```



Set field `m00` of `struct Matrix2x2` to `new_value`




### `#m01`

```ruby
matrix2x2.m01
```



Get field `m01` of `struct Matrix2x2`




### `#m01=` {#m01_equals}

```ruby
matrix2x2.m01 = new_value
```



Set field `m01` of `struct Matrix2x2` to `new_value`




### `#m10`

```ruby
matrix2x2.m10
```



Get field `m10` of `struct Matrix2x2`




### `#m10=` {#m10_equals}

```ruby
matrix2x2.m10 = new_value
```



Set field `m10` of `struct Matrix2x2` to `new_value`




### `#m11`

```ruby
matrix2x2.m11
```



Get field `m11` of `struct Matrix2x2`




### `#m11=` {#m11_equals}

```ruby
matrix2x2.m11 = new_value
```



Set field `m11` of `struct Matrix2x2` to `new_value`




### `#set`

```ruby
matrix2x2.set()
```



Writes the given args to self, similar to `.new`

