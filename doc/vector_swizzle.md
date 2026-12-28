# Vector Swizzle

Inspired by
[swizzling in GLSL](https://wikis.khronos.org/opengl/Data_Type_(GLSL)#Swizzling),
swizzling is optionally available for the classes `Vector2`, `Vector3`,
and `Vector4`.

## Enabling Swizzle

This is an optional feature that must be requested by requiring
`raylib/swizzle`:

```ruby
require 'raylib/swizzle'
```

## Usage

Any `Vector{2,3,4}` object can use (`x`, `y`, `z`, `w`) in groups of
length 1-4 as a reader, similar to GLSL.

```ruby
v = Vector4.new(1,2,3,4)
#  #<Raylib::Vector4 x=1.0 y=2.0 z=3.0 w=4.0>
v.xxx
#  #<Raylib::Vector3 x=1.0 y=1.0 z=1.0>
v.xy
#  #<Raylib::Vector2 x=1.0 y=2.0>
v.yx
#  #<Raylib::Vector2 x=2.0 y=1.0>
v.wzyx
#  #<Raylib::Vector4 x=4.0 y=3.0 z=2.0 w=1.0>
v.yzyz
#  #<Raylib::Vector4 x=2.0 y=3.0 z=2.0 w=3.0>
```

## Implementation

Swizzling is implemented in pure ruby using `#method_missing`, which
defines the swizzled method on first use. The generated method calls
`.new` with the results of calling the basic `#x`, `#y`, _etc_
reader methods on the receiving object.
