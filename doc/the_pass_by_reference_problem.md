# The Pass-by-Reference Problem

## The Problem

Ruby is a pass-by-value language. More specifically, it is
pass-by-`VALUE`, where the `VALUE` being passed is usually a pointer
(reference) to a ruby object. This means that while changes to the
passed variable (a pointer) itself do not affect the caller's
variable, the object itself _can_ be modified. Effectively, a ruby
function call

```ruby
def foo(bar)
end

x = Quux.new
foo(x)
```

is very similar to the standard pass-by-reference in C

```c
void foo(struct Quux *bar)
{
}

main()
{
    struct Quux x;
    foo(&x);
}
```

If this was always true, there wouldn't be a problem...

### Sometimes A `VALUE` Is Not A Pointer

Sometimes a `VALUE` is an immediate value. In particular, these values
are immediate in a `VALUE`:

  * `nil`
  * `true`
  * `false`
  * Fixnum values (roughly Integers that are not a Bignum)

In addition, while they are not exactly immediate values, for our
purposes they act like one:

  * Float values

These all act like value-objects, so functions only see a _copy_ of
the value, as you would expect in a pass-by-value language.

### raylib Uses Pass-By-Reference Ints

```c
Image LoadImageAnim(const char *fileName, int *frames);
```

`frames` will be set to the number of frames loaded (an "out"
parameter). Ruby doesn't directly support this style of integer
pass-by-reference, the various workarounds have problems.

## Workarounds

### Move it into a return value

Change this raylib API call on the ruby side to return a 2-element
ruby array

```ruby
imgobj, frames = LoadImageAnim(animFileName)
```

or a hash

```ruby
ret = LoadImageAnim(animFileName)
# ret == { Image: imgobj, frames: 37 }
```

Both of these require changes to the raylib API, requiring an extra
(probably short-lived) object that cannot be reused.

### Pack The Value Into The Returned Object

This would require making a lot of ImagePlusFrameCount style derivved
types. Each function that uses this style of "out" parameter probably
requires its own special type. This is is a lot of work, and a lot of
added complexity. Even worse, it would lead to having an Image-like
object that only sometimes has an extra field.

### Pass An `Object` Instead Of a Value Type

> [!NOTE]
> This is what was implemented.

Instead of passing a Integer (Fixnum) direct, pass an object that
holds a fixnum. This is the MutableType family of classes:

  * `MutableInteger`
  * `MutableFloat`
  * `MutableBool`

These all derive from SimpleDelegator and pass most of the
Integer/Float/TrueClass/FalseClass value they hold. The only
monkeypatching this gem does is to add a simple way to convert regular
ruby values into their Mutable form

```ruby
class TrueClass
  def to_mut
    Raylib::MutableBool[self]
  end
end

class FalseClass
  def to_mut
    Raylib::MutableBool[self]
  end
end

class Integer
  def to_mut
    Raylib::MutableInteger[self]
  end
end

class Float
  def to_mut
    Raylib::MutableFloat[self]
  end
end
```

#### MutableInteger

The above example becomes:

```ruby
frames = 0.to_mut
imgobj = LoadImageAnim(animFileName, frames)
# frames now has the value 37, and becomes
# a regular Integer with frames.to_i
```

The mutable type needs to be saved to an accessible location _before_
passing it as an "out" variable or the result will be saved to an
object that is immediatly lost (and possibly GC'd).

The initial value of 0 doesn't matter in this case, but is passed into
the function (raygui does this a lot).

The resulting MutableInteger should act just like a regular
integer. If, for some reason, it becomes a problem, call `#to_i` to
access the actual wrapped Integer.

#### MutableFloat

Floats work identically to Integers:

```ruby
# in GUI setup
slidervalue = 2.5.to_mut

# later, when drawing the GUI
if GuiSlider(sliderBounds, "foo", "bar", slidervalue, 0.0, 100.0)
  puts "Slider is now %3.1f%%" % slidervalue
end
```

Use `#to_f` to access the wrapped Float.

_Note:_ The `if` in the example assumes

```ruby
EasyRaylib::Options.transform_int_0_return_into_false == true
```

#### MutableBool

This exists primarly for use with `GuiCheckBox()` and `GuiToggle()`

> [!IMPORTANT]
> While MutableInteger and MutableFloat act very similar to regular
> Integer and Float, due to ruby only considering *only* `nil` and `false`
> to be falsy, an _object_ like a MutableBool will *always* be seem as
> `true` in a boolean test!
> <br><br>
> Use MutableInteger\#to_bool (or other provided query method) to get
> the actual basic (TrueClass/FalseClass) `true` or `false` value.

```ruby
# in GUI setup
drawFoo = false.to_mut

# later, when its time to draw Foo
if drawFoo.to_bool
  # ...draw stuff...
end

# even later, when drawing the GUI
GuiCheckBox(drawFooCheckbox_rec, "Draw Foo?", drawFoo)
```

