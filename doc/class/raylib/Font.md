# Font (raylib)

### Class Method List

[`initialize_params`](#fontinitialize_params), [`load`](#fontload), [`load_from_image`](#fontload_from_image), [`new`](#fontnew)

### Instance Method List

[`baseSize`](#basesize), [`baseSize=`](#basesize_equals), [`bytesize`](#bytesize), [`copy`](#copy), [`get_glyph_atlas_rec`](#get_glyph_atlas_rec), [`get_glyph_index`](#get_glyph_index), [`get_glyph_info`](#get_glyph_info), [`glyphCount`](#glyphcount), [`glyphCount=`](#glyphcount_equals), [`glyphPadding`](#glyphpadding), [`glyphPadding=`](#glyphpadding_equals), [`glyphs`](#glyphs), [`glyphs=`](#glyphs_equals), [`measure_text`](#measure_text), [`recs`](#recs), [`recs=`](#recs_equals), [`set`](#set), [`texture`](#texture), [`texture=`](#texture_equals), [`unload!`](#unload_bang), [`valid?`](#valid_qmark)

## Class Methods

### `Font.initialize_params`

```ruby
Font.initialize_params
```



Returns `[:baseSize, :glyphCount, :glyphPadding, :texture, :recs, :glyphs]`


### `Font.load`

```ruby
Font.load(filename)
```



Alternative to [`LoadFont(fileName)`](/functions/raylib/rtext.html#loadfont)

Load font from file into GPU memory (VRAM)


### `Font.load_from_image`

```ruby
Font.load_from_image(image, key, firstChar)
```



Alternative to [`LoadFontFromImage(image, key, firstChar)`](/functions/raylib/rtext.html#loadfontfromimage)

Load font from Image (XNA style)


### `Font.new`

```ruby
Font.new()
Font.new(baseSize, glyphCount, glyphPadding, texture, recs, glyphs)
Font.new([baseSize, glyphCount, glyphPadding, texture, recs, glyphs])
Font.new(baseSize: Integer, glyphCount: Integer, glyphPadding: Integer, texture: Texture2D, recs: Rectangle[], glyphs: GlyphInfo[])
```



Create a new `Font`



## Instance Methods

### `#baseSize`

```ruby
font.baseSize
```



Get field `baseSize` of `struct Font`

Base size (default chars height)


### `#baseSize=` {#basesize_equals}

```ruby
font.baseSize = new_value
```



Set field `baseSize` of `struct Font` to `new_value`

Base size (default chars height)


### `#bytesize`

```ruby
font.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
font.copy( other_object_with_Font_getters )
```



Calls `#baseSize`, `#glyphCount`, `#glyphPadding`, `#texture`, `#recs`, `#glyphs` on the given object and writes the returned values to the corresponding attribute on self.


### `#get_glyph_atlas_rec`

```ruby
font.get_glyph_atlas_rec(codepoint)
```



Alternative to [`GetGlyphAtlasRec(font, codepoint)`](/functions/raylib/rtext.html#getglyphatlasrec)

Get glyph rectangle in font atlas for a codepoint (unicode character), fallback to '?' if not found


### `#get_glyph_index`

```ruby
font.get_glyph_index(codepoint)
```



Alternative to [`GetGlyphIndex(font, codepoint)`](/functions/raylib/rtext.html#getglyphindex)

Get glyph index position in font for a codepoint (unicode character), fallback to '?' if not found


### `#get_glyph_info`

```ruby
font.get_glyph_info(codepoint)
```



Alternative to [`GetGlyphInfo(font, codepoint)`](/functions/raylib/rtext.html#getglyphinfo)

Get glyph font info data for a codepoint (unicode character), fallback to '?' if not found


### `#glyphCount`

```ruby
font.glyphCount
```



Get field `glyphCount` of `struct Font`

Number of glyph characters


### `#glyphCount=` {#glyphcount_equals}

```ruby
font.glyphCount = new_value
```



Set field `glyphCount` of `struct Font` to `new_value`

Number of glyph characters


### `#glyphPadding`

```ruby
font.glyphPadding
```



Get field `glyphPadding` of `struct Font`

Padding around the glyph characters


### `#glyphPadding=` {#glyphpadding_equals}

```ruby
font.glyphPadding = new_value
```



Set field `glyphPadding` of `struct Font` to `new_value`

Padding around the glyph characters


### `#glyphs`

```ruby
font.glyphs
```



Get field `glyphs` of `struct Font`

Glyphs info data


### `#glyphs=` {#glyphs_equals}

```ruby
font.glyphs = new_value
```



Set field `glyphs` of `struct Font` to `new_value`

Glyphs info data


### `#measure_text`

```ruby
font.measure_text(text, fontSize, spacing)
```



Alternative to [`MeasureTextEx(font, text, fontSize, spacing)`](/functions/raylib/rtext.html#measuretextex)

Measure string size for Font


### `#recs`

```ruby
font.recs
```



Get field `recs` of `struct Font`

Rectangles in texture for the glyphs


### `#recs=` {#recs_equals}

```ruby
font.recs = new_value
```



Set field `recs` of `struct Font` to `new_value`

Rectangles in texture for the glyphs


### `#set`

```ruby
font.set()
```



Writes the given args to self, similar to `.new`


### `#texture`

```ruby
font.texture
```



Get field `texture` of `struct Font`

Texture atlas containing the glyphs


### `#texture=` {#texture_equals}

```ruby
font.texture = new_value
```



Set field `texture` of `struct Font` to `new_value`

Texture atlas containing the glyphs


### `#unload!` {#unload_bang}

```ruby
font.unload!
```



Alternative to [`UnloadFont(font)`](/functions/raylib/rtext.html#unloadfont)

Unload font from GPU memory (VRAM)


### `#valid?` {#valid_qmark}

```ruby
font.valid?
```



Alternative to [`IsFontValid(font)`](/functions/raylib/rtext.html#isfontvalid)

Check if font is valid (font data loaded, WARNING: GPU texture not checked)

