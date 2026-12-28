# raygui

## Constants

### `RAYGUI_VERSION_MAJOR`

<div class="lang_hdr">

```ruby
Raylib::RAYGUI_VERSION_MAJOR
```

```c
#define RAYGUI_VERSION_MAJOR 5
```


</div>




### `RAYGUI_VERSION_MINOR`

<div class="lang_hdr">

```ruby
Raylib::RAYGUI_VERSION_MINOR
```

```c
#define RAYGUI_VERSION_MINOR 0
```


</div>




### `RAYGUI_VERSION_PATCH`

<div class="lang_hdr">

```ruby
Raylib::RAYGUI_VERSION_PATCH
```

```c
#define RAYGUI_VERSION_PATCH 0
```


</div>




### `RAYGUI_VERSION`

<div class="lang_hdr">

```ruby
Raylib::RAYGUI_VERSION
```

```c
#define RAYGUI_VERSION 5.0
```


</div>




### `STATE_NORMAL`

```ruby
Raylib::STATE_NORMAL
# ->  0
```

Member of `enum GuiState`, "Gui control state".

Normal Gui state


### `STATE_FOCUSED`

```ruby
Raylib::STATE_FOCUSED
# ->  1
```

Member of `enum GuiState`, "Gui control state".

Gui state when the cursor is over a Gui control


### `STATE_PRESSED`

```ruby
Raylib::STATE_PRESSED
# ->  2
```

Member of `enum GuiState`, "Gui control state".

Gui state when the primary cursor button (i.e. left mouse button) is pressed


### `STATE_DISABLED`

```ruby
Raylib::STATE_DISABLED
# ->  3
```

Member of `enum GuiState`, "Gui control state".

GuiState when `GuiDisable()` has been called


### `TEXT_ALIGN_LEFT`

```ruby
Raylib::TEXT_ALIGN_LEFT
# ->  0
```

Member of `enum GuiTextAlignment`, "Gui control text alignment".

_Horizontal_ text alignment *LEFT*


### `TEXT_ALIGN_CENTER`

```ruby
Raylib::TEXT_ALIGN_CENTER
# ->  1
```

Member of `enum GuiTextAlignment`, "Gui control text alignment".

_Horizontal_ text alignment *CENTER*


### `TEXT_ALIGN_RIGHT`

```ruby
Raylib::TEXT_ALIGN_RIGHT
# ->  2
```

Member of `enum GuiTextAlignment`, "Gui control text alignment".

_Horizontal_ text alignment *RIGHT*


### `TEXT_ALIGN_TOP`

```ruby
Raylib::TEXT_ALIGN_TOP
# ->  0
```

Member of `enum GuiTextAlignmentVertical`, "Gui control text alignment vertical".

_Vertical_ text alignment *TOP*


### `TEXT_ALIGN_MIDDLE`

```ruby
Raylib::TEXT_ALIGN_MIDDLE
# ->  1
```

Member of `enum GuiTextAlignmentVertical`, "Gui control text alignment vertical".

_Vertical_ text alignment *MIDDLE*


### `TEXT_ALIGN_BOTTOM`

```ruby
Raylib::TEXT_ALIGN_BOTTOM
# ->  2
```

Member of `enum GuiTextAlignmentVertical`, "Gui control text alignment vertical".

_Vertical_ text alignment *BOTTOM*


### `TEXT_WRAP_NONE`

```ruby
Raylib::TEXT_WRAP_NONE
# ->  0
```

Member of `enum GuiTextWrapMode`, "Gui control text wrap mode".

Text wrap _disabled_


### `TEXT_WRAP_CHAR`

```ruby
Raylib::TEXT_WRAP_CHAR
# ->  1
```

Member of `enum GuiTextWrapMode`, "Gui control text wrap mode".

Text wrap at _character_ boundaries


### `TEXT_WRAP_WORD`

```ruby
Raylib::TEXT_WRAP_WORD
# ->  2
```

Member of `enum GuiTextWrapMode`, "Gui control text wrap mode".

Text wrap at _word_ boundaries


### `DEFAULT`

```ruby
Raylib::DEFAULT
# ->  0
```

Member of `enum GuiControl`, "Gui controls".




### `LABEL`

```ruby
Raylib::LABEL
# ->  1
```

Member of `enum GuiControl`, "Gui controls".

Used also for: LABELBUTTON


### `BUTTON`

```ruby
Raylib::BUTTON
# ->  2
```

Member of `enum GuiControl`, "Gui controls".




### `TOGGLE`

```ruby
Raylib::TOGGLE
# ->  3
```

Member of `enum GuiControl`, "Gui controls".

Used also for: TOGGLEGROUP


### `SLIDER`

```ruby
Raylib::SLIDER
# ->  4
```

Member of `enum GuiControl`, "Gui controls".

Used also for: SLIDERBAR, TOGGLESLIDER


### `PROGRESSBAR`

```ruby
Raylib::PROGRESSBAR
# ->  5
```

Member of `enum GuiControl`, "Gui controls".




### `CHECKBOX`

```ruby
Raylib::CHECKBOX
# ->  6
```

Member of `enum GuiControl`, "Gui controls".




### `COMBOBOX`

```ruby
Raylib::COMBOBOX
# ->  7
```

Member of `enum GuiControl`, "Gui controls".




### `DROPDOWNBOX`

```ruby
Raylib::DROPDOWNBOX
# ->  8
```

Member of `enum GuiControl`, "Gui controls".




### `TEXTBOX`

```ruby
Raylib::TEXTBOX
# ->  9
```

Member of `enum GuiControl`, "Gui controls".

Used also for: TEXTBOXMULTI


### `VALUEBOX`

```ruby
Raylib::VALUEBOX
# ->  10
```

Member of `enum GuiControl`, "Gui controls".




### `TABBAR`

```ruby
Raylib::TABBAR
# ->  11
```

Member of `enum GuiControl`, "Gui controls".




### `LISTVIEW`

```ruby
Raylib::LISTVIEW
# ->  12
```

Member of `enum GuiControl`, "Gui controls".




### `COLORPICKER`

```ruby
Raylib::COLORPICKER
# ->  13
```

Member of `enum GuiControl`, "Gui controls".




### `SCROLLBAR`

```ruby
Raylib::SCROLLBAR
# ->  14
```

Member of `enum GuiControl`, "Gui controls".




### `STATUSBAR`

```ruby
Raylib::STATUSBAR
# ->  15
```

Member of `enum GuiControl`, "Gui controls".




### `BORDER_COLOR_NORMAL`

```ruby
Raylib::BORDER_COLOR_NORMAL
# ->  0
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control border color in STATE_NORMAL


### `BASE_COLOR_NORMAL`

```ruby
Raylib::BASE_COLOR_NORMAL
# ->  1
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control base color in STATE_NORMAL


### `TEXT_COLOR_NORMAL`

```ruby
Raylib::TEXT_COLOR_NORMAL
# ->  2
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control text color in STATE_NORMAL


### `BORDER_COLOR_FOCUSED`

```ruby
Raylib::BORDER_COLOR_FOCUSED
# ->  3
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control border color in STATE_FOCUSED


### `BASE_COLOR_FOCUSED`

```ruby
Raylib::BASE_COLOR_FOCUSED
# ->  4
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control base color in STATE_FOCUSED


### `TEXT_COLOR_FOCUSED`

```ruby
Raylib::TEXT_COLOR_FOCUSED
# ->  5
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control text color in STATE_FOCUSED


### `BORDER_COLOR_PRESSED`

```ruby
Raylib::BORDER_COLOR_PRESSED
# ->  6
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control border color in STATE_PRESSED


### `BASE_COLOR_PRESSED`

```ruby
Raylib::BASE_COLOR_PRESSED
# ->  7
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control base color in STATE_PRESSED


### `TEXT_COLOR_PRESSED`

```ruby
Raylib::TEXT_COLOR_PRESSED
# ->  8
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control text color in STATE_PRESSED


### `BORDER_COLOR_DISABLED`

```ruby
Raylib::BORDER_COLOR_DISABLED
# ->  9
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control border color in STATE_DISABLED


### `BASE_COLOR_DISABLED`

```ruby
Raylib::BASE_COLOR_DISABLED
# ->  10
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control base color in STATE_DISABLED


### `TEXT_COLOR_DISABLED`

```ruby
Raylib::TEXT_COLOR_DISABLED
# ->  11
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control text color in STATE_DISABLED


### `BORDER_WIDTH`

```ruby
Raylib::BORDER_WIDTH
# ->  12
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control border size, 0 for no border


### `TEXT_PADDING`

```ruby
Raylib::TEXT_PADDING
# ->  13
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control text padding, not considering border


### `TEXT_ALIGNMENT`

```ruby
Raylib::TEXT_ALIGNMENT
# ->  14
```

Member of `enum GuiControlProperty`, "Controls BASE properties for every control (RAYGUI_MAX_PROPS_BASE = 16)".

Control text horizontal alignment inside control text bound (after border and padding): 0-Left, 1-Center, 2-Right


### `TEXT_SIZE`

```ruby
Raylib::TEXT_SIZE
# ->  16
```

Member of `enum GuiDefaultProperty`, "DEFAULT control, extended properties".

Text size (glyphs max height)


### `TEXT_SPACING`

```ruby
Raylib::TEXT_SPACING
# ->  17
```

Member of `enum GuiDefaultProperty`, "DEFAULT control, extended properties".

Text spacing between glyphs


### `LINE_COLOR`

```ruby
Raylib::LINE_COLOR
# ->  18
```

Member of `enum GuiDefaultProperty`, "DEFAULT control, extended properties".

Line control color


### `BACKGROUND_COLOR`

```ruby
Raylib::BACKGROUND_COLOR
# ->  19
```

Member of `enum GuiDefaultProperty`, "DEFAULT control, extended properties".

Background color


### `TEXT_LINE_SPACING`

```ruby
Raylib::TEXT_LINE_SPACING
# ->  20
```

Member of `enum GuiDefaultProperty`, "DEFAULT control, extended properties".

Text spacing between lines


### `TEXT_ALIGNMENT_VERTICAL`

```ruby
Raylib::TEXT_ALIGNMENT_VERTICAL
# ->  21
```

Member of `enum GuiDefaultProperty`, "DEFAULT control, extended properties".

Text vertical alignment inside text bounds (after border and padding): 0-Top, 1-Middle, 2-Bottom


### `TEXT_WRAP_MODE`

```ruby
Raylib::TEXT_WRAP_MODE
# ->  22
```

Member of `enum GuiDefaultProperty`, "DEFAULT control, extended properties".

Text wrap-mode inside text bounds


### `GROUP_PADDING`

```ruby
Raylib::GROUP_PADDING
# ->  16
```

Member of `enum GuiToggleProperty`, "Toggle/ToggleGroup".

ToggleGroup separation between toggles


### `SLIDER_WIDTH`

```ruby
Raylib::SLIDER_WIDTH
# ->  16
```

Member of `enum GuiSliderProperty`, "Slider/SliderBar".

Slider size of internal bar


### `SLIDER_PADDING`

```ruby
Raylib::SLIDER_PADDING
# ->  17
```

Member of `enum GuiSliderProperty`, "Slider/SliderBar".

Slider/SliderBar internal bar padding


### `PROGRESS_PADDING`

```ruby
Raylib::PROGRESS_PADDING
# ->  16
```

Member of `enum GuiProgressBarProperty`, "ProgressBar".

ProgressBar internal padding


### `PROGRESS_SIDE`

```ruby
Raylib::PROGRESS_SIDE
# ->  17
```

Member of `enum GuiProgressBarProperty`, "ProgressBar".

ProgressBar increment side: 0-Left->Right, 1-Right->Left


### `ARROWS_SIZE`

```ruby
Raylib::ARROWS_SIZE
# ->  16
```

Member of `enum GuiScrollBarProperty`, "ScrollBar".

ScrollBar arrows size


### `ARROWS_VISIBLE`

```ruby
Raylib::ARROWS_VISIBLE
# ->  17
```

Member of `enum GuiScrollBarProperty`, "ScrollBar".

ScrollBar arrows visible


### `SCROLL_SLIDER_PADDING`

```ruby
Raylib::SCROLL_SLIDER_PADDING
# ->  18
```

Member of `enum GuiScrollBarProperty`, "ScrollBar".

ScrollBar slider internal padding


### `SCROLL_SLIDER_SIZE`

```ruby
Raylib::SCROLL_SLIDER_SIZE
# ->  19
```

Member of `enum GuiScrollBarProperty`, "ScrollBar".

ScrollBar slider size


### `SCROLL_PADDING`

```ruby
Raylib::SCROLL_PADDING
# ->  20
```

Member of `enum GuiScrollBarProperty`, "ScrollBar".

ScrollBar scroll padding from arrows


### `SCROLL_SPEED`

```ruby
Raylib::SCROLL_SPEED
# ->  21
```

Member of `enum GuiScrollBarProperty`, "ScrollBar".

ScrollBar scrolling speed


### `CHECK_PADDING`

```ruby
Raylib::CHECK_PADDING
# ->  16
```

Member of `enum GuiCheckBoxProperty`, "CheckBox".

CheckBox internal check padding


### `COMBO_BUTTON_WIDTH`

```ruby
Raylib::COMBO_BUTTON_WIDTH
# ->  16
```

Member of `enum GuiComboBoxProperty`, "ComboBox".

ComboBox right button width


### `COMBO_BUTTON_SPACING`

```ruby
Raylib::COMBO_BUTTON_SPACING
# ->  17
```

Member of `enum GuiComboBoxProperty`, "ComboBox".

ComboBox button separation


### `ARROW_PADDING`

```ruby
Raylib::ARROW_PADDING
# ->  16
```

Member of `enum GuiDropdownBoxProperty`, "DropdownBox".

DropdownBox arrow separation from border and items


### `DROPDOWN_ITEMS_SPACING`

```ruby
Raylib::DROPDOWN_ITEMS_SPACING
# ->  17
```

Member of `enum GuiDropdownBoxProperty`, "DropdownBox".

DropdownBox items separation


### `DROPDOWN_ARROW_HIDDEN`

```ruby
Raylib::DROPDOWN_ARROW_HIDDEN
# ->  18
```

Member of `enum GuiDropdownBoxProperty`, "DropdownBox".

DropdownBox arrow hidden


### `DROPDOWN_ROLL_UP`

```ruby
Raylib::DROPDOWN_ROLL_UP
# ->  19
```

Member of `enum GuiDropdownBoxProperty`, "DropdownBox".

DropdownBox roll up flag: 0-Roll down, 1-Roll up


### `TEXT_READONLY`

```ruby
Raylib::TEXT_READONLY
# ->  16
```

Member of `enum GuiTextBoxProperty`, "TextBox/TextBoxMulti/ValueBox/Spinner".

TextBox in read-only mode: 0-Text editable, 1-Text read-only


### `SPINNER_BUTTON_WIDTH`

```ruby
Raylib::SPINNER_BUTTON_WIDTH
# ->  16
```

Member of `enum GuiValueBoxProperty`, "ValueBox/Spinner".

Spinner left/right buttons width


### `SPINNER_BUTTON_SPACING`

```ruby
Raylib::SPINNER_BUTTON_SPACING
# ->  17
```

Member of `enum GuiValueBoxProperty`, "ValueBox/Spinner".

Spinner buttons separation


### `LIST_ITEMS_HEIGHT`

```ruby
Raylib::LIST_ITEMS_HEIGHT
# ->  16
```

Member of `enum GuiListViewProperty`, "".

ListView items height


### `LIST_ITEMS_SPACING`

```ruby
Raylib::LIST_ITEMS_SPACING
# ->  17
```

Member of `enum GuiListViewProperty`, "".

ListView items separation


### `SCROLLBAR_WIDTH`

```ruby
Raylib::SCROLLBAR_WIDTH
# ->  18
```

Member of `enum GuiListViewProperty`, "".

ListView scrollbar size (usually width)


### `SCROLLBAR_SIDE`

```ruby
Raylib::SCROLLBAR_SIDE
# ->  19
```

Member of `enum GuiListViewProperty`, "".

ListView scrollbar side: 0-Left side, 1-Right Side


### `LIST_ITEMS_BORDER_NORMAL`

```ruby
Raylib::LIST_ITEMS_BORDER_NORMAL
# ->  20
```

Member of `enum GuiListViewProperty`, "".

ListView items border enabled in normal state


### `LIST_ITEMS_BORDER_WIDTH`

```ruby
Raylib::LIST_ITEMS_BORDER_WIDTH
# ->  21
```

Member of `enum GuiListViewProperty`, "".

ListView items border width


### `TAB_ITEMS_WIDTH`

```ruby
Raylib::TAB_ITEMS_WIDTH
# ->  16
```

Member of `enum GuiTabBarProperty`, "TabBar".

TabBar tab items width


### `TAB_CLOSE_BUTTON`

```ruby
Raylib::TAB_CLOSE_BUTTON
# ->  17
```

Member of `enum GuiTabBarProperty`, "TabBar".

TabBar tab close button: 0-Not shown, 1-Shown


### `TAB_LINE_SIDE`

```ruby
Raylib::TAB_LINE_SIDE
# ->  18
```

Member of `enum GuiTabBarProperty`, "TabBar".

TabBar tabs side: 0-Bottom, 1-Top


### `COLOR_SELECTOR_SIZE`

```ruby
Raylib::COLOR_SELECTOR_SIZE
# ->  16
```

Member of `enum GuiColorPickerProperty`, "ColorPicker".

ColorPicker selector square size


### `HUEBAR_WIDTH`

```ruby
Raylib::HUEBAR_WIDTH
# ->  17
```

Member of `enum GuiColorPickerProperty`, "ColorPicker".

ColorPicker right hue bar width


### `HUEBAR_PADDING`

```ruby
Raylib::HUEBAR_PADDING
# ->  18
```

Member of `enum GuiColorPickerProperty`, "ColorPicker".

ColorPicker right hue bar separation from panel


### `HUEBAR_SELECTOR_HEIGHT`

```ruby
Raylib::HUEBAR_SELECTOR_HEIGHT
# ->  19
```

Member of `enum GuiColorPickerProperty`, "ColorPicker".

ColorPicker right hue bar selector height


### `HUEBAR_SELECTOR_OVERFLOW`

```ruby
Raylib::HUEBAR_SELECTOR_OVERFLOW
# ->  20
```

Member of `enum GuiColorPickerProperty`, "ColorPicker".

ColorPicker right hue bar selector overflow


### `SCROLLBAR_LEFT_SIDE`

<div class="lang_hdr">

```ruby
Raylib::SCROLLBAR_LEFT_SIDE
```

```c
#define SCROLLBAR_LEFT_SIDE 0
```


</div>

Scrollbar on the *left*


### `SCROLLBAR_RIGHT_SIDE`

<div class="lang_hdr">

```ruby
Raylib::SCROLLBAR_RIGHT_SIDE
```

```c
#define SCROLLBAR_RIGHT_SIDE 1
```


</div>

Scrollbar on the *right*


