#include "easy_raylib.h"

VALUE mRaylib_cColor;

ID erl_Color_keyword_ids[4];

static VALUE erl_Color_set_r(VALUE self, VALUE newvalue);
static VALUE erl_Color_set_g(VALUE self, VALUE newvalue);
static VALUE erl_Color_set_b(VALUE self, VALUE newvalue);
static VALUE erl_Color_set_a(VALUE self, VALUE newvalue);

class_writer_func erl_Color_writer_func[] = {
    erl_Color_set_r,
    erl_Color_set_g,
    erl_Color_set_b,
    erl_Color_set_a
};

const rb_data_type_t erl_Color_type = {
    .wrap_struct_name = "Color",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
#ifdef EMBED_COLOR
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED | RUBY_TYPED_EMBEDDABLE
#else
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
#endif
};

const rb_data_type_t erl_Color_wraponly_type = {
    .wrap_struct_name = "ColorWrapOnly",
    .parent = &erl_Color_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(Color);

bool has_Color_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_r_id)
        && rb_respond_to(obj, erl_g_id)
        && rb_respond_to(obj, erl_b_id)
        && rb_respond_to(obj, erl_a_id);
}
static VALUE erl_Color_initialize(int argc, VALUE *argv, VALUE self)
{
    Color *pself = VALUE2Color(self);

    VALUE kwargs[4];
    VALUE r = Qnil;
    VALUE g = Qnil;
    VALUE b = Qnil;
    VALUE a = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "04:", &r, &g, &b, &a, &opt);

    if ((g == Qnil) && (b == Qnil) && (a == Qnil)) {
        if (!NIL_P(r)) {
            VALUE in = r;
            if (has_Color_getters(in)) {
                r = rb_funcall(in, erl_r_id, 0);
                g = rb_funcall(in, erl_g_id, 0);
                b = rb_funcall(in, erl_b_id, 0);
                a = rb_funcall(in, erl_a_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 4) {
                    rb_raise(rb_eArgError, "array is too short - expected 4 entries (r, g, b, a)");
                }

                r = rb_ary_entry(in, 0);
                g = rb_ary_entry(in, 1);
                b = rb_ary_entry(in, 2);
                a = rb_ary_entry(in, 3);
            } else {
                rb_raise(rb_eTypeError, "expected a 4-element array, an object with Texture2D getters (r, g, b, a) or 4 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Color_keyword_ids, 0, 4, kwargs);
        if (kwargs[0] != Qundef) { r = kwargs[0]; }
        if (kwargs[1] != Qundef) { g = kwargs[1]; }
        if (kwargs[2] != Qundef) { b = kwargs[2]; }
        if (kwargs[3] != Qundef) { a = kwargs[3]; }
    }

    if (r == Qnil) {
        pself->r = 0;
    } else {
        pself->r = NUM2UINT(r);
    }

    if (g == Qnil) {
        pself->g = 0;
    } else {
        pself->g = NUM2UINT(g);
    }

    if (b == Qnil) {
        pself->b = 0;
    } else {
        pself->b = NUM2UINT(b);
    }

    if (a == Qnil) {
        pself->a = 0;
    } else {
        pself->a = NUM2UINT(a);
    }

    return self;
}

static VALUE erl_Color_get_r(VALUE self)
{
    Color *c = VALUE2Color(self);
    return UINT2NUM((unsigned int)c->r);
}

static VALUE erl_Color_get_rf(VALUE self)
{
    Color *c = VALUE2Color(self);
    return DBL2NUM(((double)c->r)/(255.0));
}

static VALUE erl_Color_set_r(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Color *c = VALUE2Color(self);
    unsigned int v = NUM2UINT(newvalue);
    if (v > 255) { v = 255; }
    c->r = (unsigned char)v;
    return UINT2NUM((unsigned int)c->r);
}

static VALUE erl_Color_get_g(VALUE self)
{
    Color *c = VALUE2Color(self);
    return UINT2NUM((unsigned int)c->g);
}

static VALUE erl_Color_get_gf(VALUE self)
{
    Color *c = VALUE2Color(self);
    return DBL2NUM(((double)c->g)/(255.0));
}

static VALUE erl_Color_set_g(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Color *c = VALUE2Color(self);
    unsigned int v = NUM2UINT(newvalue);
    if (v > 255) { v = 255; }
    c->g = (unsigned char)v;
    return UINT2NUM((unsigned int)c->g);
}

static VALUE erl_Color_get_b(VALUE self)
{
    Color *c = VALUE2Color(self);
    return UINT2NUM((unsigned int)c->b);
}

static VALUE erl_Color_get_bf(VALUE self)
{
    Color *c = VALUE2Color(self);
    return DBL2NUM(((double)c->b)/(255.0));
}

static VALUE erl_Color_set_b(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Color *c = VALUE2Color(self);
    unsigned int v = NUM2UINT(newvalue);
    if (v > 255) { v = 255; }
    c->b = (unsigned char)v;
    return UINT2NUM((unsigned int)c->b);
}

static VALUE erl_Color_get_a(VALUE self)
{
    Color *c = VALUE2Color(self);
    return UINT2NUM((unsigned int)c->a);
}

static VALUE erl_Color_get_af(VALUE self)
{
    Color *c = VALUE2Color(self);
    return DBL2NUM(((double)c->a)/(255.0));
}

static VALUE erl_Color_set_a(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Color *c = VALUE2Color(self);
    unsigned int v = NUM2UINT(newvalue);
    if (v > 255) { v = 255; }
    c->a = (unsigned char)v;
    return UINT2NUM((unsigned int)c->a);
}

static VALUE erl_Color_operator_eq(VALUE self, VALUE other)
{
    Color *cself  = VALUE2Color(self);
    Color *cother = VALUE2Color(other);

    bool eq =   cself->r == cother->r;
    eq = eq && (cself->g == cother->g);
    eq = eq && (cself->b == cother->b);
    eq = eq && (cself->a == cother->a);
    if (eq) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Color_normalize(VALUE self)
{
    Color *in = VALUE2Color(self);
    Vector4 out = ColorNormalize(*in);
    return Vector42VALUE(out);
}

static VALUE erl_Color_to_hsv(VALUE self)
{
    Color *c = VALUE2Color(self);
    Vector3 v = ColorToHSV(*c);
    ColorHSV hsv = Vector32ColorHSV(v);
    return ColorHSV2VALUE(hsv);
}

/***************************************/

static VALUE erl_Color_tint(VALUE self, VALUE tint)
{
    Color *cself = VALUE2Color(self);
    Color *ctint = VALUE2Color(tint);
    return Color2VALUE(ColorTint(*cself, *ctint));
}

static VALUE erl_Color_brightness(VALUE self, VALUE factor)
{
    Color *cself = VALUE2Color(self);
    return Color2VALUE(ColorBrightness(*cself, (float)NUM2DBL(factor)));
}

static VALUE erl_Color_contrast(VALUE self, VALUE contrast)
{
    Color *cself = VALUE2Color(self);
    return Color2VALUE(ColorContrast(*cself, (float)NUM2DBL(contrast)));
}

static VALUE erl_Color_alpha(VALUE self, VALUE alpha)
{
    Color *cself = VALUE2Color(self);
    return Color2VALUE(ColorAlpha(*cself, (float)NUM2DBL(alpha)));
}

static VALUE erl_Color_alpha_blend(VALUE self, VALUE src, VALUE tint)
{
    Color *cself = VALUE2Color(self);
    Color *csrc  = VALUE2Color(src);
    Color *ctint = VALUE2Color(tint);
    return Color2VALUE(ColorAlphaBlend(*cself, *csrc, *ctint));
}

static VALUE erl_Color_lerp(VALUE self, VALUE color2, VALUE factor)
{
    Color *cself   = VALUE2Color(self);
    Color *ccolor2 = VALUE2Color(color2);
    return Color2VALUE(ColorLerp(*cself, *ccolor2, (float)NUM2DBL(factor)));
}

static VALUE erl_Color_tint_bang(VALUE self, VALUE tint)
{
    Color *cself = VALUE2Color(self);
    Color *ctint = VALUE2Color(tint);
    Color newcolor = ColorTint(*cself, *ctint);
    *cself = newcolor;
    return self;
}

static VALUE erl_Color_brightness_bang(VALUE self, VALUE factor)
{
    Color *cself = VALUE2Color(self);
    Color newcolor = ColorBrightness(*cself, (float)NUM2DBL(factor));
    *cself = newcolor;
    return self;
}

static VALUE erl_Color_contrast_bang(VALUE self, VALUE contrast)
{
    Color *cself = VALUE2Color(self);
    Color newcolor = ColorContrast(*cself, (float)NUM2DBL(contrast));
    *cself = newcolor;
    return self;
}

static VALUE erl_Color_alpha_bang(VALUE self, VALUE alpha)
{
    Color *cself = VALUE2Color(self);
    Color newcolor = ColorAlpha(*cself, (float)NUM2DBL(alpha));
    *cself = newcolor;
    return self;
}

static VALUE erl_Color_alpha_blend_bang(VALUE self, VALUE src, VALUE tint)
{
    Color *cself = VALUE2Color(self);
    Color *csrc  = VALUE2Color(src);
    Color *ctint = VALUE2Color(tint);
    Color newcolor = ColorAlphaBlend(*cself, *csrc, *ctint);
    *cself = newcolor;
    return self;
}

static VALUE erl_Color_lerp_bang(VALUE self, VALUE color2, VALUE factor)
{
    Color *cself   = VALUE2Color(self);
    Color *ccolor2 = VALUE2Color(color2);
    Color newcolor = ColorLerp(*cself, *ccolor2, (float)NUM2DBL(factor));
    *cself = newcolor;
    return self;
}

static VALUE erl_Color_randomRGB_bang(VALUE self)
{
    erl_check_frozen(self);
    Color *cself   = VALUE2Color(self);
    cself->r = GetRandomValue(0, 255);
    cself->g = GetRandomValue(0, 255);
    cself->b = GetRandomValue(0, 255);
    cself->a = 255;
    return self;
}

static VALUE erl_Color_randomRGBA_bang(VALUE self)
{
    erl_check_frozen(self);
    Color *cself   = VALUE2Color(self);
    cself->r = GetRandomValue(0, 255);
    cself->g = GetRandomValue(0, 255);
    cself->b = GetRandomValue(0, 255);
    cself->a = GetRandomValue(0, 255);
    return self;
}

/***************************************/

static VALUE erl_Color_class_randomRGB(VALUE self)
{
    Color c = {
        .r = GetRandomValue(0, 255),
        .g = GetRandomValue(0, 255),
        .b = GetRandomValue(0, 255),
        .a = 255
    };
    return Color2VALUE(c);
}

static VALUE erl_Color_class_randomRGBA(VALUE self)
{
    Color c = {
        .r = GetRandomValue(0, 255),
        .g = GetRandomValue(0, 255),
        .b = GetRandomValue(0, 255),
        .a = GetRandomValue(0, 255),
    };
    return Color2VALUE(c);
}

/***************************************/

#define LIST_OF_RAYLIB_COLORS \
    X(LIGHTGRAY) \
    X(GRAY) \
    X(DARKGRAY) \
    X(YELLOW) \
    X(GOLD) \
    X(ORANGE) \
    X(PINK) \
    X(RED) \
    X(MAROON) \
    X(GREEN) \
    X(LIME) \
    X(DARKGREEN) \
    X(SKYBLUE) \
    X(BLUE) \
    X(DARKBLUE) \
    X(PURPLE) \
    X(VIOLET) \
    X(DARKPURPLE) \
    X(BEIGE) \
    X(BROWN) \
    X(DARKBROWN) \
    X(WHITE) \
    X(BLACK) \
    X(BLANK) \
    X(MAGENTA) \
    X(RAYWHITE)

#define X(name) \
    VALUE erl_color_##name = Qnil;

LIST_OF_RAYLIB_COLORS
#undef X

void Init_easy_raylib_raylib_struct_color_constants(void)
{
#define X(name) \
    erl_color_##name = Color2VALUE(name); \
    RB_OBJ_FREEZE(erl_color_##name); \
    rb_define_const(mRaylib, #name, erl_color_##name);

    LIST_OF_RAYLIB_COLORS
#undef X
}

/***************************************/

void Init_easy_raylib_raylib_struct_color(void)
{
    erl_Color_keyword_ids[0] = erl_r_id;
    erl_Color_keyword_ids[1] = erl_g_id;
    erl_Color_keyword_ids[2] = erl_b_id;
    erl_Color_keyword_ids[3] = erl_a_id;

    CLASS_TMPL_BASIC_DEFS(Color);

    rb_define_method(mRaylib_cColor, "initialize", erl_Color_initialize, -1);

    rb_define_method(mRaylib_cColor, "r",  erl_Color_get_r, 0);
    rb_define_method(mRaylib_cColor, "g",  erl_Color_get_g, 0);
    rb_define_method(mRaylib_cColor, "b",  erl_Color_get_b, 0);
    rb_define_method(mRaylib_cColor, "a",  erl_Color_get_a, 0);

    rb_define_method(mRaylib_cColor, "r=", erl_Color_set_r, 1);
    rb_define_method(mRaylib_cColor, "g=", erl_Color_set_g, 1);
    rb_define_method(mRaylib_cColor, "b=", erl_Color_set_b, 1);
    rb_define_method(mRaylib_cColor, "a=", erl_Color_set_a, 1);

    rb_define_method(mRaylib_cColor, "rf", erl_Color_get_rf, 0);
    rb_define_method(mRaylib_cColor, "gf", erl_Color_get_gf, 0);
    rb_define_method(mRaylib_cColor, "bf", erl_Color_get_bf, 0);
    rb_define_method(mRaylib_cColor, "af", erl_Color_get_af, 0);

    rb_define_method(mRaylib_cColor, "==", erl_Color_operator_eq, 1);

    rb_define_method(mRaylib_cColor, "normalize", erl_Color_normalize, 0);

    rb_define_method(mRaylib_cColor, "to_hsv", erl_Color_to_hsv, 0);

    rb_define_method(mRaylib_cColor, "tint", erl_Color_tint, 1);
    rb_define_method(mRaylib_cColor, "brightness", erl_Color_brightness, 1);
    rb_define_method(mRaylib_cColor, "contrast", erl_Color_contrast, 1);
    rb_define_method(mRaylib_cColor, "alpha", erl_Color_alpha, 1);
    rb_define_method(mRaylib_cColor, "alpha_blend", erl_Color_alpha_blend, 2);
    rb_define_method(mRaylib_cColor, "lerp", erl_Color_lerp, 2);

    rb_define_method(mRaylib_cColor, "tint!", erl_Color_tint_bang, 1);
    rb_define_method(mRaylib_cColor, "brightness!", erl_Color_brightness_bang, 1);
    rb_define_method(mRaylib_cColor, "contrast!", erl_Color_contrast_bang, 1);
    rb_define_method(mRaylib_cColor, "alpha!", erl_Color_alpha_bang, 1);
    rb_define_method(mRaylib_cColor, "alpha_blend!", erl_Color_alpha_blend_bang, 2);
    rb_define_method(mRaylib_cColor, "lerp!", erl_Color_lerp_bang, 2);

    rb_define_method(mRaylib_cColor, "randomRGB!", erl_Color_randomRGB_bang, 0);
    rb_define_method(mRaylib_cColor, "randomRGBA!", erl_Color_randomRGBA_bang, 0);

    rb_define_singleton_method(mRaylib_cColor, "randomRGB", erl_Color_class_randomRGB, 0);
    rb_define_singleton_method(mRaylib_cColor, "randomRGBA", erl_Color_class_randomRGBA, 0);

    Init_easy_raylib_raylib_struct_color_constants();
}
