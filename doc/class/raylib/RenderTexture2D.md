# RenderTexture2D (raylib)

### Class Method List

[`initialize_params`](#rendertexture2dinitialize_params), [`load`](#rendertexture2dload), [`new`](#rendertexture2dnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`depth`](#depth), [`depth=`](#depth_equals), [`id`](#id), [`id=`](#id_equals), [`set`](#set), [`texture`](#texture), [`texture=`](#texture_equals), [`unload!`](#unload_bang), [`valid?`](#valid_qmark)

## Class Methods

### `RenderTexture2D.initialize_params`

```ruby
RenderTexture2D.initialize_params
```



Returns `[:id, :texture, :depth]`


### `RenderTexture2D.load`

```ruby
RenderTexture2D.load(width, height)
```



Alternative to [`LoadRenderTexture(width, height)`](/functions/raylib/rtextures.html#loadrendertexture)

Load texture for rendering (framebuffer)


### `RenderTexture2D.new`

```ruby
RenderTexture2D.new()
RenderTexture2D.new(id, texture, depth)
RenderTexture2D.new([id, texture, depth])
RenderTexture2D.new(id: ..., texture: ..., depth: ...)
```



Create a new `RenderTexture2D`



## Instance Methods

### `#bytesize`

```ruby
rendertexture2d.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
rendertexture2d.copy( other_object_with_RenderTexture2D_getters )
```



Calls `#id`, `#texture`, `#depth` on the given object and writes the returned values to the corresponding attribute on self.


### `#depth`

```ruby
rendertexture2d.depth
```



Get field `depth` of `struct RenderTexture2D`

Depth buffer attachment texture


### `#depth=` {#depth_equals}

```ruby
rendertexture2d.depth = new_value
```



Set field `depth` of `struct RenderTexture2D` to `new_value`

Depth buffer attachment texture


### `#id`

```ruby
rendertexture2d.id
```



Get field `id` of `struct RenderTexture2D`

OpenGL framebuffer object id


### `#id=` {#id_equals}

```ruby
rendertexture2d.id = new_value
```



Set field `id` of `struct RenderTexture2D` to `new_value`

OpenGL framebuffer object id


### `#set`

```ruby
rendertexture2d.set()
```



Writes the given args to self, similar to `.new`


### `#texture`

```ruby
rendertexture2d.texture
```



Get field `texture` of `struct RenderTexture2D`

Color buffer attachment texture


### `#texture=` {#texture_equals}

```ruby
rendertexture2d.texture = new_value
```



Set field `texture` of `struct RenderTexture2D` to `new_value`

Color buffer attachment texture


### `#unload!` {#unload_bang}

```ruby
rendertexture2d.unload!
```



Alternative to [`UnloadRenderTexture(target)`](/functions/raylib/rtextures.html#unloadrendertexture)

Unload render texture from GPU memory (VRAM)


### `#valid?` {#valid_qmark}

```ruby
rendertexture2d.valid?
```



Alternative to [`IsRenderTextureValid(target)`](/functions/raylib/rtextures.html#isrendertexturevalid)

Check if render texture is valid (loaded in GPU)

