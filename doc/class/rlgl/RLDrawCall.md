# RLDrawCall (rlgl)

### Class Method List

[`new`](#rldrawcallnew)

### Instance Method List

[`mode`](#mode), [`mode=`](#mode_equals), [`textureId`](#textureid), [`textureId=`](#textureid_equals), [`vertexAlignment`](#vertexalignment), [`vertexAlignment=`](#vertexalignment_equals), [`vertexCount`](#vertexcount), [`vertexCount=`](#vertexcount_equals)

## Class Methods

### `RLDrawCall.new`

```ruby
RLDrawCall.new()
RLDrawCall.new(mode, vertexCount, vertexAlignment, textureId)
RLDrawCall.new([mode, vertexCount, vertexAlignment, textureId])
RLDrawCall.new(mode: Integer, vertexCount: Integer, vertexAlignment: Integer, textureId: UnsignedInteger)
```



Create a new `RLDrawCall`



## Instance Methods

### `#mode`

```ruby
rldrawcall.mode
```



Get field `mode` of `struct RLDrawCall`

Drawing mode: LINES, TRIANGLES, QUADS


### `#mode=` {#mode_equals}

```ruby
rldrawcall.mode = new_value
```



Set field `mode` of `struct RLDrawCall` to `new_value`

Drawing mode: LINES, TRIANGLES, QUADS


### `#textureId`

```ruby
rldrawcall.textureId
```



Get field `textureId` of `struct RLDrawCall`

Texture id to be used on the draw -> Use to create new draw call if changes


### `#textureId=` {#textureid_equals}

```ruby
rldrawcall.textureId = new_value
```



Set field `textureId` of `struct RLDrawCall` to `new_value`

Texture id to be used on the draw -> Use to create new draw call if changes


### `#vertexAlignment`

```ruby
rldrawcall.vertexAlignment
```



Get field `vertexAlignment` of `struct RLDrawCall`

Number of vertex required for index alignment (LINES, TRIANGLES)


### `#vertexAlignment=` {#vertexalignment_equals}

```ruby
rldrawcall.vertexAlignment = new_value
```



Set field `vertexAlignment` of `struct RLDrawCall` to `new_value`

Number of vertex required for index alignment (LINES, TRIANGLES)


### `#vertexCount`

```ruby
rldrawcall.vertexCount
```



Get field `vertexCount` of `struct RLDrawCall`

Number of vertex of the draw


### `#vertexCount=` {#vertexcount_equals}

```ruby
rldrawcall.vertexCount = new_value
```



Set field `vertexCount` of `struct RLDrawCall` to `new_value`

Number of vertex of the draw

