# GlyphInfo (raylib)

### Class Method List

[`initialize_params`](#glyphinfoinitialize_params), [`new`](#glyphinfonew)

### Instance Method List

[`advanceX`](#advancex), [`advanceX=`](#advancex_equals), [`bytesize`](#bytesize), [`copy`](#copy), [`image`](#image), [`image=`](#image_equals), [`offsetX`](#offsetx), [`offsetX=`](#offsetx_equals), [`offsetY`](#offsety), [`offsetY=`](#offsety_equals), [`set`](#set), [`value`](#value), [`value=`](#value_equals)

## Class Methods

### `GlyphInfo.initialize_params`

```ruby
GlyphInfo.initialize_params
```



Returns `[:value, :offsetX, :offsetY, :advanceX, :image]`


### `GlyphInfo.new`

```ruby
GlyphInfo.new()
GlyphInfo.new(value, offsetX, offsetY, advanceX, image)
GlyphInfo.new([value, offsetX, offsetY, advanceX, image])
GlyphInfo.new(value: Integer, offsetX: Integer, offsetY: Integer, advanceX: Integer, image: Image)
```



Create a new `GlyphInfo`



## Instance Methods

### `#advanceX`

```ruby
glyphinfo.advanceX
```



Get field `advanceX` of `struct GlyphInfo`

Character advance position X


### `#advanceX=` {#advancex_equals}

```ruby
glyphinfo.advanceX = new_value
```



Set field `advanceX` of `struct GlyphInfo` to `new_value`

Character advance position X


### `#bytesize`

```ruby
glyphinfo.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
glyphinfo.copy( other_object_with_GlyphInfo_getters )
```



Calls `#value`, `#offsetX`, `#offsetY`, `#advanceX`, `#image` on the given object and writes the returned values to the corresponding attribute on self.


### `#image`

```ruby
glyphinfo.image
```



Get field `image` of `struct GlyphInfo`

Character image data


### `#image=` {#image_equals}

```ruby
glyphinfo.image = new_value
```



Set field `image` of `struct GlyphInfo` to `new_value`

Character image data


### `#offsetX`

```ruby
glyphinfo.offsetX
```



Get field `offsetX` of `struct GlyphInfo`

Character offset X when drawing


### `#offsetX=` {#offsetx_equals}

```ruby
glyphinfo.offsetX = new_value
```



Set field `offsetX` of `struct GlyphInfo` to `new_value`

Character offset X when drawing


### `#offsetY`

```ruby
glyphinfo.offsetY
```



Get field `offsetY` of `struct GlyphInfo`

Character offset Y when drawing


### `#offsetY=` {#offsety_equals}

```ruby
glyphinfo.offsetY = new_value
```



Set field `offsetY` of `struct GlyphInfo` to `new_value`

Character offset Y when drawing


### `#set`

```ruby
glyphinfo.set()
```



Writes the given args to self, similar to `.new`


### `#value`

```ruby
glyphinfo.value
```



Get field `value` of `struct GlyphInfo`

Character value (Unicode)


### `#value=` {#value_equals}

```ruby
glyphinfo.value = new_value
```



Set field `value` of `struct GlyphInfo` to `new_value`

Character value (Unicode)

