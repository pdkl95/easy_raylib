# C Arrays

## Why Is This Necessary

Many raylib api functions and structs involve C-style arrays

```c
typedef struct Font {
    /* ... */
    Rectangle *recs;
    GlyphInfo *glyphs;
} Font;

/* 'codepoints' is expecting an int-array; specifically it is
   expecting a pointer to a memory region that extends to at least
   (codepoints + (sizeof(int) * codepointCount), formatted as
   a contiguous sequence of codepointCount int valuess. */
 void DrawTextCodepoints(Font font, const int *codepoints, int codepointCount,
                         Vector2 position, float fontSize, float spacing,
                         Color tint);

/* same thing, but this time our array items are sizeof(Matrix) */
void DrawMeshInstanced(Mesh mesh, Material material,
                       const Matrix *transforms, int instances);

/* returns an allocated memory region
   (sizeof(ModelAnimation) * animCount) bytes long. */
ModelAnimation *LoadModelAnimations(const char *fileName, int *animCount);
```

This requires translation from standard ruby type (Array is always an
array of `VALUE`s, regardless of the actual type those `VALUE`s.

## Raylib::CArray

To assist in handling C-style arrays, this gem implements
`Raylib::CArray`, a typed array wrapper class that hold arrays items
with a known number of items that are all a specified type. Do not use
`Raylib::CArray` drectly. Instead, use the defined type CArray classes:

### CArray Types

- `Raylib::CArray::AutomationEvent`
- `Raylib::CArray::BoneInfo`
- `Raylib::CArray::Color`
- `Raylib::CArray::Float`
- `Raylib::CArray::GlyphInfo`
- `Raylib::CArray::Image`
- `Raylib::CArray::Int`
- `Raylib::CArray::Material`
- `Raylib::CArray::MaterialMap`
- `Raylib::CArray::Matrix`
- `Raylib::CArray::Mesh`
- `Raylib::CArray::ModelAnimation`
- `Raylib::CArray::Quaternion`
- `Raylib::CArray::Rectangle`
- `Raylib::CArray::Short`
- `Raylib::CArray::Transform`
- `Raylib::CArray::UnsignedChar`
- `Raylib::CArray::UnsignedInt`
- `Raylib::CArray::UnsignedShort`
- `Raylib::CArray::Vector2`
- `Raylib::CArray::Vector3`
- `Raylib::CArray::Vector4`
- `Raylib::CArray::Void`
- `Raylib::CArray::RLDrawCall`
- `Raylib::CArray::RLVertexBuffer`


## Creating a CArray

### `CArray::<type>.create_with_length(length)`

Creates an _uninitialized_ CArray `length` items in length. You are responsible
for initializing the individual items in the array.

```ruby
carray = Raylib::CArray::Float.create_with_length(4)
#  #<Raylib::CArray::Float count=4 flags=DATA_VALID,FREE_DATA [0.0, 0.0, 0.0, 0.0]>
carray[0] = 1.0
carray[1] = 2.0
carray[2] = 3.0
carray[3] = 4.0
carray
#  #<Raylib::CArray::Float count=4 flags=DATA_VALID,FREE_DATA [1.0, 2.0, 3.0, 4.0]>
```

If a block is passed, each item and its index will be yielded. The block
should return the yeilded object (or any object of the same class), which
will be copieds into the CArray.

```ruby
carray = Raylib::CArray::Vector2.create_with_length(4) do |vec,i|
  vec.x = i
  vec.y = i * 2
  vec
end
carray.map(&:to_a)
#  [[0.0, 0.0], [1.0, 2.0], [2.0, 4.0], [3.0, 6.0]]
```

### `CArray::<type>.create_from_binary_string(string)`

Creates a CArray that is, in memory, an exact copy of the given binary string.
The string _must_ be an integer multiple of the size of one element. The element
size for each type of CArray is available in `Raylib::CArray::<type>::ELEMENT_SIZE`.

```ruby
Raylib::CArray::Float::ELEMENT_SIZE
#  4
float_array = [1.0, 2.0, 3.0, 4.0]
float_data = float_array.pack('f*')
#  "\x00\x00\x80?\x00\x00\x00@\x00\x00@@\x00\x00\x80@"
float_array.length * Raylib::CArray::Float::ELEMENT_SIZE == float_data.bytesize
#  true
carray = Raylib::CArray::Float.create_from_binary_string(b.binary_string)
#  #<Raylib::CArray::Float count=4 flags=DATA_VALID,FREE_DATA [1.0, 2.0, 3.0, 4.0]>
```

Any raylib struct object can be passed, which will be interpreted as
a binary string. This is a side effect of functions being able to extract
[pointers to raylib structs](/data_pointers.md#any-raylib-struct). In this example, `.create_from_binary_string` gets
a `void` pointer to the underlying `struct Vector4` directly.

```ruby
vec4 = Raylib::Vector4.new(1,2,3,4)
#  #<Raylib::Vector4 x=1.0 y=2.0 z=3.0 w=4.0>
carray = Raylib::CArray::Float.create_from_binary_string(vec4)
#  #<Raylib::CArray::Float count=4 flags=DATA_VALID,FREE_DATA [1.0, 2.0, 3.0, 4.0]>
```

A block can be passed, see [`create_with_length`](#carraytypecreate_with_lengthlength).

### `CArray::<type>.create_from_array(array)`

Creates a CArray with the same length as the given Array, and the contents
copied from the given Array's items. All of the items in the Array should
be of the same type as the CArray being created.

```ruby
ruby_array = [1, 2, 3, 4]
carray = Raylib::CArray::Int.create_from_array(ruby_array)
#  #<Raylib::CArray::Int count=4 flags=DATA_VALID,FREE_DATA [1, 2, 3, 4]>
```

A block can be passed, see [`create_with_length`](#carraytypecreate_with_lengthlength).

### `CArray::<type>.create`

Convenience method that dispatches to `.create_*` based on the type of
the object:

```ruby
case arg
when Array  then create_from_array(arg)
when String then create_from_binary_string(arg)
else             create_with_length(arg)
end
```

A block can be passed, see [`create_with_length`](#carraytypecreate_with_lengthlength).

### `Array#to_raylib_carray`

Calling `#to_raylib_carray` on an Array will return a CArray with the
same contents as the original Array. The CArray subclass is inferred
from the class of the first element of the array. The mapping is
available in `Raylib::CArray::CLASS_MAP`.

```ruby
ruby_array = [1, 2, 3, 4]
carray = ruby_array.to_raylib_carray
#  #<Raylib::CArray::Int count=4 flags=DATA_VALID,FREE_DATA [1, 2, 3, 4]>
```

This is equivalent to

```ruby
Raylib::CArray::Int.create_from_array(ruby_array)
```

#### `CArray::CLASS_MAP`

Item Class | Created CArray Type
--- | ---
`Integer` | `CArray::Int`
`Float` | `CArray::Float`
`Rectangle` | `CArray::Rectangle`
`Vector2` | `CArray::Vector2`
`Vector3` | `CArray::Vector3`
`Vector4` | `CArray::Vector4`
`Matrix` | `CArray::Matrix`
`Quaternion` | `CArray::Quaternion`
`Color` | `CArray::Color`
`Image` | `CArray::Image`
`GlyphInfo` | `CArray::GlyphInfo`
`BoneInfo` | `CArray::BoneInfo`
`Mesh` | `CArray::Mesh`
`Material` | `CArray::Material`
`MaterialMap` | `CArray::MaterialMap`
`ModelAnimation` | `CArray::ModelAnimation`
`Transform` | `CArray::Transform`
`AutomationEvent` | `CArray::AutomationEvent`
`RLVertexBuffer` | `CArray::RLVertexBuffer`
`RLDrawCall` | `CArray::RLDrawCall`


### Automatic Array Conversion

Some functions require a CArray, but will automatically call
`#to_raylib_carray` on the received object if then called with
anything other than a CArray.

> [!NOTE]
> Currently the only class extended with `#to_raylib_carray` is `Array`.

When these functions receive an object that is _not_ a CArray and does _not_
`respond_to? :to_raylib_carray`, an `Raylib::ExpectedCArrayError` exception
will be raised.
