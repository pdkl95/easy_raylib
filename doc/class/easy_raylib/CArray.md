# CArray (easy_raylib)

Common `CArray` methods. <br><br>For more information about `CArray`, see the [CArray notes](/c_arrays.md).

### Class Method List

[`find_carray_class`](#carrayfind_carray_class)

### Instance Method List

[`+`](#op_plus), [`binary_string`](#binary_string), [`copy_elements`](#copy_elements), [`element_size`](#element_size), [`length`](#length), [`memory_owner`](#memory_owner), [`size`](#size), [`slice`](#slice), [`to_a`](#to_a), [`to_a_subseq`](#to_a_subseq)

## Class Methods

### `CArray.find_carray_class`

```ruby
CArray.find_carray_class(klass)
```



Returns the typed `CArray` subclass for the given `klass`. `Raylib::CArray::CLASS_MAP` has all available mappings.



## Instance Methods

### `#+` {#op_plus}

```ruby
result = carray + other
```



Parameter `other` must be an `Integer`. Simulates C pointer math by returning a [`slice`](#slice) offset by `other` elememts. `carray + 4` is equivalent to `carray.slice(4, carray.length - 4)`.


### `#binary_string`

```ruby
carray.binary_string
```



Returns a copy of the CArray as `String` with encoding `Encoding::BINARY`


### `#copy_elements`

```ruby
carray.copy_elements(src, src_index, num_elements, dst_index)
```



Copy `num_elements` from `src` starting at element `src_index` onto `self` starging at element `dst_index`


### `#element_size`

```ruby
carray.element_size
```



Returns the size (in bytes) used by a simgle element.


### `#length`

```ruby
carray.length
```



Returns the number of elements in the `CArray`.


### `#memory_owner`

```ruby
carray.memory_owner
```



If `self` is a derived `CArray` object like a [`#slice`](#slice), this method returns the parent object that contains the actual allocated memory.<br><br>Returns `nil` if `self` holds its own memory.


### `#size`

```ruby
carray.size
```



Returns the size (in bytes) used by the array elements. Equivalent to `carray.length * carray.element_size`.

### `#bytesize`

```ruby
carray.bytesize
```



Alias for [`size`](#size)

### `#slice`

```ruby
carray.slice(offset, length)
```



Returnes a CArray derived from `self` starting from the element at index `offset` and continuing for `length` elements. The memory of the array is *not* copied!


### `#to_a`

```ruby
carray.to_a
```



Returns the same elements in a regular ruby `Array`. Note that new `Array` elements _are the same_ elements in the original `CArray`.

### `#to_ary`

```ruby
carray.to_ary
```



Alias for [`to_a`](#to_a)

### `#to_a_subseq`

```ruby
carray.to_a_subseq(beg, len)
```



Returns a subsequence of [`#to_a`](#to_a) with length `len` starting at index `beg`. (`beg` + `len`) should not be larger than [`#length`](#length). Note that new `Array` elements _are the same_ elements in the original `CArray`.

