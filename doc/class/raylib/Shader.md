# Shader (raylib)

### Class Method List

[`initialize_params`](#shaderinitialize_params), [`load`](#shaderload), [`load_from_memory`](#shaderload_from_memory), [`new`](#shadernew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`get_location`](#get_location), [`get_location_attrib`](#get_location_attrib), [`id`](#id), [`id=`](#id_equals), [`locs`](#locs), [`locs=`](#locs_equals), [`set`](#set), [`set_uniform`](#set_uniform), [`unload!`](#unload_bang), [`valid?`](#valid_qmark)

## Class Methods

### `Shader.initialize_params`

```ruby
Shader.initialize_params
```



Returns `[:id, :locs]`


### `Shader.load`

```ruby
Shader.load(vsFileName, fsFileName)
```



Alternative to [`LoadShader(vsFileName, fsFileName)`](/functions/raylib/rcore.html#loadshader)

Load shader from files and bind default locations


### `Shader.load_from_memory`

```ruby
Shader.load_from_memory(vsCode, fsCode)
```



Alternative to [`LoadShaderFromMemory(vsCode, fsCode)`](/functions/raylib/rcore.html#loadshaderfrommemory)

Load shader from code strings and bind default locations


### `Shader.new`

```ruby
Shader.new()
Shader.new(id, locs)
Shader.new([id, locs])
Shader.new(id: UnsignedInteger, locs: Integer[])
```



Create a new `Shader`



## Instance Methods

### `#bytesize`

```ruby
shader.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
shader.copy( other_object_with_Shader_getters )
```



Calls `#id`, `#locs` on the given object and writes the returned values to the corresponding attribute on self.


### `#get_location`

```ruby
shader.get_location(uniformName)
```



Alternative to [`GetShaderLocation(shader, uniformName)`](/functions/raylib/rcore.html#getshaderlocation)

Get shader uniform location


### `#get_location_attrib`

```ruby
shader.get_location_attrib(attribName)
```



Alternative to [`GetShaderLocationAttrib(shader, attribName)`](/functions/raylib/rcore.html#getshaderlocationattrib)

Get shader attribute location


### `#id`

```ruby
shader.id
```



Get field `id` of `struct Shader`

Shader program id


### `#id=` {#id_equals}

```ruby
shader.id = new_value
```



Set field `id` of `struct Shader` to `new_value`

Shader program id


### `#locs`

```ruby
shader.locs
```



Get field `locs` of `struct Shader`

Shader locations array (RL_MAX_SHADER_LOCATIONS)


### `#locs=` {#locs_equals}

```ruby
shader.locs = new_value
```



Set field `locs` of `struct Shader` to `new_value`

Shader locations array (RL_MAX_SHADER_LOCATIONS)


### `#set`

```ruby
shader.set()
```



Writes the given args to self, similar to `.new`


### `#set_uniform`

```ruby
shader.set_uniform(locIndex, value, uniformType)
```



Alternative to [`SetShaderValue(shader, locIndex, value, uniformType)`](/functions/raylib/rcore.html#setshadervalue)

Set shader uniform value


### `#unload!` {#unload_bang}

```ruby
shader.unload!
```



Alternative to [`UnloadShader(shader)`](/functions/raylib/rcore.html#unloadshader)

Unload shader from GPU memory (VRAM)


### `#valid?` {#valid_qmark}

```ruby
shader.valid?
```



Alternative to [`IsShaderValid(shader)`](/functions/raylib/rcore.html#isshadervalid)

Check if shader is valid (loaded on GPU)

