# Texture2D (raylib)

### Class Method List

[`initialize_params`](#texture2dinitialize_params), [`load`](#texture2dload), [`load_from_image`](#texture2dload_from_image), [`new`](#texture2dnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`format`](#format), [`format=`](#format_equals), [`format_name`](#format_name), [`gen_mipmaps!`](#gen_mipmaps_bang), [`height`](#height), [`height=`](#height_equals), [`id`](#id), [`id=`](#id_equals), [`mipmaps`](#mipmaps), [`mipmaps=`](#mipmaps_equals), [`set`](#set), [`set_filter!`](#set_filter_bang), [`set_wrap!`](#set_wrap_bang), [`to_rectangle`](#to_rectangle), [`unload!`](#unload_bang), [`valid?`](#valid_qmark), [`width`](#width), [`width=`](#width_equals)

## Class Methods

### `Texture2D.initialize_params`

```ruby
Texture2D.initialize_params
```



Returns `[:id, :width, :height, :mipmaps, :format]`


### `Texture2D.load`

```ruby
Texture2D.load(filename)
```



Alternative to [`LoadTexture(fileName)`](/functions/raylib/rtextures.html#loadtexture)

Load texture from file into GPU memory (VRAM)


### `Texture2D.load_from_image`

```ruby
Texture2D.load_from_image(image)
```



Alternative to [`LoadTextureFromImage(image)`](/functions/raylib/rtextures.html#loadtexturefromimage)

Load texture from image data


### `Texture2D.new`

```ruby
Texture2D.new()
Texture2D.new(id, width, height, mipmaps, format)
Texture2D.new([id, width, height, mipmaps, format])
Texture2D.new(id: ..., width: ..., height: ..., mipmaps: ..., format: ...)
```



Create a new `Texture2D`



## Instance Methods

### `#bytesize`

```ruby
texture2d.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
texture2d.copy( other_object_with_Texture2D_getters )
```



Calls `#id`, `#width`, `#height`, `#mipmaps`, `#format` on the given object and writes the returned values to the corresponding attribute on self.


### `#format`

```ruby
texture2d.format
```



Get field `format` of `struct Texture2D`

Data format (PixelFormat type)


### `#format=` {#format_equals}

```ruby
texture2d.format = new_value
```



Set field `format` of `struct Texture2D` to `new_value`

Data format (PixelFormat type)


### `#format_name`

```ruby
texture2d.format_name
```



Returns the `String` name of the [`#format`](#format).


### `#gen_mipmaps!` {#gen_mipmaps_bang}

```ruby
texture2d.gen_mipmaps!
```



Alternative to [`GenTextureMipmaps(texture)`](/functions/raylib/rtextures.html#gentexturemipmaps)

Generate GPU mipmaps for a texture


### `#height`

```ruby
texture2d.height
```



Get field `height` of `struct Texture2D`

Texture base height


### `#height=` {#height_equals}

```ruby
texture2d.height = new_value
```



Set field `height` of `struct Texture2D` to `new_value`

Texture base height


### `#id`

```ruby
texture2d.id
```



Get field `id` of `struct Texture2D`

OpenGL texture id


### `#id=` {#id_equals}

```ruby
texture2d.id = new_value
```



Set field `id` of `struct Texture2D` to `new_value`

OpenGL texture id


### `#mipmaps`

```ruby
texture2d.mipmaps
```



Get field `mipmaps` of `struct Texture2D`

Mipmap levels, 1 by default


### `#mipmaps=` {#mipmaps_equals}

```ruby
texture2d.mipmaps = new_value
```



Set field `mipmaps` of `struct Texture2D` to `new_value`

Mipmap levels, 1 by default


### `#set`

```ruby
texture2d.set()
```



Writes the given args to self, similar to `.new`


### `#set_filter!` {#set_filter_bang}

```ruby
texture2d.set_filter!(filter)
```



Alternative to [`SetTextureFilter(texture, filter)`](/functions/raylib/rtextures.html#settexturefilter)

Set texture scaling filter mode


### `#set_wrap!` {#set_wrap_bang}

```ruby
texture2d.set_wrap!(wrap)
```



Alternative to [`SetTextureWrap(texture, wrap)`](/functions/raylib/rtextures.html#settexturewrap)

Set texture wrapping mode


### `#to_rectangle`

```ruby
texture2d.to_rectangle
```



Returns `Rectangle.new(0, 0, width, height)`


### `#unload!` {#unload_bang}

```ruby
texture2d.unload!
```



Alternative to [`UnloadTexture(texture)`](/functions/raylib/rtextures.html#unloadtexture)

Unload texture from GPU memory (VRAM)


### `#valid?` {#valid_qmark}

```ruby
texture2d.valid?
```



Alternative to [`IsTextureValid(texture)`](/functions/raylib/rtextures.html#istexturevalid)

Check if texture is valid (loaded in GPU)


### `#width`

```ruby
texture2d.width
```



Get field `width` of `struct Texture2D`

Texture base width


### `#width=` {#width_equals}

```ruby
texture2d.width = new_value
```



Set field `width` of `struct Texture2D` to `new_value`

Texture base width

