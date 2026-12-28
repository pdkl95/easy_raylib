# Runtime Options

These options can be freely modified at runtime.

## `EasyRaylib::Options`

### `warn_using_noop_unload`

When an API call ("`LoadFoo()`") allocates memory, that memory
is immediately freed by calling the `UnloadFoo()` function
after copying the data into e.g. a ruby array. Tracking the
buffer would be far more complicated with little benefit.

A consequence of this is that most of the `UnloadFoo()` functions
that are just wrappers around a call to `free()` are now NOOPs
when called from ruby.

(This option only affects printing of the warning message;
no other behavior is affected)

[[DEFAULT]{.hdr}[:]{.sep}[false]{.val}]{.default}


#### [When]{.optwhen} `EasyRaylib::Options.warn_using_noop_unload == true`

A warning message is printed whenever one of these
NOOP functions is called.

#### [When]{.optwhen} `EasyRaylib::Options.warn_using_noop_unload == false`

These functions will remain a silent NOOP.


### `warn_lost_output_without_mutable_type`

Some functions return information using
C-style pass-by-reference, which is incompatible
with ruby's value types. The workaround is wrapping
the value types into an object wrapper
(The `Raylib::Mutable*` classes). However, the original
value types can still be used as an _input_ parameter;
the output value is skipped.

(This option only affects printing of the warning message;
no other behavior is affected)

[[DEFAULT]{.hdr}[:]{.sep}[false]{.val}]{.default}

#### [When]{.optwhen} `EasyRaylib::Options.warn_lost_output_without_mutable_type == true`

A warning message will be printed whenever an output value
would be lost because a passed function parameter was a plain value type
instead of a Mutable wrapper object.

#### [When]{.optwhen} `EasyRaylib::Options.warn_lost_output_without_mutable_type == false`

When this option is false, the output value will be
dropped silenty.


### `transform_int_0_return_into_false`

Some functions (e.g. raygui controls) return a boolean status,
or use the similar pattern of returning one of a handful of pre-defined
status state, such as `[-1=ERROR, 0=VALID_FALSE, 1=VALID_TRUE]`.
In traditional C this was implemenmted as returning an int.
Unfortunately, returning any int - even 0 - is truthy in ruby,
which only considers `nil` and `false` to be falsy..

[[DEFAULT]{.hdr}[:]{.sep}[true]{.val}]{.default}

#### [When]{.optwhen} `EasyRaylib::Options.transform_int_0_return_into_false == true`

ONLY functions that return 0 as boolean are changed
such their `0`:`Integer` return value is transformed into
`false`:`FalseClass`, which makes direct use in "if" statements
work properly:

```ruby
do_something() if GuiButton(...)
```

#### [When]{.optwhen} `EasyRaylib::Options.transform_int_0_return_into_false == false`

Functions that return 0 or 1 as a boolean simply return the int unchanged.

```ruby
do_something() if GuiButton(...) != 0
```


### `carray_inspect_preview_length`

Number of array elements to show in the string
returned from `CArray#inspect`.

[[DEFAULT]{.hdr}[:]{.sep}[4]{.val}]{.default}

#### [When]{.optwhen} `EasyRaylib::Options.carray_inspect_preview_length < 0`

Disable length limit - the entire CArray will be shown.

```ruby
EasyRaylib::Options.carray_inspect_preview_length = -1
Raylib::CArray::Float.create(5)
#  #<Raylib::CArray::Float count=5 flags=DATA_VALID,FREE_DATA [0.0, 0.0, 0.0, 0.0, 0.0]>
Raylib::CArray::Float.create(8)
#  #<Raylib::CArray::Float count=8 flags=DATA_VALID,FREE_DATA [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]>
```

#### [When]{.optwhen} `EasyRaylib::Options.carray_inspect_preview_length == 0`

Disables showing the contents of the CArray.

```ruby
EasyRaylib::Options.carray_inspect_preview_length = 0
Raylib::CArray::Float.create(5)
#  #<Raylib::CArray::Float count=5 flags=DATA_VALID,FREE_DATA>
```

#### [When]{.optwhen} `EasyRaylib::Options.carray_inspect_preview_length > 0`

Limit the array element preview to that many items.

```ruby
EasyRaylib::Options.carray_inspect_preview_length = 4
Raylib::CArray::Float.create(4)
#  #<Raylib::CArray::Float count=4 flags=DATA_VALID,FREE_DATA [0.0, 0.0, 0.0, 0.0]>
Raylib::CArray::Float.create(5)
#  #<Raylib::CArray::Float count=5 flags=DATA_VALID,FREE_DATA [0.0, 0.0, 0.0, 0.0, ...]>
```

