# BoneInfo (raylib)

### Class Method List

[`initialize_params`](#boneinfoinitialize_params), [`new`](#boneinfonew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`name`](#name), [`name=`](#name_equals), [`parent`](#parent), [`parent=`](#parent_equals), [`set`](#set)

## Class Methods

### `BoneInfo.initialize_params`

```ruby
BoneInfo.initialize_params
```



Returns `[:name, :parent]`


### `BoneInfo.new`

```ruby
BoneInfo.new()
BoneInfo.new(name, parent)
BoneInfo.new([name, parent])
BoneInfo.new(name: String, parent: Integer)
```



Create a new `BoneInfo`



## Instance Methods

### `#bytesize`

```ruby
boneinfo.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
boneinfo.copy( other_object_with_BoneInfo_getters )
```



Calls `#name`, `#parent` on the given object and writes the returned values to the corresponding attribute on self.


### `#name`

```ruby
boneinfo.name
```



Get field `name` of `struct BoneInfo`

Bone name


### `#name=` {#name_equals}

```ruby
boneinfo.name = new_value
```



Set field `name` of `struct BoneInfo` to `new_value`

Bone name


### `#parent`

```ruby
boneinfo.parent
```



Get field `parent` of `struct BoneInfo`

Bone parent


### `#parent=` {#parent_equals}

```ruby
boneinfo.parent = new_value
```



Set field `parent` of `struct BoneInfo` to `new_value`

Bone parent


### `#set`

```ruby
boneinfo.set()
```



Writes the given args to self, similar to `.new`

