# BoundingBox (raylib)

### Class Method List

[`initialize_params`](#boundingboxinitialize_params), [`new`](#boundingboxnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`max`](#max), [`max=`](#max_equals), [`min`](#min), [`min=`](#min_equals), [`set`](#set)

## Class Methods

### `BoundingBox.initialize_params`

```ruby
BoundingBox.initialize_params
```



Returns `[:min, :max]`


### `BoundingBox.new`

```ruby
BoundingBox.new()
BoundingBox.new(min, max)
BoundingBox.new([min, max])
BoundingBox.new(min: Vector3, max: Vector3)
```



Create a new `BoundingBox`



## Instance Methods

### `#bytesize`

```ruby
boundingbox.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
boundingbox.copy( other_object_with_BoundingBox_getters )
```



Calls `#min`, `#max` on the given object and writes the returned values to the corresponding attribute on self.


### `#max`

```ruby
boundingbox.max
```



Get field `max` of `struct BoundingBox`

Maximum vertex box-corner


### `#max=` {#max_equals}

```ruby
boundingbox.max = new_value
```



Set field `max` of `struct BoundingBox` to `new_value`

Maximum vertex box-corner


### `#min`

```ruby
boundingbox.min
```



Get field `min` of `struct BoundingBox`

Minimum vertex box-corner


### `#min=` {#min_equals}

```ruby
boundingbox.min = new_value
```



Set field `min` of `struct BoundingBox` to `new_value`

Minimum vertex box-corner


### `#set`

```ruby
boundingbox.set()
```



Writes the given args to self, similar to `.new`

