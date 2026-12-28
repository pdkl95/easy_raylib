# Transform (raylib)

### Class Method List

[`initialize_params`](#transforminitialize_params), [`new`](#transformnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`rotation`](#rotation), [`rotation=`](#rotation_equals), [`scale`](#scale), [`scale=`](#scale_equals), [`set`](#set), [`translation`](#translation), [`translation=`](#translation_equals)

## Class Methods

### `Transform.initialize_params`

```ruby
Transform.initialize_params
```



Returns `[:translation, :rotation, :scale]`


### `Transform.new`

```ruby
Transform.new()
Transform.new(translation, rotation, scale)
Transform.new([translation, rotation, scale])
Transform.new(translation: Vector3, rotation: Quaternion, scale: Vector3)
```



Create a new `Transform`



## Instance Methods

### `#bytesize`

```ruby
transform.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
transform.copy( other_object_with_Transform_getters )
```



Calls `#translation`, `#rotation`, `#scale` on the given object and writes the returned values to the corresponding attribute on self.


### `#rotation`

```ruby
transform.rotation
```



Get field `rotation` of `struct Transform`

Rotation


### `#rotation=` {#rotation_equals}

```ruby
transform.rotation = new_value
```



Set field `rotation` of `struct Transform` to `new_value`

Rotation


### `#scale`

```ruby
transform.scale
```



Get field `scale` of `struct Transform`

Scale


### `#scale=` {#scale_equals}

```ruby
transform.scale = new_value
```



Set field `scale` of `struct Transform` to `new_value`

Scale


### `#set`

```ruby
transform.set()
```



Writes the given args to self, similar to `.new`


### `#translation`

```ruby
transform.translation
```



Get field `translation` of `struct Transform`

Translation


### `#translation=` {#translation_equals}

```ruby
transform.translation = new_value
```



Set field `translation` of `struct Transform` to `new_value`

Translation

