# ColorHSV (raylib)

Color as 3 floats in Hue, Saturation, Value format. Accepted by most functions that expect a [`Color`](../raylib/Color.md).

### Class Method List

[`initialize_params`](#colorhsvinitialize_params), [`new`](#colorhsvnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`h`](#h), [`h=`](#h_equals), [`s`](#s), [`s=`](#s_equals), [`set`](#set), [`to_rgb`](#to_rgb), [`to_vec3`](#to_vec3), [`v`](#v), [`v=`](#v_equals)

## Class Methods

### `ColorHSV.initialize_params`

```ruby
ColorHSV.initialize_params
```



Returns `[:h, :s, :v]`


### `ColorHSV.new`

```ruby
ColorHSV.new()
ColorHSV.new(h, s, v)
ColorHSV.new([h, s, v])
ColorHSV.new(h: Float, s: Float, v: Float)
```



Create a new `ColorHSV`



## Instance Methods

### `#bytesize`

```ruby
colorhsv.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
colorhsv.copy( other_object_with_ColorHSV_getters )
```



Calls `#h`, `#s`, `#v` on the given object and writes the returned values to the corresponding attribute on self.


### `#h`

```ruby
colorhsv.h
```



Get field `h` of `struct ColorHSV`

Hue (min: 0.0, max: 360.0)


### `#h=` {#h_equals}

```ruby
colorhsv.h = new_value
```



Set field `h` of `struct ColorHSV` to `new_value`

Hue (min: 0.0, max: 360.0)


### `#s`

```ruby
colorhsv.s
```



Get field `s` of `struct ColorHSV`

Saturation (min: 0.0, max: 1.0)


### `#s=` {#s_equals}

```ruby
colorhsv.s = new_value
```



Set field `s` of `struct ColorHSV` to `new_value`

Saturation (min: 0.0, max: 1.0)


### `#set`

```ruby
colorhsv.set()
```



Writes the given args to self, similar to `.new`


### `#to_rgb`

```ruby
colorhsv.to_rgb
```



Alternative to [`ColorFromHSV(hue, saturation, value)`](/functions/raylib/rtextures.html#colorfromhsv)

Get a Color from HSV values, hue [0..360], saturation/value [0..1]


### `#to_vec3`

```ruby
colorhsv.to_vec3
```



Returns a [`Vector3`](../raymath/Vector3.md) containing `[h, s, v]`.


### `#v`

```ruby
colorhsv.v
```



Get field `v` of `struct ColorHSV`

Value (min: 0.0, max: 1.0)


### `#v=` {#v_equals}

```ruby
colorhsv.v = new_value
```



Set field `v` of `struct ColorHSV` to `new_value`

Value (min: 0.0, max: 1.0)

