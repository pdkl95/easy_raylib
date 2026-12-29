# Rectangle (raylib)

### Class Method List

[`initialize_params`](#rectangleinitialize_params), [`new`](#rectanglenew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`height`](#height), [`height=`](#height_equals), [`position`](#position), [`position=`](#position_equals), [`set`](#set), [`size`](#size), [`size=`](#size_equals), [`to_a`](#to_a), [`width`](#width), [`width=`](#width_equals), [`x`](#x), [`x=`](#x_equals), [`y`](#y), [`y=`](#y_equals)

## Class Methods

### `Rectangle.initialize_params`

```ruby
Rectangle.initialize_params
```



Returns `[:x, :y, :width, :height]`


### `Rectangle.new`

```ruby
Rectangle.new()
Rectangle.new(x, y, width, height)
Rectangle.new([x, y, width, height])
Rectangle.new(x: Float, y: Float, width: Float, height: Float, position: Vector2, size: Vector2)
```



Create a new `Rectangle`



## Instance Methods

### `#bytesize`

```ruby
rectangle.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
rectangle.copy( other_object_with_Rectangle_getters )
```



Calls `#x`, `#y`, `#width`, `#height` on the given object and writes the returned values to the corresponding attribute on self.


### `#height`

```ruby
rectangle.height
```



Get field `height` of `struct Rectangle`




### `#height=` {#height_equals}

```ruby
rectangle.height = new_value
```



Set field `height` of `struct Rectangle` to `new_value`




### `#position`

```ruby
rectangle.position
```



Returns a [`Vector2`](../raymath/Vector2.md) containing `[x, y]`.


### `#position=` {#position_equals}

```ruby
rectangle.position = new_value
```



Accepts a [`Vector2`](../raymath/Vector2.md) which is used to set `x` and `y`.


### `#set`

```ruby
rectangle.set()
```



Writes the given args to self, similar to `.new`


### `#size`

```ruby
rectangle.size
```



Returns a [`Vector2`](../raymath/Vector2.md) containing `[width, height]`.


### `#size=` {#size_equals}

```ruby
rectangle.size = new_value
```



Accepts a [`Vector2`](../raymath/Vector2.md) which is used to set `width` and `height`.


### `#to_a`

```ruby
rectangle.to_a
```



Returns `[x, y, width, height]`


### `#width`

```ruby
rectangle.width
```



Get field `width` of `struct Rectangle`




### `#width=` {#width_equals}

```ruby
rectangle.width = new_value
```



Set field `width` of `struct Rectangle` to `new_value`




### `#x`

```ruby
rectangle.x
```



Get field `x` of `struct Rectangle`




### `#x=` {#x_equals}

```ruby
rectangle.x = new_value
```



Set field `x` of `struct Rectangle` to `new_value`




### `#y`

```ruby
rectangle.y
```



Get field `y` of `struct Rectangle`




### `#y=` {#y_equals}

```ruby
rectangle.y = new_value
```



Set field `y` of `struct Rectangle` to `new_value`



