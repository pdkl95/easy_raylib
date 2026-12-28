# raygui Functions

## functions

### `GuiEnable`

<div class="lang_hdr">

```ruby
Raylib.GuiEnable()
```

```c
void GuiEnable();
```

</div>



Enable gui controls (global state)


### `GuiDisable`

<div class="lang_hdr">

```ruby
Raylib.GuiDisable()
```

```c
void GuiDisable();
```

</div>



Disable gui controls (global state)


### `GuiLock`

<div class="lang_hdr">

```ruby
Raylib.GuiLock()
```

```c
void GuiLock();
```

</div>



Lock gui controls (global state)


### `GuiUnlock`

<div class="lang_hdr">

```ruby
Raylib.GuiUnlock()
```

```c
void GuiUnlock();
```

</div>



Unlock gui controls (global state)


### `GuiIsLocked`

<div class="lang_hdr">

```ruby
Raylib.GuiIsLocked()
```

```c
bool GuiIsLocked();
```

</div>



Check if gui is locked (global state)


### `GuiSetAlpha`

<div class="lang_hdr">

```ruby
Raylib.GuiSetAlpha(alpha)
```

```c
void GuiSetAlpha(float alpha);
```

</div>



Set gui controls alpha (global state), alpha goes from 0.0f to 1.0f


### `GuiSetState`

<div class="lang_hdr">

```ruby
Raylib.GuiSetState(state)
```

```c
void GuiSetState(int state);
```

</div>



Set gui state (global state)


### `GuiGetState`

<div class="lang_hdr">

```ruby
Raylib.GuiGetState()
```

```c
int GuiGetState();
```

</div>



Get gui state (global state)


### `GuiSetFont`

<div class="lang_hdr">

```ruby
Raylib.GuiSetFont(font)
```

```c
void GuiSetFont(Font font);
```

</div>



Set gui custom font (global state)


### `GuiGetFont`

<div class="lang_hdr">

```ruby
Raylib.GuiGetFont()
```

```c
Font GuiGetFont();
```

</div>



Get gui custom font (global state)


### `GuiSetStyle`

<div class="lang_hdr">

```ruby
Raylib.GuiSetStyle(control, property, value)
```

```c
void GuiSetStyle(int control, int property, int value);
```

</div>



Set one style property


### `GuiGetStyle`

<div class="lang_hdr">

```ruby
Raylib.GuiGetStyle(control, property)
```

```c
int GuiGetStyle(int control, int property);
```

</div>



Get one style property


### `GuiLoadStyle`

<div class="lang_hdr">

```ruby
Raylib.GuiLoadStyle(fileName)
```

```c
void GuiLoadStyle(const char * fileName);
```

</div>



Load style file over global style variable (.rgs)


### `GuiLoadStyleDefault`

<div class="lang_hdr">

```ruby
Raylib.GuiLoadStyleDefault()
```

```c
void GuiLoadStyleDefault();
```

</div>



Load style default over global style


### `GuiEnableTooltip`

<div class="lang_hdr">

```ruby
Raylib.GuiEnableTooltip()
```

```c
void GuiEnableTooltip();
```

</div>



Enable gui tooltips (global state)


### `GuiDisableTooltip`

<div class="lang_hdr">

```ruby
Raylib.GuiDisableTooltip()
```

```c
void GuiDisableTooltip();
```

</div>



Disable gui tooltips (global state)


### `GuiSetTooltip`

<div class="lang_hdr">

```ruby
Raylib.GuiSetTooltip(tooltip)
```

```c
void GuiSetTooltip(const char * tooltip);
```

</div>



Set tooltip string


### `GuiIconText`

<div class="lang_hdr">

```ruby
Raylib.GuiIconText(iconId, text)
```

```c
const char * GuiIconText(int iconId, const char * text);
```

</div>



Get text with icon id prepended (if supported)


### `GuiSetIconScale`

<div class="lang_hdr">

```ruby
Raylib.GuiSetIconScale(scale)
```

```c
void GuiSetIconScale(int scale);
```

</div>



Set default icon drawing size


### `GuiGetIcons`

<div class="lang_hdr">

```ruby
Raylib.GuiGetIcons()
```

```c
unsigned int * GuiGetIcons();
```

</div>



Get raygui icons data pointer


### `GuiLoadIcons`

<div class="lang_hdr">

```ruby
Raylib.GuiLoadIcons(fileName, loadIconsName)
```

```c
char ** GuiLoadIcons(const char * fileName, bool loadIconsName);
```

</div>



Load raygui icons file (.rgi) into internal icons data


### `GuiDrawIcon`

<div class="lang_hdr">

```ruby
Raylib.GuiDrawIcon(iconId, posX, posY, pixelSize, color)
```

```c
void GuiDrawIcon(int iconId, int posX, int posY, int pixelSize, Color color);
```

</div>



Draw icon using pixel size at specified position


### `GuiGetTextWidth`

<div class="lang_hdr">

```ruby
Raylib.GuiGetTextWidth(text)
```

```c
int GuiGetTextWidth(const char * text);
```

</div>



Get text width considering gui style and icon size (if required)

