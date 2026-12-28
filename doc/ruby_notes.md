# Ruby Notes

## C Structs As Ruby Classes

### <code><i>Class</i>.new</code>

Most classes under `Raylib::` support several initialization
methods. The following are equivalent:

```ruby
# by position:       x   y    w    h
rec = Rectangle.new(30, 20, 770, 580)
# ->  #<Raylib::Rectangle x=30.0 y=20.0 width=770.0 height=580.0>

# same positiond passed as a single Array
params = [30, 20, 770, 580]
rec = Rectangle.new(params)
# ->  #<Raylib::Rectangle x=30.0 y=20.0 width=770.0 height=580.0>

# as keuword args
rec = Rectangle.new(width: 770, height: 580, x: 30, y: 20)
# ->  #<Raylib::Rectangle x=30.0 y=20.0 width=770.0 height=580.0>

# as any duck-typed object that `resonds_to?`
# the same names as the keyword args
class Foo
  attr_reader :x, :y, :width, :height
  def initialize
    @x      = 30
    @y      = 20
    @width  = 770
    @height = 580
  end
end
obj = Foo.new
# ->  #<Foo:0x00007fa08f75dde8 @height=580, @width=770, @x=30, @y=20>
rec = Rectangle.new(obj)
# =>  #<Raylib::Rectangle x=30.0 y=20.0 width=770.0 height=580.0>
```

The positional parameter order is available for any class by
calling `.initialize_params`:

```ruby
Rectangle.initialize_params
# ->  [:x, :y, :width, :height]
```

### `#copy`

In C (specifically, >= C11) you often see compound literals with
initializers:

```c
/* C compound literal */
camera.position = (Vector3){ 1.0f, 2.0f, 3.0f };
```

The creation of the `struct Vector3` doesn't use
any extra CPU time or memory. However, the equivalent
ruby code creates an instance of the `Vector3` class on
the heap (memory for both the underlying `struct Vector3` and a ruby
object wrapper) and, like all objects, requires non-trivial CPU time
to create/destroy, and the object must eventuslly be cleaned up by
the garhage collector.

```ruby
# Ruby requires a full object creation on the heap
camera.position = Vector3.new( foo, bar, baz )
```

Allocating this type of temporary object in at 60Hz game loop is can
be a lot of object allocating and GC work.

The solution for this is either using [`#set`](#set) or
pre-allocaing temporary object outside the game loop and using
[`#copy`](#copy)

```ruby
# Assuming this already exists outsiide the game loop:
vec = Vector3.new( foo, bar, baz )

# Later, inside the game loop:
# The Vector3 in .position calls #x, #y, and #z on vec
# and assings the returned values to itself.
camera.position.copy(vec)
```

### `#set`

Most classes also have `#set`, which lets you provide positional
parameters to update multiple fields at the same time. This overwrites
values in the existing object; no memory is allocated.

```ruby
vec = Vector2.new( 1.0, 2.0 )
# ->  #<Raylib::Vector2 x=1.0 y=2.0>
# ...
vec.set( 3.0, 4.0 )
# ->  #<Raylib::Vector2 x=3.0 y=4.0>
```

> [!NOTE]
> Instead of keyword args, just use the usual `obj.writer=` methods.

### raymath bang! methods

raymath methods that return the same type as `self` have a `bang!`
variant that - similar to the `bang!` methods in ruby core & stdlib -
modifies `self` instead of returning a copy of the object. Using the
self-modifying `bang!` versions (when practical) is recommended,
because the `bang!` version avoids creating a new ruby object.


### Nested Structs

When a C struct contains another X struct, the lifetime of the
internal struct is tied to the outer struct. The ruby objects
that wrap both structs are implemented to have the same behavior.
The object wrapping the internal struct is cresated when
the containing object is created and the two objectx are
permanently bound together. Due to this behavior, assigning
to the outer object in the style of an `attr_writer` does *not*
result in the outer object holding a reference to the given object.
Instead, the data in the given object is **copied** to the
outer object's permanent inner object. After asignment,
the given object and the inner object that was modified will
not he equal by _identify_, but will be equal by value.

For more on this topic, see [nested structs](nested_structs.md).

