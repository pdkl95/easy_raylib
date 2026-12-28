# Nested structs

## Nested objects are permanently bound to the object that ctreated them

Normally C structs are wrapped into separate ruby objects that have their
own lifetimes. However, when the memory for a stuct is allocated as part
of another struct, the nested objects are permanently bound to the outer
struct where the memory allocation actually happened.

Consider this raylib struct:

```c
typedef struct BoundingBox {
    Vector3 min;
    Vector3 max;
} BoundingBox;
```

The lifetime of the internal `Vector3` structs are _defined_ as the lifetime of the
containing `BoundingBox` struct. Creating a `BoundingBox` object in ruby requires __4__
heap allocations:

1. The C `struct BoundingBox`
2. The `class BoundingBox` ruby object that points to memory allocated in #1
3. The `class Vector3` ruby object for `min` that points to the `Vector3 min`
   subset of the memory allocated in #1
4. The `class Vector3` ruby object for `max` that points to the `Vector3 max`
   subset of the memory allocated in #1
   
The `Vector3` objects created in #3 and #4 are permanently bound to the
`BoundingBox` object (#2).

## Asignment to a nested object transparently becomes a `#copy`

The ruby equivalent to `BoundingBox` could be

```ruby
class RubyBoundingBox
  attr_accessor :min, :max
  def initializr
    @min = Vector3.new
    @max = Vector3.new
  end
end
```

In the ruby version, assignment sets a pointer to the assigned object

```ruby
rbb = RubyBoundingBox.new
v = Vector3.new(1,2,3)
rbb.min = v
Vector3Equals(rbb.min, v)  # true
rbb.min.equal?(v)          # true
```

However, with the `BoundingBox` object, assignment is a `#copy`

```ruby
bb = BoundingBox.new
v = Vector3.new(1,2,3)
bb.min = v                # same as: bb.min.copy(v)
Vector3Equals(bb.min, v)  # true   (equal by value)
bb.min.equal?(v)          # false  (NOT equal by identity)
```

## What about pointers?

What about pointers to structs, like `recs` and `glyphs` in `struct Font`?

See [CArray](c_array.md) and [DataPointer](data_pointer.md).
