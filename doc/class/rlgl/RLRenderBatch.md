# RLRenderBatch (rlgl)

### Class Method List

[`new`](#rlrenderbatchnew)

### Instance Method List

[`bufferCount`](#buffercount), [`bufferCount=`](#buffercount_equals), [`currentBuffer`](#currentbuffer), [`currentBuffer=`](#currentbuffer_equals), [`currentDepth`](#currentdepth), [`currentDepth=`](#currentdepth_equals), [`drawCounter`](#drawcounter), [`drawCounter=`](#drawcounter_equals), [`draws`](#draws), [`draws=`](#draws_equals), [`vertexBuffer`](#vertexbuffer), [`vertexBuffer=`](#vertexbuffer_equals)

## Class Methods

### `RLRenderBatch.new`

```ruby
RLRenderBatch.new()
RLRenderBatch.new(bufferCount, currentBuffer, vertexBuffer, draws, drawCounter, currentDepth)
RLRenderBatch.new([bufferCount, currentBuffer, vertexBuffer, draws, drawCounter, currentDepth])
RLRenderBatch.new(bufferCount: Integer, currentBuffer: Integer, vertexBuffer: rlVertexBuffer[], draws: rlDrawCall[], drawCounter: Integer, currentDepth: Float)
```



Create a new `RLRenderBatch`



## Instance Methods

### `#bufferCount`

```ruby
rlrenderbatch.bufferCount
```



Get field `bufferCount` of `struct RLRenderBatch`

Number of vertex buffers (multi-buffering support)


### `#bufferCount=` {#buffercount_equals}

```ruby
rlrenderbatch.bufferCount = new_value
```



Set field `bufferCount` of `struct RLRenderBatch` to `new_value`

Number of vertex buffers (multi-buffering support)


### `#currentBuffer`

```ruby
rlrenderbatch.currentBuffer
```



Get field `currentBuffer` of `struct RLRenderBatch`

Current buffer tracking in case of multi-buffering


### `#currentBuffer=` {#currentbuffer_equals}

```ruby
rlrenderbatch.currentBuffer = new_value
```



Set field `currentBuffer` of `struct RLRenderBatch` to `new_value`

Current buffer tracking in case of multi-buffering


### `#currentDepth`

```ruby
rlrenderbatch.currentDepth
```



Get field `currentDepth` of `struct RLRenderBatch`

Current depth value for next draw


### `#currentDepth=` {#currentdepth_equals}

```ruby
rlrenderbatch.currentDepth = new_value
```



Set field `currentDepth` of `struct RLRenderBatch` to `new_value`

Current depth value for next draw


### `#drawCounter`

```ruby
rlrenderbatch.drawCounter
```



Get field `drawCounter` of `struct RLRenderBatch`

Draw calls counter


### `#drawCounter=` {#drawcounter_equals}

```ruby
rlrenderbatch.drawCounter = new_value
```



Set field `drawCounter` of `struct RLRenderBatch` to `new_value`

Draw calls counter


### `#draws`

```ruby
rlrenderbatch.draws
```



Get field `draws` of `struct RLRenderBatch`

Draw calls array, depends on textureId


### `#draws=` {#draws_equals}

```ruby
rlrenderbatch.draws = new_value
```



Set field `draws` of `struct RLRenderBatch` to `new_value`

Draw calls array, depends on textureId


### `#vertexBuffer`

```ruby
rlrenderbatch.vertexBuffer
```



Get field `vertexBuffer` of `struct RLRenderBatch`

Dynamic buffer(s) for vertex data


### `#vertexBuffer=` {#vertexbuffer_equals}

```ruby
rlrenderbatch.vertexBuffer = new_value
```



Set field `vertexBuffer` of `struct RLRenderBatch` to `new_value`

Dynamic buffer(s) for vertex data

