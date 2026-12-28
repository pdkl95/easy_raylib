# Data Pointer

Some functions in raylib accept a pointer to a block of data.
For example, "data" in `CompressData()`:

```c
unsigned char *CompressData(const unsigned char *data, int dataSize, int *compDataSize);
```

easy_raylib accepts several different data types from which a pointer
can be extracted.

## Types Usable As Data Pointers

### String

```ruby
pngdata = File.read("foo.png")  # or from some other source
image = LoadImageFromMemory(".png", pngdata, pngdata.bytesize)
```

### CArray

A [CArray](c_arrays.md) already is a C-style packed array. Passing a
CArray to any function requiring a data pointer will pass a pointer to
the underlying data.

```ruby
arr = CArray::Vector2.create(64)
comp_arr = CompressData(arr, arr.bytesize, nil)
```

`CArray#slice` can be used to get a direct pointer to a later element
of the array:

```ruby
arr_segment = arr.slice(10, 20)  # arr[10] -> arr[29]
comp_arr = CompressData(arr_segment, arr_segment.bytesize, nil)
```

### Any Raylib Struct

Passing any raylib struct to a function requiring a dats
pointer passes a pointer to the struct.

```ruby
v = Vector4.new(1.1, 2.2, 3.3, 4.4)
sha1 = ComputeSHA1(v, v.bytesize)
p sha1   # ->  "J\x96E\x13p\xCE>\x15\nPe\xFDa\xAD\xB4\xC5[bt\xE5"
```

> [!NOTE]
> All raylib objects support `#bytesize``, which returns the size
> of the struct in bytes.

