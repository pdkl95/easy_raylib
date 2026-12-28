#include "easy_raylib.h"

static VALUE erl_GuiEnable(VALUE self)
{
    GuiEnable();
    return Qnil;
}

static VALUE erl_GuiDisable(VALUE self)
{
    GuiDisable();
    return Qnil;
}

static VALUE erl_GuiLock(VALUE self)
{
    GuiLock();
    return Qnil;
}

static VALUE erl_GuiUnlock(VALUE self)
{
    GuiUnlock();
    return Qnil;
}

static VALUE erl_GuiIsLocked(VALUE self)
{
    if (GuiIsLocked()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_GuiSetAlpha(VALUE self, VALUE alpha)
{
    GuiSetAlpha((float)NUM2DBL(alpha));
    return Qnil;
}

static VALUE erl_GuiSetState(VALUE self, VALUE state)
{
    GuiSetState(FIX2INT(state));
    return Qnil;
}

static VALUE erl_GuiGetState(VALUE self)
{
    int ret = GuiGetState();
    return INT2FIX(ret);
}

static VALUE erl_GuiSetFont(VALUE self, VALUE font)
{
    Font *pfont = VALUE2Font(font);
    Font copy = copy_Font(*pfont);
    // GuiSetFont() calls free() on .recs and .glyphs
    GuiSetFont(copy);
    return Qnil;
}

static VALUE erl_GuiGetFont(VALUE self)
{
    Font ret = GuiGetFont();
    return Font2VALUE(ret);
}

static VALUE erl_GuiSetStyle(VALUE self, VALUE control, VALUE property, VALUE value)
{
    unsigned short controlId  = FIX2INT(control);
    unsigned short propertyId = FIX2INT(property);
    int propertyValue = (int)NUM2LONG(value);
    GuiSetStyle(controlId, propertyId, propertyValue);
    return Qnil;
}

static VALUE erl_GuiGetStyle(VALUE self, VALUE control, VALUE property)
{
    int ret = GuiGetStyle(FIX2INT(control), FIX2INT(property));
    return INT2FIX(ret);
}

static VALUE erl_GuiLoadStyle(VALUE self, VALUE fileName)
{
    GuiLoadStyle(StringValueCStr(fileName));
    return Qnil;
}

static VALUE erl_GuiLoadStyleDefault(VALUE self)
{
    GuiLoadStyleDefault();
    return Qnil;
}

static VALUE erl_GuiEnableTooltip(VALUE self)
{
    GuiEnableTooltip();
    return Qnil;
}

static VALUE erl_GuiDisableTooltip(VALUE self)
{
    GuiDisableTooltip();
    return Qnil;
}

static VALUE erl_GuiSetTooltip(VALUE self, VALUE tooltip)
{
    GuiSetTooltip(StringValueCStr(tooltip));
    return Qnil;
}

static VALUE erl_GuiIconText(VALUE self, VALUE iconId, VALUE text)
{
    const char *ret = GuiIconText(NUM2INT(iconId),
                                  StringValueCStr(text));
    return rb_str_new_cstr(ret);
}

#if !defined(RAYGUI_NO_ICONS)
static VALUE erl_GuiSetIconScale(VALUE self, VALUE scale)
{
    GuiSetIconScale(NUM2INT(scale));
    return Qnil;
}

static int get_mRaylib_int_const(const char *name)
{
    VALUE intval = rb_funcall(mRaylib,
                              erl_const_get_id,
                              1,
                              rb_str_new_cstr(name));
    return NUM2INT(intval);
}

static VALUE erl_GuiGetIcons(VALUE self)
{
    unsigned int *icons = GuiGetIcons();
    int max_icons = get_mRaylib_int_const("RAYGUI_ICON_MAX_ICONS");
    int data_elements = get_mRaylib_int_const("RAYGUI_ICON_DATA_ELEMENTS");
    int count = max_icons * data_elements;
    return CArray_UnsignedInt_wrap_indirect(&icons, count, self);
}

static short get_rgi_icon_count(const char *fileName)
{
    FILE *f = fopen(fileName, "rb");

    char signature[5] = { 0 };
    short iconCount = 0;

    fread(signature, 1, 4, f);
    fseek(f, 2 * sizeof(short), SEEK_CUR);
    fread(&iconCount, sizeof(short), 1, f);

    fclose(f);

    if ((signature[0] == 'r') &&
        (signature[1] == 'G') &&
        (signature[2] == 'I') &&
        (signature[3] == ' '))
    {
        return iconCount;
    } else {
        rb_raise(rb_eArgError, "icon file \"%s\" did not start with the magic number \"rGI \"", fileName);
    }
}

static VALUE erl_GuiLoadIcons(VALUE self, VALUE fileName, VALUE loadIconsName)
{
    char **names = GuiLoadIcons(StringValueCStr(fileName), RTEST(loadIconsName));
    if (names) {
        int namelen = get_mRaylib_int_const("RAYGUI_ICON_MAX_NAME_LENGTH");
        short iconCount = get_rgi_icon_count(StringValueCStr(fileName));
        VALUE list = rb_ary_new_capa(iconCount);
        for (int i=0; i<iconCount; i++) {
            VALUE item = rb_str_new(names[i], namelen);
            rb_ary_store(list, i, item);
            ERL_FREE(names[i]);
        }
        ERL_FREE(names);
        return list;
    } else {
        return Qnil;
    }
}

static VALUE erl_GuiDrawIcon(VALUE self, VALUE iconId, VALUE posX, VALUE posY, VALUE pixelSize, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    GuiDrawIcon(NUM2INT(iconId),
                NUM2INT(posX),
                NUM2INT(posY),
                NUM2INT(pixelSize),
                *pcolor);
    return Qnil;
}
#endif

static VALUE erl_GuiGetTextWidth(VALUE self, VALUE text)
{
    int ret = GuiGetTextWidth(StringValueCStr(text));
    return INT2FIX(ret);
}

void Init_easy_raylib_raygui_functions(void)
{
    W(GuiEnable, 0);
    W(GuiDisable, 0);
    W(GuiLock, 0);
    W(GuiUnlock, 0);
    W(GuiIsLocked, 0);
    W(GuiSetAlpha, 1);

    W(GuiSetState, 1);
    W(GuiGetState, 0);

    W(GuiSetFont, 1);
    W(GuiGetFont, 0);

    W(GuiSetStyle, 3);
    W(GuiGetStyle, 2);

    W(GuiLoadStyle, 1);
    W(GuiLoadStyleDefault, 0);

    W(GuiEnableTooltip, 0);
    W(GuiDisableTooltip, 0);
    W(GuiSetTooltip, 1);

    W(GuiIconText, 2);
#if !defined(RAYGUI_NO_ICONS)
    W(GuiSetIconScale, 1);
    W(GuiGetIcons, 0);
    W(GuiLoadIcons, 2);
    W(GuiDrawIcon, 5);
#endif

    W(GuiGetTextWidth, 1);
}
