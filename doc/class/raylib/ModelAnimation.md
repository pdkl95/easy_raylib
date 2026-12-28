# ModelAnimation (raylib)

### Class Method List

[`load`](#modelanimationload)

### Instance Method List

[`boneCount`](#bonecount), [`bytesize`](#bytesize), [`keyframeCount`](#keyframecount), [`keyframePoses`](#keyframeposes), [`name`](#name), [`name=`](#name_equals), [`unload!`](#unload_bang), [`valid?`](#valid_qmark)

## Class Methods

### `ModelAnimation.load`

```ruby
ModelAnimation.load(*_)
```



Alternative to `LoadModelAnimations(fileName, animCount)`

Load model animations from file



## Instance Methods

### `#boneCount`

```ruby
modelanimation.boneCount
```



Get field `boneCount` of `struct ModelAnimation`

Number of bones (per pose)


### `#bytesize`

```ruby
modelanimation.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#keyframeCount`

```ruby
modelanimation.keyframeCount
```



Get field `keyframeCount` of `struct ModelAnimation`

Number of animation key frames


### `#keyframePoses`

```ruby
modelanimation.keyframePoses
```



Get field `keyframePoses` of `struct ModelAnimation`

Animation sequence keyframe poses [keyframe][pose]


### `#name`

```ruby
modelanimation.name
```



Get field `name` of `struct ModelAnimation`

Animation name


### `#name=` {#name_equals}

```ruby
modelanimation.name = new_value
```



Set field `name` of `struct ModelAnimation` to `new_value`

Animation name


### `#unload!` {#unload_bang}

```ruby
modelanimation.unload!(*_)
```

- `animations` should be a [CArray](/c_array.md)
- `animations` will create a [CArray](/c_array.md) when given an Array

Alternative to `UnloadModelAnimations(animations, animCount)`

Unload animation array data


### `#valid?` {#valid_qmark}

```ruby
modelanimation.valid?(model)
```



Alternative to [`IsModelAnimationValid(model, anim)`](/functions/raylib/rmodels.html#ismodelanimationvalid)

Check model animation skeleton match

