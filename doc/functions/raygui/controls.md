# raygui Functions

## controls

### `GuiWindowBox`

<div class="lang_hdr">

```ruby
Raylib.GuiWindowBox(bounds, title)
```

```c
int GuiWindowBox(Rectangle bounds, const char * title);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Window Box control, shows a window that can be closed


### `GuiGroupBox`

<div class="lang_hdr">

```ruby
Raylib.GuiGroupBox(bounds, text)
```

```c
int GuiGroupBox(Rectangle bounds, const char * text);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Group Box control with text name


### `GuiLine`

<div class="lang_hdr">

```ruby
Raylib.GuiLine(bounds, text)
```

```c
int GuiLine(Rectangle bounds, const char * text);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Line separator control, could contain text


### `GuiPanel`

<div class="lang_hdr">

```ruby
Raylib.GuiPanel(bounds, text)
```

```c
int GuiPanel(Rectangle bounds, const char * text);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Panel control, useful to group controls


### `GuiTabBar`

<div class="lang_hdr">

```ruby
Raylib.GuiTabBar(bounds, text, hscroll, active)
```

```c
int GuiTabBar(Rectangle bounds, const char * text, int * hscroll, int * active);
```

</div>

- `hscroll` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- `active` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Tab Bar control


### `GuiTabBarEx`

<div class="lang_hdr">

```ruby
Raylib.GuiTabBarEx(bounds, text, count, hscroll, active, focus)
```

```c
int GuiTabBarEx(Rectangle bounds, char ** text, int count, int * hscroll, int * active, int * focus);
```

</div>

- `hscroll` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- `active` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- `focus` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Tab Bar control, using text entries list and returning focus entry


### `GuiScrollPanel`

<div class="lang_hdr">

```ruby
Raylib.GuiScrollPanel(bounds, text, content, scroll, view)
```

```c
int GuiScrollPanel(Rectangle bounds, const char * text, Rectangle content, Vector2 * scroll, Rectangle * view);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Scroll Panel control


### `GuiLabel`

<div class="lang_hdr">

```ruby
Raylib.GuiLabel(bounds, text)
```

```c
int GuiLabel(Rectangle bounds, const char * text);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Label control


### `GuiButton`

<div class="lang_hdr">

```ruby
Raylib.GuiButton(bounds, text)
```

```c
int GuiButton(Rectangle bounds, const char * text);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Button control, returns true when clicked


### `GuiLabelButton`

<div class="lang_hdr">

```ruby
Raylib.GuiLabelButton(bounds, text)
```

```c
int GuiLabelButton(Rectangle bounds, const char * text);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Label button control, returns true when clicked


### `GuiToggle`

<div class="lang_hdr">

```ruby
Raylib.GuiToggle(bounds, text, active)
```

```c
int GuiToggle(Rectangle bounds, const char * text, bool * active);
```

</div>

- `active` should be a [MutableBool](/the_pass_by_reference_problem.md#mutablebool)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Toggle Button control


### `GuiToggleGroup`

<div class="lang_hdr">

```ruby
Raylib.GuiToggleGroup(bounds, text, active)
```

```c
int GuiToggleGroup(Rectangle bounds, const char * text, int * active);
```

</div>

- `active` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Toggle Group control


### `GuiToggleSlider`

<div class="lang_hdr">

```ruby
Raylib.GuiToggleSlider(bounds, text, active)
```

```c
int GuiToggleSlider(Rectangle bounds, const char * text, int * active);
```

</div>

- `active` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Toggle Slider control


### `GuiCheckBox`

<div class="lang_hdr">

```ruby
Raylib.GuiCheckBox(bounds, text, checked)
```

```c
int GuiCheckBox(Rectangle bounds, const char * text, bool * checked);
```

</div>

- `checked` should be a [MutableBool](/the_pass_by_reference_problem.md#mutablebool)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Check Box control, returns true when active


### `GuiComboBox`

<div class="lang_hdr">

```ruby
Raylib.GuiComboBox(bounds, text, active)
```

```c
int GuiComboBox(Rectangle bounds, const char * text, int * active);
```

</div>

- `active` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Combo Box control


### `GuiDropdownBox`

<div class="lang_hdr">

```ruby
Raylib.GuiDropdownBox(bounds, text, active, editMode)
```

```c
int GuiDropdownBox(Rectangle bounds, const char * text, int * active, bool editMode);
```

</div>

- `active` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Dropdown Box control


### `GuiSpinner`

<div class="lang_hdr">

```ruby
Raylib.GuiSpinner(bounds, text, value, minValue, maxValue, editMode)
```

```c
int GuiSpinner(Rectangle bounds, const char * text, int * value, int minValue, int maxValue, bool editMode);
```

</div>

- `value` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Spinner control


### `GuiValueBox`

<div class="lang_hdr">

```ruby
Raylib.GuiValueBox(bounds, text, value, minValue, maxValue, editMode)
```

```c
int GuiValueBox(Rectangle bounds, const char * text, int * value, int minValue, int maxValue, bool editMode);
```

</div>

- `value` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Value Box control, updates input text with numbers


### `GuiValueBoxFloat`

<div class="lang_hdr">

```ruby
Raylib.GuiValueBoxFloat(bounds, text, textValue, value, editMode)
```

```c
int GuiValueBoxFloat(Rectangle bounds, const char * text, char * textValue, float * value, bool editMode);
```

</div>

- `value` should be a [MutableFloat](/the_pass_by_reference_problem.md#mutablefloat)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Value box control for float values


### `GuiTextBox`

<div class="lang_hdr">

```ruby
Raylib.GuiTextBox(bounds, text, textSize, editMode)
```

```c
int GuiTextBox(Rectangle bounds, char * text, int textSize, bool editMode);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Text Box control, updates input text


### `GuiSlider`

<div class="lang_hdr">

```ruby
Raylib.GuiSlider(bounds, textLeft, textRight, value, minValue, maxValue)
```

```c
int GuiSlider(Rectangle bounds, const char * textLeft, const char * textRight, float * value, float minValue, float maxValue);
```

</div>

- `value` should be a [MutableFloat](/the_pass_by_reference_problem.md#mutablefloat)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Slider control


### `GuiSliderBar`

<div class="lang_hdr">

```ruby
Raylib.GuiSliderBar(bounds, textLeft, textRight, value, minValue, maxValue)
```

```c
int GuiSliderBar(Rectangle bounds, const char * textLeft, const char * textRight, float * value, float minValue, float maxValue);
```

</div>

- `value` should be a [MutableFloat](/the_pass_by_reference_problem.md#mutablefloat)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Slider Bar control


### `GuiProgressBar`

<div class="lang_hdr">

```ruby
Raylib.GuiProgressBar(bounds, textLeft, textRight, value, minValue, maxValue)
```

```c
int GuiProgressBar(Rectangle bounds, const char * textLeft, const char * textRight, float * value, float minValue, float maxValue);
```

</div>

- `value` should be a [MutableFloat](/the_pass_by_reference_problem.md#mutablefloat)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Progress Bar control


### `GuiStatusBar`

<div class="lang_hdr">

```ruby
Raylib.GuiStatusBar(bounds, text)
```

```c
int GuiStatusBar(Rectangle bounds, const char * text);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Status Bar control, shows info text


### `GuiDummyRec`

<div class="lang_hdr">

```ruby
Raylib.GuiDummyRec(bounds, text)
```

```c
int GuiDummyRec(Rectangle bounds, const char * text);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Dummy control for placeholders


### `GuiGrid`

<div class="lang_hdr">

```ruby
Raylib.GuiGrid(bounds, text, spacing, subdivs, mouseCell)
```

```c
int GuiGrid(Rectangle bounds, const char * text, float spacing, int subdivs, Vector2 * mouseCell);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Grid control


### `GuiListView`

<div class="lang_hdr">

```ruby
Raylib.GuiListView(bounds, text, scrollIndex, active)
```

```c
int GuiListView(Rectangle bounds, const char * text, int * scrollIndex, int * active);
```

</div>

- `active` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- `scrollIndex` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

List View control


### `GuiListViewEx`

<div class="lang_hdr">

```ruby
Raylib.GuiListViewEx(bounds, text, count, scrollIndex, active, focus)
```

```c
int GuiListViewEx(Rectangle bounds, char ** text, int count, int * scrollIndex, int * active, int * focus);
```

</div>

- `focus` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- `active` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- `scrollIndex` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

List View control, using text entries list and returning focus entry


### `GuiMessageBox`

<div class="lang_hdr">

```ruby
Raylib.GuiMessageBox(bounds, title, message, btnText, btnActive)
```

```c
int GuiMessageBox(Rectangle bounds, const char * title, const char * message, const char * btnText, int * btnActive);
```

</div>

- `btnActive` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Message Box control, displays a message


### `GuiTextInputBox`

<div class="lang_hdr">

```ruby
Raylib.GuiTextInputBox(bounds, title, message, text, textSize, btnText, btnActive, secretViewActive)
```

```c
int GuiTextInputBox(Rectangle bounds, const char * title, const char * message, char * text, int textSize, const char * btnText, int * btnActive, bool * secretViewActive);
```

</div>

- `btnActive` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Text Input Box control, ask for text, supports secret


### `GuiColorPicker`

<div class="lang_hdr">

```ruby
Raylib.GuiColorPicker(bounds, text, color)
```

```c
int GuiColorPicker(Rectangle bounds, const char * text, Color * color);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Color Picker control, includes Color bar controls


### `GuiColorPanel`

<div class="lang_hdr">

```ruby
Raylib.GuiColorPanel(bounds, text, color)
```

```c
int GuiColorPanel(Rectangle bounds, const char * text, Color * color);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Color Panel control


### `GuiColorBarAlpha`

<div class="lang_hdr">

```ruby
Raylib.GuiColorBarAlpha(bounds, text, alpha)
```

```c
int GuiColorBarAlpha(Rectangle bounds, const char * text, float * alpha);
```

</div>

- `alpha` should be a [MutableFloat](/the_pass_by_reference_problem.md#mutablefloat)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Color Bar Alpha control


### `GuiColorBarHue`

<div class="lang_hdr">

```ruby
Raylib.GuiColorBarHue(bounds, text, value)
```

```c
int GuiColorBarHue(Rectangle bounds, const char * text, float * value);
```

</div>

- `value` should be a [MutableFloat](/the_pass_by_reference_problem.md#mutablefloat)
- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Color Bar Hue control


### `GuiColorPickerHSV`

<div class="lang_hdr">

```ruby
Raylib.GuiColorPickerHSV(bounds, text, colorHsv)
```

```c
int GuiColorPickerHSV(Rectangle bounds, const char * text, Vector3 * colorHsv);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Color Picker control, using Hue-Saturation-Value color data, includes Color bar controls


### `GuiColorPanelHSV`

<div class="lang_hdr">

```ruby
Raylib.GuiColorPanelHSV(bounds, text, colorHsv)
```

```c
int GuiColorPanelHSV(Rectangle bounds, const char * text, Vector3 * colorHsv);
```

</div>

- This function's return value is modified by [`EasyRaylib::Options.transform_int_0_return_into_false`](/runtime_options.md#transform_int_0_return_into_false)

Color Panel control, using Hue-Saturation-Value color data

