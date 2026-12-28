# ModelAnimPose (easy_raylib)

A wrapper around the memory in a [ModelAnimPosePtr](ModelAnimPosePtr.md) that represents a single pose. A pose is an array of [`Transform`](../raylib/Transform.md) objects that map to the bones in a Model.

### Instance Method List

[`[]`](#op_bracket), [`count`](#count)

## Instance Methods

### `#[]` {#op_bracket}

```ruby
modelanimpose[index]
```



Gets [`Transform`](../raylib/Transform.md) at the given `index`.


### `#count`

```ruby
modelanimpose.count
```



Returns number of [`Transform`](../raylib/Transform.md) objects in this pose.

