# Color (raylib)

### Class Method List

[`from_u32`](#colorfrom_u32), [`from_u8`](#colorfrom_u8), [`initialize_params`](#colorinitialize_params), [`randomRGB`](#colorrandomrgb), [`randomRGBA`](#colorrandomrgba), [`new`](#colornew)

### Instance Method List

[`a`](#a), [`a=`](#a_equals), [`af`](#af), [`alpha`](#alpha), [`alpha!`](#alpha_bang), [`alpha_blend`](#alpha_blend), [`alpha_blend!`](#alpha_blend_bang), [`b`](#b), [`b=`](#b_equals), [`bf`](#bf), [`brightness`](#brightness), [`brightness!`](#brightness_bang), [`bytesize`](#bytesize), [`contrast`](#contrast), [`contrast!`](#contrast_bang), [`copy`](#copy), [`g`](#g), [`g=`](#g_equals), [`gf`](#gf), [`hex`](#hex), [`lerp`](#lerp), [`lerp!`](#lerp_bang), [`normalize`](#normalize), [`r`](#r), [`r=`](#r_equals), [`randomRGB!`](#randomrgb_bang), [`randomRGBA!`](#randomrgba_bang), [`rf`](#rf), [`rgb`](#rgb), [`rgba`](#rgba), [`set`](#set), [`tint`](#tint), [`tint!`](#tint_bang), [`to_hsv`](#to_hsv)

## Class Methods

### `Color.from_u32`

```ruby
Color.from_u32(rgba = ...)
```



Creates a `Color` object from the given unsigned 32 bit `Integer`.


### `Color.from_u8`

```ruby
Color.from_u8(r = ..., g = ..., b = ..., a = ...)
```



Creates a `Color` object from the 4 given unsigned 8 bit `Integer` values.


### `Color.initialize_params`

```ruby
Color.initialize_params
```



Returns `[:r, :g, :b, :a]`


### `Color.randomRGB`

```ruby
Color.randomRGB
```



Return a random color. Each RGB channel is a random value in `0..255` (alpha is always `255`).


### `Color.randomRGBA`

```ruby
Color.randomRGBA
```



Return a random RGBA color. Each RGBA channel (alpha included) is a random value in `0..255`.


### `Color.new`

```ruby
Color.new()
Color.new(r, g, b, a)
Color.new([r, g, b, a])
Color.new(r: Integer0to255, g: Integer0to255, b: Integer0to255, a: Integer0to255)
```



Create a new `Color`



## Instance Methods

### `#a`

```ruby
color.a
```



Get field `a` of `struct Color`




### `#a=` {#a_equals}

```ruby
color.a = new_value
```



Set field `a` of `struct Color` to `new_value`




### `#af`

```ruby
color.af
```



Gets the alpha channel `#a` value as a `Float` in the range `0.0..1.0`.


### `#alpha`

```ruby
color.alpha(alpha)
```



Alternative to [`ColorAlpha(color, alpha)`](/functions/raylib/rtextures.html#coloralpha)

Get color with alpha applied, alpha goes from 0.0f to 1.0f


### `#alpha!` {#alpha_bang}

```ruby
color.alpha!(alpha)
```

- Modifies self

Alternative to [`ColorAlpha(color, alpha)`](/functions/raylib/rtextures.html#coloralpha)

Get color with alpha applied, alpha goes from 0.0f to 1.0f


### `#alpha_blend`

```ruby
color.alpha_blend(src, tint)
```



Alternative to [`ColorAlphaBlend(dst, src, tint)`](/functions/raylib/rtextures.html#coloralphablend)

Get src alpha-blended into dst color with tint


### `#alpha_blend!` {#alpha_blend_bang}

```ruby
color.alpha_blend!(src, tint)
```

- Modifies self

Alternative to [`ColorAlphaBlend(dst, src, tint)`](/functions/raylib/rtextures.html#coloralphablend)

Get src alpha-blended into dst color with tint


### `#b`

```ruby
color.b
```



Get field `b` of `struct Color`




### `#b=` {#b_equals}

```ruby
color.b = new_value
```



Set field `b` of `struct Color` to `new_value`




### `#bf`

```ruby
color.bf
```



Gets the blue channel `#b` value as a `Float` in the range `0.0..1.0`.


### `#brightness`

```ruby
color.brightness(factor)
```



Alternative to [`ColorBrightness(color, factor)`](/functions/raylib/rtextures.html#colorbrightness)

Get color with brightness correction, brightness factor goes from -1.0f to 1.0f


### `#brightness!` {#brightness_bang}

```ruby
color.brightness!(factor)
```

- Modifies self

Alternative to [`ColorBrightness(color, factor)`](/functions/raylib/rtextures.html#colorbrightness)

Get color with brightness correction, brightness factor goes from -1.0f to 1.0f


### `#bytesize`

```ruby
color.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#contrast`

```ruby
color.contrast(contrast)
```



Alternative to [`ColorContrast(color, contrast)`](/functions/raylib/rtextures.html#colorcontrast)

Get color with contrast correction, contrast values between -1.0f and 1.0f


### `#contrast!` {#contrast_bang}

```ruby
color.contrast!(contrast)
```

- Modifies self

Alternative to [`ColorContrast(color, contrast)`](/functions/raylib/rtextures.html#colorcontrast)

Get color with contrast correction, contrast values between -1.0f and 1.0f


### `#copy`

```ruby
color.copy( other_object_with_Color_getters )
```



Calls `#r`, `#g`, `#b`, `#a` on the given object and writes the returned values to the corresponding attribute on self.


### `#g`

```ruby
color.g
```



Get field `g` of `struct Color`




### `#g=` {#g_equals}

```ruby
color.g = new_value
```



Set field `g` of `struct Color` to `new_value`




### `#gf`

```ruby
color.gf
```



Gets the green channel `#g` value as a `Float` in the range `0.0..1.0`.


### `#hex`

```ruby
color.hex
```



Returns the color as a `#112233FF` RGBA hex code `String`.


### `#lerp`

```ruby
color.lerp(color2, factor)
```



Alternative to [`ColorLerp(color1, color2, factor)`](/functions/raylib/rtextures.html#colorlerp)

Get color lerp interpolation between two colors, factor [0.0f..1.0f]


### `#lerp!` {#lerp_bang}

```ruby
color.lerp!(color2, factor)
```

- Modifies self

Alternative to [`ColorLerp(color1, color2, factor)`](/functions/raylib/rtextures.html#colorlerp)

Get color lerp interpolation between two colors, factor [0.0f..1.0f]


### `#normalize`

```ruby
color.normalize
```



Alternative to [`ColorNormalize(color)`](/functions/raylib/rtextures.html#colornormalize)

Get Color normalized as float [0..1]


### `#r`

```ruby
color.r
```



Get field `r` of `struct Color`




### `#r=` {#r_equals}

```ruby
color.r = new_value
```



Set field `r` of `struct Color` to `new_value`




### `#randomRGB!` {#randomrgb_bang}

```ruby
color.randomRGB!
```



Sets `self` to a random color. Each RGB channel is a random value in `0..255` (alpha is always `255`).


### `#randomRGBA!` {#randomrgba_bang}

```ruby
color.randomRGBA!
```



Sets `self` to a random RGBA color. Each RGBA channel (alpha included) is a random value in `0..255`.


### `#rf`

```ruby
color.rf
```



Gets the red channel `#r` value as a `Float` in the range `0.0..1.0`.


### `#rgb`

```ruby
color.rgb
```



Returns the color as a `rgb(0.1, 0.2, 0.3)` formated `String`.


### `#rgba`

```ruby
color.rgba
```



Returns the color as a `rgba(0.1, 0.2, 0.3, 1.0)` formated `String`.


### `#set`

```ruby
color.set()
```



Writes the given args to self, similar to `.new`


### `#tint`

```ruby
color.tint(tint)
```



Alternative to [`ColorTint(color, tint)`](/functions/raylib/rtextures.html#colortint)

Get color multiplied with another color


### `#tint!` {#tint_bang}

```ruby
color.tint!(tint)
```

- Modifies self

Alternative to [`ColorTint(color, tint)`](/functions/raylib/rtextures.html#colortint)

Get color multiplied with another color


### `#to_hsv`

```ruby
color.to_hsv
```



Alternative to [`ColorToHSV(color)`](/functions/raylib/rtextures.html#colortohsv)

Get HSV values for a Color, hue [0..360], saturation/value [0..1]

