#include "easy_raylib.h"

ID replace_id;

extern int copy_of_RAYGUI_VALUEBOX_MAX_CHARS;

/*****/

static VALUE erl_GuiWindowBox(VALUE self, VALUE bounds, VALUE text)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ret = GuiWindowBox(*rbounds, StringValueCStr(text));
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiGroupBox(VALUE self, VALUE bounds, VALUE text)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ret = GuiGroupBox(*rbounds, StringValueCStr(text));
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiLine(VALUE self, VALUE bounds, VALUE text)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ret = GuiLine(*rbounds, StringValueCStrOrNULL(text));
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiPanel(VALUE self, VALUE bounds, VALUE text)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    const char *ptext = NULL;
    if (!NIL_P(text)) {
        ptext = StringValueCStr(text);
    }
    int ret = GuiPanel(*rbounds, ptext);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiTabBar(VALUE self, VALUE bounds, VALUE text, VALUE hscroll, VALUE active)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    const char *text_str = StringValueCStr(text);
    int ihscroll = GET_MutableInteger(hscroll);
    int iactive = GET_MutableInteger(active);
    int ret = GuiTabBar(*rbounds, text_str, &ihscroll, &iactive);
    SET_MutableInteger(active, iactive);
    SET_MutableInteger(hscroll, ihscroll);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiTabBarEx(VALUE self, VALUE bounds, VALUE text, VALUE count, VALUE hscroll, VALUE active, VALUE focus)
{
    Check_Type(text, T_ARRAY);

    static int tabcapacity = 0;
    static char **textptrbuf = NULL;

    int tabcount = NUM2INT(count);

    if ((textptrbuf == NULL) || (tabcount > tabcapacity)) {
        int old_tabcapacity = tabcapacity;
        if (tabcapacity < 1) {
            tabcapacity = 1;
        }
        while (tabcount >= tabcapacity) {
            tabcapacity *= 2;
        }
        if ((textptrbuf == NULL) || (old_tabcapacity != tabcapacity)) {
            textptrbuf = ERL_REALLOC(textptrbuf, sizeof(char *) * tabcapacity);
        }
    }

    for (int i=0; i<tabcount; i++) {
        VALUE tabtext = rb_ary_entry(text, i);
        textptrbuf[i] = StringValueCStr(tabtext);
    }

    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ihscroll = GET_MutableInteger(hscroll);
    int iactive = GET_MutableInteger(active);
    int ifocus = GET_MutableInteger(focus);
    int ret = GuiTabBarEx(*rbounds, textptrbuf, tabcount, &ihscroll, &iactive, &ifocus);
    SET_MutableInteger(focus, ifocus);
    SET_MutableInteger(active, iactive);
    SET_MutableInteger(hscroll, ihscroll);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiScrollPanel(VALUE self, VALUE bounds, VALUE text, VALUE content, VALUE scroll, VALUE view)
{
    Rectangle *rbounds  = VALUE2Rectangle(bounds);
    Rectangle *rcontent = VALUE2Rectangle(content);
    Vector2   *vscroll  = VALUE2Vector2(scroll);
    Rectangle *rview    = NULL;
    if (!NIL_P(view)) {
        rview = VALUE2Rectangle(view);
    }
    int ret = GuiScrollPanel(*rbounds,
                             StringValueCStrOrNULL(text),
                             *rcontent,
                             vscroll,
                             rview);
    return INT_OR_FALSE(ret);
}

/*****/

static VALUE erl_GuiLabel(VALUE self, VALUE bounds, VALUE text)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ret = GuiLabel(*rbounds, StringValueCStr(text));
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiButton(VALUE self, VALUE bounds, VALUE text)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ret = GuiButton(*rbounds, StringValueCStr(text));
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiLabelButton(VALUE self, VALUE bounds, VALUE text)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ret = GuiLabelButton(*rbounds, StringValueCStr(text));
    return INT_OR_FALSE(ret);
}

/*****/

static VALUE erl_GuiToggle(VALUE self, VALUE bounds, VALUE text, VALUE active)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    bool bactive = GET_MutableBool(active);
    int ret = GuiToggle(*rbounds, StringValueCStr(text), &bactive);
    SET_MutableBool(active, bactive);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiToggleGroup(VALUE self, VALUE bounds, VALUE text, VALUE active)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int iactive = GET_MutableInteger(active);
    int ret = GuiToggleGroup(*rbounds, StringValueCStr(text), &iactive);
    SET_MutableInteger(active, iactive);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiToggleSlider(VALUE self, VALUE bounds, VALUE text, VALUE active)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int iactive = GET_MutableInteger(active);
    int ret = GuiToggleSlider(*rbounds, StringValueCStr(text), &iactive);
    SET_MutableInteger(active, iactive);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiCheckBox(VALUE self, VALUE bounds, VALUE text, VALUE checked)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    bool bchecked = GET_MutableBool(checked);
    int ret = GuiCheckBox(*rbounds, StringValueCStr(text), &bchecked);
    SET_MutableBool(checked, bchecked);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiComboBox(VALUE self, VALUE bounds, VALUE text, VALUE active)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int iactive = GET_MutableInteger(active);
    int ret = GuiComboBox(*rbounds, StringValueCStr(text), &iactive);
    SET_MutableInteger(active, iactive);
    return INT_OR_FALSE(ret);
}

/*****/

static VALUE erl_GuiDropdownBox(VALUE self, VALUE bounds, VALUE text, VALUE active, VALUE editMode)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int iactive = GET_MutableInteger(active);
    int ret = GuiDropdownBox(*rbounds, StringValueCStr(text), &iactive, RTEST(editMode));
    SET_MutableInteger(active, iactive);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiSpinner(VALUE self, VALUE bounds, VALUE text, VALUE value, VALUE minValue, VALUE maxValue, VALUE editMode)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ivalue = GET_MutableInteger(value);
    int ret = GuiSpinner(*rbounds, StringValueCStrOrNULL(text), &ivalue, NUM2INT(minValue), NUM2INT(maxValue),RTEST(editMode));
    SET_MutableInteger(value, ivalue);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiValueBox(VALUE self, VALUE bounds, VALUE text, VALUE value, VALUE minValue, VALUE maxValue, VALUE editMode)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ivalue = GET_MutableInteger(value);
    int ret = GuiValueBox(*rbounds, StringValueCStrOrNULL(text), &ivalue, NUM2INT(minValue), NUM2INT(maxValue),RTEST(editMode));
    SET_MutableInteger(value, ivalue);
    return INT_OR_FALSE(ret);
}


static VALUE erl_GuiValueBoxFloat(VALUE self, VALUE bounds, VALUE text, VALUE textValue, VALUE value, VALUE editMode)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    float fvalue = GET_MutableFloat(value);

    int tsize = copy_of_RAYGUI_VALUEBOX_MAX_CHARS;

    static int buf_size = 0;
    static int buf_alloc_size = 0;
    static char *buf = NULL;
    if (buf_size < tsize) {
        buf_size = tsize;
        buf_alloc_size = buf_size + 1;
        buf = ERL_REALLOC(buf, sizeof(char) * buf_alloc_size);
    }

    snprintf(buf, buf_alloc_size, "%s", StringValueCStr(textValue));

    int ret = GuiValueBoxFloat(*rbounds, StringValueCStr(text), buf, &fvalue, RTEST(editMode));

    VALUE new_text = rb_str_new_cstr(buf);
    rb_str_replace(text, new_text);
    SET_MutableFloat(value, fvalue);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiTextBox(VALUE self, VALUE bounds, VALUE text, VALUE textSize, VALUE editMode)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);

    int tsize = NUM2INT(textSize);
    if (tsize < 1) {
        rb_raise(rb_eArgError, "textSize must be greater than zero");
    }

    static int buf_size = 0;
    static int buf_alloc_size = 0;
    static char *buf = NULL;
    if (buf_size < tsize) {
        buf_size = tsize;
        buf_alloc_size = buf_size + 1;
        buf = ERL_REALLOC(buf, sizeof(char) * buf_alloc_size);
    }

    const char *ptext = NULL;
    if (!NIL_P(text)) {
        ptext = StringValueCStr(text);
    }
    snprintf(buf, buf_alloc_size, "%s", ptext);

    int ret = GuiTextBox(*rbounds, buf, tsize, RTEST(editMode));

    if (!NIL_P(text)) {
        VALUE new_text = rb_str_new_cstr(buf);
        rb_str_replace(text, new_text);
    }
    return INT_OR_FALSE(ret);
}

/*****/

static VALUE erl_GuiSlider(VALUE self, VALUE bounds, VALUE textLeft, VALUE textRight, VALUE value, VALUE minValue, VALUE maxValue)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    float fvalue = GET_MutableFloat(value);
    int ret = GuiSlider(*rbounds,
                        StringValueCStrOrNULL(textLeft),
                        StringValueCStrOrNULL(textRight),
                        &fvalue,
                        (float)NUM2DBL(minValue),
                        (float)NUM2DBL(maxValue));
    SET_MutableFloat(value, fvalue);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiSliderBar(VALUE self, VALUE bounds, VALUE textLeft, VALUE textRight, VALUE value, VALUE minValue, VALUE maxValue)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    float fvalue = GET_MutableFloat(value);
    int ret = GuiSliderBar(*rbounds,
                           StringValueCStrOrNULL(textLeft),
                           StringValueCStrOrNULL(textRight),
                           &fvalue,
                           (float)NUM2DBL(minValue),
                           (float)NUM2DBL(maxValue));
    SET_MutableFloat(value, fvalue);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiProgressBar(VALUE self, VALUE bounds, VALUE textLeft, VALUE textRight, VALUE value, VALUE minValue, VALUE maxValue)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    char *ptextLeft = NULL;
    if (!NIL_P(textLeft)) {
        ptextLeft = StringValueCStr(textLeft);
    }
    char *ptextRight = NULL;
    if (!NIL_P(textRight)) {
        ptextRight = StringValueCStr(textRight);
    }
    float fvalue = GET_MutableFloat(value);
    int ret = GuiProgressBar(*rbounds,
                             ptextLeft,
                             ptextRight,
                             &fvalue,
                             (float)NUM2DBL(minValue),
                             (float)NUM2DBL(maxValue));
    SET_MutableFloat(value, fvalue);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiStatusBar(VALUE self, VALUE bounds, VALUE text)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    const char *ptext = NULL;\
    if (!NIL_P(text)) {
        ptext = StringValueCStr(text);
    }
    int ret = GuiStatusBar(*rbounds, ptext);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiDummyRec(VALUE self, VALUE bounds, VALUE text)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ret = GuiDummyRec(*rbounds, StringValueCStr(text));
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiGrid(VALUE self, VALUE bounds, VALUE text, VALUE spacing, VALUE subdivs, VALUE mouseCell)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    Vector2 *vmouseCell = NULL;
    if (!NIL_P(mouseCell)) {
        vmouseCell = VALUE2Vector2(mouseCell);
    }
    int ret = GuiGrid(*rbounds,
                      StringValueCStrOrNULL(text),
                      NUM2DBL(spacing), NUM2INT(subdivs), vmouseCell);
    return INT_OR_FALSE(ret);
}

/*****/

static VALUE erl_GuiListView(VALUE self, VALUE bounds, VALUE text, VALUE scrollIndex, VALUE active)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int iactive      = GET_MutableInteger(active);
    int iscrollIndex = GET_MutableInteger(scrollIndex);
    int ret = GuiListView(*rbounds,
                          StringValueCStr(text),
                          &iscrollIndex,
                          &iactive);
    SET_MutableInteger(scrollIndex, iscrollIndex);
    SET_MutableInteger(active,      iactive);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiListViewEx(VALUE self, VALUE bounds, VALUE text, VALUE count, VALUE scrollIndex, VALUE active, VALUE focus)
{
    Check_Type(text, T_ARRAY);

    static int item_capacity = 0;
    static char **textptrbuf = NULL;

    int item_count = NUM2INT(count);

    if ((textptrbuf == NULL) || (item_count > item_capacity)) {
        int old_item_capacity = item_capacity;
        if (item_capacity < 1) {
            item_capacity = 1;
        }
        while (item_count >= item_capacity) {
            item_capacity *= 2;
        }
        if ((textptrbuf == NULL) || (old_item_capacity != item_capacity)) {
            textptrbuf = ERL_REALLOC(textptrbuf, sizeof(char *) * item_capacity);
        }
    }

    for (int i=0; i<item_count; i++) {
        VALUE tabtext = rb_ary_entry(text, i);
        textptrbuf[i] = StringValueCStr(tabtext);
    }

    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ifocus       = GET_MutableInteger(focus);
    int iactive      = GET_MutableInteger(active);
    int iscrollIndex = GET_MutableInteger(scrollIndex);
    int ret = GuiListViewEx(*rbounds,
                            textptrbuf,
                            item_count,
                            &iscrollIndex,
                            &iactive,
                            &ifocus);
    SET_MutableInteger(scrollIndex, iscrollIndex);
    SET_MutableInteger(active,      iactive);
    SET_MutableInteger(focus,       ifocus);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiMessageBox(VALUE self, VALUE bounds, VALUE title, VALUE message, VALUE btnText, VALUE btnActive)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    int ibtnActive = GET_MutableInteger(btnActive);
    int ret = GuiMessageBox(*rbounds,
                            StringValueCStr(title),
                            StringValueCStr(message),
                            StringValueCStr(btnText),
                            &ibtnActive);
    SET_MutableInteger(btnActive, ibtnActive);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiTextInputBox(VALUE self, VALUE bounds, VALUE title, VALUE message, VALUE text, VALUE textSize, VALUE btnText, VALUE btnActive, VALUE secretViewActive)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);

    char *str_title = StringValueCStr(title);
    char *str_message = StringValueCStr(message);
    char *str_btnText = StringValueCStr(btnText);

    int tsize = NUM2INT(textSize);
    if (tsize < 1) {
        rb_raise(rb_eArgError, "textSize must be greater than zero");
    }

    static int buf_size = 0;
    static int buf_alloc_size = 0;
    static char *buf = NULL;
    if (buf_size < tsize) {
        buf_size = tsize;
        buf_alloc_size = buf_size + 1;
        buf = ERL_REALLOC(buf, sizeof(char) * buf_alloc_size);
    }

    snprintf(buf, buf_alloc_size, "%s", StringValueCStr(text));

    int ibtnActive = GET_MutableInteger(btnActive);

    bool sVA = RTEST(secretViewActive);
    bool *psVA = &sVA;
    if (NIL_P(secretViewActive)) {
        psVA = NULL;
    }

    int ret = GuiTextInputBox(*rbounds,
                              str_title,
                              str_message,
                              buf,
                              tsize,
                              str_btnText,
                              &ibtnActive,
                              psVA);

    SET_MutableInteger(btnActive, ibtnActive);

    VALUE new_text = rb_str_new_cstr(buf);
    rb_str_replace(text, new_text);
    return INT2FIX(ret);
}

/*****/

static VALUE erl_GuiColorPicker(VALUE self, VALUE bounds, VALUE text, VALUE color)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    Color *c = VALUE2Color(color);
    int ret = GuiColorPicker(*rbounds, StringValueCStrOrNULL(text), c);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiColorPanel(VALUE self, VALUE bounds, VALUE text, VALUE color)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    Color *c = VALUE2Color(color);
    int ret = GuiColorPanel(*rbounds, StringValueCStrOrNULL(text), c);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiColorBarAlpha(VALUE self, VALUE bounds, VALUE text, VALUE alpha)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    float falpha = GET_MutableFloat(alpha);
    int ret = GuiColorBarAlpha(*rbounds, StringValueCStrOrNULL(text), &falpha);
    SET_MutableFloat(alpha, falpha);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiColorBarHue(VALUE self, VALUE bounds, VALUE text, VALUE value)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    float fvalue = GET_MutableFloat(value);
    int ret = GuiColorBarHue(*rbounds, StringValueCStrOrNULL(text), &fvalue);
    SET_MutableFloat(value, fvalue);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiColorPickerHSV(VALUE self, VALUE bounds, VALUE text, VALUE color_hsv)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    ColorHSV *hsv = VALUE2ColorHSV(color_hsv);
    Vector3 vec3hsv = ColorHSV2Vector3(*hsv);
    int ret = GuiColorPickerHSV(*rbounds, StringValueCStrOrNULL(text), &vec3hsv);
    *hsv = Vector32ColorHSV(vec3hsv);
    return INT_OR_FALSE(ret);
}

static VALUE erl_GuiColorPanelHSV(VALUE self, VALUE bounds, VALUE text, VALUE color_hsv)
{
    Rectangle *rbounds = VALUE2Rectangle(bounds);
    ColorHSV *hsv = VALUE2ColorHSV(color_hsv);
    Vector3 vec3hsv = ColorHSV2Vector3(*hsv);
    int ret = GuiColorPanelHSV(*rbounds, StringValueCStrOrNULL(text), &vec3hsv);
    *hsv = Vector32ColorHSV(vec3hsv);
    return INT_OR_FALSE(ret);
}

/***********************************/

void Init_easy_raylib_raygui_controls(void)
{
    replace_id = rb_intern("replace");

    W(GuiWindowBox, 2);
    W(GuiGroupBox, 2);
    W(GuiLine, 2);
    W(GuiPanel, 2);
    W(GuiTabBar, 4);
    W(GuiTabBarEx, 6);
    W(GuiScrollPanel, 5);

    W(GuiLabel, 2);
    W(GuiButton, 2);
    W(GuiLabelButton, 2);
    W(GuiToggle, 3);
    W(GuiToggleGroup, 3);
    W(GuiToggleSlider, 3);
    W(GuiCheckBox, 3);
    W(GuiComboBox, 3);

    W(GuiDropdownBox, 4);
    W(GuiSpinner, 6);
    W(GuiValueBox, 6);
    W(GuiValueBoxFloat, 5);
    W(GuiTextBox, 4);

    W(GuiSlider, 6);
    W(GuiSliderBar, 6);
    W(GuiProgressBar, 6);
    W(GuiStatusBar, 2);
    W(GuiDummyRec, 2);
    W(GuiGrid, 5);

    W(GuiListView, 4);
    W(GuiListViewEx, 6);
    W(GuiMessageBox, 5);
    W(GuiTextInputBox, 8);
    W(GuiColorPicker, 3);
    W(GuiColorPanel, 3);
    W(GuiColorBarAlpha, 3);
    W(GuiColorBarHue, 3);
    W(GuiColorPickerHSV, 3);
    W(GuiColorPanelHSV, 3);
}
