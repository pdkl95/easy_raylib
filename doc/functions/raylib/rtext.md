# raylib Functions

## rtext

### `GetFontDefault`

<div class="lang_hdr">

```ruby
Raylib.GetFontDefault()
```

```c
Font GetFontDefault();
```

</div>



Get the default Font


### `LoadFont`

<div class="lang_hdr">

```ruby
Raylib.LoadFont(fileName)
```

```c
Font LoadFont(const char * fileName);
```

</div>

- `codepoints` should be a [CArray](/c_array.md)
- `codepoints` will create a [CArray](/c_array.md) when given an Array

Load font from file into GPU memory (VRAM)


### `LoadFontEx`

<div class="lang_hdr">

```ruby
Raylib.LoadFontEx(fileName, fontSize, codepoints, codepointCount)
```

```c
Font LoadFontEx(const char * fileName, int fontSize, const int * codepoints, int codepointCount);
```

</div>



Load font from file with defined codepoints and generation size, use NULL for codepoints and 0 for codepointCount to load the default character set, font size is provided in pixels height


### `LoadFontFromImage`

<div class="lang_hdr">

```ruby
Raylib.LoadFontFromImage(image, key, firstChar)
```

```c
Font LoadFontFromImage(Image image, Color key, int firstChar);
```

</div>



Load font from Image (XNA style)


### `LoadFontFromMemory`

<div class="lang_hdr">

```ruby
Raylib.LoadFontFromMemory(fileType, fileData, dataSize, fontSize, codepoints, codepointCount)
```

```c
Font LoadFontFromMemory(const char * fileType, const unsigned char * fileData, int dataSize, int fontSize, const int * codepoints, int codepointCount);
```

</div>



Load font from memory buffer, fileType refers to extension: i.e. '.ttf'


### `IsFontValid`

<div class="lang_hdr">

```ruby
Raylib.IsFontValid(font)
```

```c
bool IsFontValid(Font font);
```

</div>



Check if font is valid (font data loaded, WARNING: GPU texture not checked)


### `LoadFontData`

<div class="lang_hdr">

```ruby
Raylib.LoadFontData(fileData, dataSize, fontSize, codepoints, codepointCount, type, glyphCount)
```

```c
GlyphInfo * LoadFontData(const unsigned char * fileData, int dataSize, int fontSize, const int * codepoints, int codepointCount, int type, int * glyphCount);
```

</div>

- `glyphCount` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Load font data for further use


### `GenImageFontAtlas`

<div class="lang_hdr">

```ruby
Raylib.GenImageFontAtlas(glyphs, glyphRecs, glyphCount, fontSize, padding, packMethod)
```

```c
Image GenImageFontAtlas(const GlyphInfo * glyphs, Rectangle ** glyphRecs, int glyphCount, int fontSize, int padding, int packMethod);
```

</div>



Generate image font atlas using chars info


### `UnloadFontData`

<div class="lang_hdr">

```ruby
Raylib.UnloadFontData(glyphs, glyphCount)
```

```c
void UnloadFontData(GlyphInfo * glyphs, int glyphCount);
```

</div>



Unload font chars info data (RAM)


### `UnloadFont`

<div class="lang_hdr">

```ruby
Raylib.UnloadFont(font)
```

```c
void UnloadFont(Font font);
```

</div>



Unload font from GPU memory (VRAM)


### `ExportFontAsCode`

<div class="lang_hdr">

```ruby
Raylib.ExportFontAsCode(font, fileName)
```

```c
bool ExportFontAsCode(Font font, const char * fileName);
```

</div>



Export font as code file, returns true on success


### `DrawFPS`

<div class="lang_hdr">

```ruby
Raylib.DrawFPS(posX, posY)
```

```c
void DrawFPS(int posX, int posY);
```

</div>



Draw current FPS


### `DrawText`

<div class="lang_hdr">

```ruby
Raylib.DrawText(text, posX, posY, fontSize, color)
```

```c
void DrawText(const char * text, int posX, int posY, int fontSize, Color color);
```

</div>



Draw text (using default font)


### `DrawTextEx`

<div class="lang_hdr">

```ruby
Raylib.DrawTextEx(font, text, position, fontSize, spacing, tint)
```

```c
void DrawTextEx(Font font, const char * text, Vector2 position, float fontSize, float spacing, Color tint);
```

</div>



Draw text using font and additional parameters


### `DrawTextPro`

<div class="lang_hdr">

```ruby
Raylib.DrawTextPro(font, text, position, origin, rotation, fontSize, spacing, tint)
```

```c
void DrawTextPro(Font font, const char * text, Vector2 position, Vector2 origin, float rotation, float fontSize, float spacing, Color tint);
```

</div>



Draw text using Font and pro parameters (rotation)


### `DrawTextCodepoint`

<div class="lang_hdr">

```ruby
Raylib.DrawTextCodepoint(font, codepoint, position, fontSize, tint)
```

```c
void DrawTextCodepoint(Font font, int codepoint, Vector2 position, float fontSize, Color tint);
```

</div>



Draw one character (codepoint)


### `DrawTextCodepoints`

<div class="lang_hdr">

```ruby
Raylib.DrawTextCodepoints(font, codepoints, codepointCount, position, fontSize, spacing, tint)
```

```c
void DrawTextCodepoints(Font font, const int * codepoints, int codepointCount, Vector2 position, float fontSize, float spacing, Color tint);
```

</div>



Draw multiple characters (codepoint)


### `SetTextLineSpacing`

<div class="lang_hdr">

```ruby
Raylib.SetTextLineSpacing(spacing)
```

```c
void SetTextLineSpacing(int spacing);
```

</div>



Set vertical line spacing when drawing with line-breaks


### `MeasureText`

<div class="lang_hdr">

```ruby
Raylib.MeasureText(text, fontSize)
```

```c
int MeasureText(const char * text, int fontSize);
```

</div>



Measure string width for default font


### `MeasureTextEx`

<div class="lang_hdr">

```ruby
Raylib.MeasureTextEx(font, text, fontSize, spacing)
```

```c
Vector2 MeasureTextEx(Font font, const char * text, float fontSize, float spacing);
```

</div>



Measure string size for Font


### `MeasureTextCodepoints`

<div class="lang_hdr">

```ruby
Raylib.MeasureTextCodepoints(font, codepoints, length, fontSize, spacing)
```

```c
Vector2 MeasureTextCodepoints(Font font, const int * codepoints, int length, float fontSize, float spacing);
```

</div>



Measure string size for an existing array of codepoints for Font


### `GetGlyphIndex`

<div class="lang_hdr">

```ruby
Raylib.GetGlyphIndex(font, codepoint)
```

```c
int GetGlyphIndex(Font font, int codepoint);
```

</div>



Get glyph index position in font for a codepoint (unicode character), fallback to '?' if not found


### `GetGlyphInfo`

<div class="lang_hdr">

```ruby
Raylib.GetGlyphInfo(font, codepoint)
```

```c
GlyphInfo GetGlyphInfo(Font font, int codepoint);
```

</div>



Get glyph font info data for a codepoint (unicode character), fallback to '?' if not found


### `GetGlyphAtlasRec`

<div class="lang_hdr">

```ruby
Raylib.GetGlyphAtlasRec(font, codepoint)
```

```c
Rectangle GetGlyphAtlasRec(Font font, int codepoint);
```

</div>



Get glyph rectangle in font atlas for a codepoint (unicode character), fallback to '?' if not found


### `LoadUTF8`

<div class="lang_hdr">

```ruby
Raylib.LoadUTF8(codepoints, length)
```

```c
char * LoadUTF8(const int * codepoints, int length);
```

</div>



Load UTF-8 text encoded from codepoints array


### `UnloadUTF8`

<div class="lang_hdr">

```ruby
Raylib.UnloadUTF8(text)
```

```c
void UnloadUTF8(char * text);
```

</div>



Unload UTF-8 text encoded from codepoints array


### `GetCodepointCount`

<div class="lang_hdr">

```ruby
Raylib.GetCodepointCount(text)
```

```c
int GetCodepointCount(const char * text);
```

</div>



Get total number of codepoints in a UTF-8 encoded string


### `GetCodepoint`

<div class="lang_hdr">

```ruby
Raylib.GetCodepoint(text, codepointSize)
```

```c
int GetCodepoint(const char * text, int * codepointSize);
```

</div>

- `codepointSize` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Get next codepoint in a UTF-8 encoded string, 0x3f('?') is returned on failure


### `LoadTextLines`

<div class="lang_hdr">

```ruby
Raylib.LoadTextLines(text, count)
```

```c
char ** LoadTextLines(const char * text, int * count);
```

</div>

- `count` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Load text as separate lines ('\n')


### `UnloadTextLines`

<div class="lang_hdr">

```ruby
Raylib.UnloadTextLines(text, lineCount)
```

```c
void UnloadTextLines(char ** text, int lineCount);
```

</div>



Unload text lines


### `TextLength`

<div class="lang_hdr">

```ruby
Raylib.TextLength(text)
```

```c
unsigned int TextLength(const char * text);
```

</div>



Get text length, checks for '\0' ending


### `TextSubtext`

<div class="lang_hdr">

```ruby
Raylib.TextSubtext(text, position, length)
```

```c
const char * TextSubtext(const char * text, int position, int length);
```

</div>



Get a piece of a text string


### `GetTextBetween`

<div class="lang_hdr">

```ruby
Raylib.GetTextBetween(text, begin, end)
```

```c
char * GetTextBetween(const char * text, const char * begin, const char * end);
```

</div>



Get text between two strings


### `TextSplit`

<div class="lang_hdr">

```ruby
Raylib.TextSplit(text, delimiter, count)
```

```c
char ** TextSplit(const char * text, char delimiter, int * count);
```

</div>

- `count` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Split text into multiple strings, using MAX_TEXTSPLIT_COUNT static strings


### `TextToUpper`

<div class="lang_hdr">

```ruby
Raylib.TextToUpper(text)
```

```c
char * TextToUpper(const char * text);
```

</div>



Get upper case version of provided string


### `TextToLower`

<div class="lang_hdr">

```ruby
Raylib.TextToLower(text)
```

```c
char * TextToLower(const char * text);
```

</div>



Get lower case version of provided string


### `TextToPascal`

<div class="lang_hdr">

```ruby
Raylib.TextToPascal(text)
```

```c
char * TextToPascal(const char * text);
```

</div>



Get Pascal case notation version of provided string


### `TextToSnake`

<div class="lang_hdr">

```ruby
Raylib.TextToSnake(text)
```

```c
char * TextToSnake(const char * text);
```

</div>



Get Snake case notation version of provided string


### `TextToCamel`

<div class="lang_hdr">

```ruby
Raylib.TextToCamel(text)
```

```c
char * TextToCamel(const char * text);
```

</div>



Get Camel case notation version of provided string


### `TextToInteger`

<div class="lang_hdr">

```ruby
Raylib.TextToInteger(text)
```

```c
int TextToInteger(const char * text);
```

</div>



Get integer value from text


### `TextToFloat`

<div class="lang_hdr">

```ruby
Raylib.TextToFloat(text)
```

```c
float TextToFloat(const char * text);
```

</div>



Get float value from text

