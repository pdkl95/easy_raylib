#include "raylib/raylib.h"

#define RAYGUI_IMPLEMENTATION

//#define RAYGUI_DEBUG_RECS_BOUNDS
//#define RAYGUI_DEBUG_TEXT_BOUNDS

#ifdef BUILD_RAYGUI_ICONS_BAKING
#define RAYGUI_FONT_ICONS_BAKING
#endif

#include "easy_raylib_memory.h"

#define RAYGUI_MALLOC(sz)       ERL_MALLOC(sz)
#define RAYGUI_CALLOC(n,sz)     ERL_CALLOC(n,sz)
#define RAYGUI_FREE(p)          ERL_FREE(p)

#include "raygui/raygui.h"

#include "easy_raylib.h"

static VALUE erl_GuiGetIconData(VALUE self)
{
    unsigned int *icon_data = GuiGetIcons();
    return CArray_UnsignedInt_copy(icon_data, RAYGUI_ICON_MAX_ICONS);
}

static inline VALUE get_icon_bitmap(int iconId)
{
    VALUE map = rb_ary_new_capa(RAYGUI_ICON_SIZE);
    VALUE row = rb_ary_new_capa(RAYGUI_ICON_SIZE);
#define BIT_CHECK(a,b) ((a) & (1u<<(b)))
    for (int i = 0, y = 0; i < RAYGUI_ICON_SIZE*RAYGUI_ICON_SIZE/32; i++) {
        for (int k = 0; k < 32; k++) {
            int x = k % RAYGUI_ICON_SIZE;
            if (BIT_CHECK(guiIconsPtr[iconId*RAYGUI_ICON_DATA_ELEMENTS + i], k)) {
                rb_ary_store(row, x, Qtrue);
            } else {
                rb_ary_store(row, x, Qfalse);
            }

            if ((k == 15) || (k == 31)) {
                rb_ary_store(map, y, row);
                y++;
                if (y < RAYGUI_ICON_SIZE) {
                    row = rb_ary_new_capa(RAYGUI_ICON_SIZE);
                }
            }
        }
    }
#undef BIT_CHECK
    return map;
}

static VALUE erl_GuiGetIconBitmap(VALUE self, VALUE iconId)
{
    int i = NUM2INT(iconId);
    if (i >= RAYGUI_ICON_MAX_ICONS) {
        rb_raise(rb_eArgError, "iconId %d is too large (max %d)",
                 i, RAYGUI_ICON_MAX_ICONS - 1);
    }
    return get_icon_bitmap(i);
}

static VALUE erl_GuiGetIconBitmaps(VALUE self)
{
    VALUE arr = rb_ary_new_capa(RAYGUI_ICON_MAX_ICONS);
    for (int i=0; i<RAYGUI_ICON_MAX_ICONS; i++) {
        VALUE icon_bitmap = get_icon_bitmap(i);
        rb_ary_store(arr, i, icon_bitmap);
    }
    return arr;
}

void Init_easy_raylib_raygui_impl(void)
{
    /* these constants are only exposed when RAYGUI_IMPLEMENTATION is defined.
       so capturing them in ruby constants must happen here */

#if !defined(RAYGUI_NO_ICONS) && !defined(RAYGUI_CUSTOM_ICONS)

    Ci(RAYGUI_ICON_SIZE);
    Ci(RAYGUI_ICON_MAX_ICONS);
    Ci(RAYGUI_ICON_MAX_NAME_LENGTH);

    Ci(RAYGUI_ICON_DATA_ELEMENTS);
#endif

#undef RAYGUI_FONT_ICONS_BAKING
#if BUILD_RAYGUI_ICONS_BAKING
# define RAYGUI_FONT_ICONS_BAKING 1
#else
# define RAYGUI_FONT_ICONS_BAKING 0
#endif
    Cb(RAYGUI_FONT_ICONS_BAKING);
#undef RAYGUI_FONT_ICONS_BAKING
#define RAYGUI_FONT_ICONS_BAKING

    Ci(RAYGUI_MAX_CONTROLS);
    Ci(RAYGUI_MAX_PROPS_BASE);
    Ci(RAYGUI_MAX_PROPS_EXTENDED);

    Ci(RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT);
    Ci(RAYGUI_WINDOWBOX_CLOSEBUTTON_HEIGHT);
    Ci(RAYGUI_GROUPBOX_LINE_THICK);
    Ci(RAYGUI_LINE_MARGIN_TEXT);
    Ci(RAYGUI_LINE_TEXT_PADDING);
    Ci(RAYGUI_PANEL_BORDER_WIDTH);
    Ci(RAYGUI_MIN_SCROLLBAR_WIDTH);
    Ci(RAYGUI_MIN_SCROLLBAR_HEIGHT);
    Ci(RAYGUI_MIN_MOUSE_WHEEL_SPEED);
    Ci(RAYGUI_TEXTBOX_AUTO_CURSOR_COOLDOWN);
    Ci(RAYGUI_TEXTBOX_AUTO_CURSOR_DELAY);
    Ci(RAYGUI_VALUEBOX_MAX_CHARS);
    Ci(RAYGUI_COLORBARALPHA_CHECKED_SIZE);
    Ci(RAYGUI_MESSAGEBOX_BUTTON_HEIGHT);
    Ci(RAYGUI_MESSAGEBOX_BUTTON_PADDING);
    Ci(RAYGUI_TEXTINPUTBOX_BUTTON_HEIGHT);
    Ci(RAYGUI_TEXTINPUTBOX_BUTTON_PADDING);
    Ci(RAYGUI_TEXTINPUTBOX_HEIGHT);
    Ci(RAYGUI_GRID_ALPHA);

#if defined(MAX_LINE_BUFFER_SIZE)
    Ci(MAX_LINE_BUFFER_SIZE);
#endif

#if defined(RAYGUI_MAX_TEXT_LINES)
    Ci(RAYGUI_MAX_TEXT_LINES);
#endif

#if defined(RAYGUI_TEXTSPLIT_MAX_ITEMS)
    Ci(RAYGUI_TEXTSPLIT_MAX_ITEMS);
#endif

#if defined(RAYGUI_TEXTSPLIT_MAX_TEXT_SIZE)
    Ci(RAYGUI_TEXTSPLIT_MAX_TEXT_SIZE);
#endif

#if defined(RAYGUI_TEXTFORMAT_MAX_SIZE)
    Ci(RAYGUI_TEXTFORMAT_MAX_SIZE);
#endif

#if defined(ICON_TEXT_PADDING)
    Ci(ICON_TEXT_PADDING);
#endif

    rb_define_module_function(mRaylib, "GuiGetIconData", erl_GuiGetIconData, 0);
    rb_define_module_function(mRaylib, "GuiGetIconBitmaps", erl_GuiGetIconBitmaps, 0);
    rb_define_module_function(mRaylib, "GuiGetIconBitmap", erl_GuiGetIconBitmap, 1);
}

int copy_of_RAYGUI_VALUEBOX_MAX_CHARS = RAYGUI_VALUEBOX_MAX_CHARS;

