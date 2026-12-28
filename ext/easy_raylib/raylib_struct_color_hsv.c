#include "easy_raylib.h"

VALUE mRaylib_cColorHSV;

ID erl_ColorHSV_keyword_ids[3];

static VALUE erl_ColorHSV_set_h(VALUE self, VALUE newvalue);
static VALUE erl_ColorHSV_set_s(VALUE self, VALUE newvalue);
static VALUE erl_ColorHSV_set_v(VALUE self, VALUE newvalue);

class_writer_func erl_ColorHSV_writer_func[] = {
    erl_ColorHSV_set_h,
    erl_ColorHSV_set_s,
    erl_ColorHSV_set_v
};

const rb_data_type_t erl_ColorHSV_type = {
    .wrap_struct_name = "ColorHSV",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_ColorHSV_wraponly_type = {
    .wrap_struct_name = "ColorHSVWrapOnly",
    .parent = &erl_ColorHSV_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(ColorHSV);

bool has_ColorHSV_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_h_id)
        && rb_respond_to(obj, erl_s_id)
        && rb_respond_to(obj, erl_v_id);
}

static VALUE erl_ColorHSV_initialize(int argc, VALUE *argv, VALUE self)
{
    ColorHSV *pself = VALUE2ColorHSV(self);

    VALUE kwargs[3];
    VALUE h = Qnil;
    VALUE s = Qnil;
    VALUE v = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &h, &s, &v, &opt);

    if ((s == Qnil) && (v == Qnil)) {
        if (!NIL_P(h)) {
            VALUE in = h;
            if (has_ColorHSV_getters(in)) {
                h = rb_funcall(in, erl_h_id, 0);
                s = rb_funcall(in, erl_s_id, 0);
                v = rb_funcall(in, erl_v_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 entries (h, s, v)");
                }

                h = rb_ary_entry(in, 0);
                s = rb_ary_entry(in, 1);
                v = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 3-element array, an object with ColorHSV getters (h, s, v) or e (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_ColorHSV_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { h = kwargs[0]; }
        if (kwargs[1] != Qundef) { s = kwargs[1]; }
        if (kwargs[2] != Qundef) { v = kwargs[2]; }
    }

    if (h == Qnil) {
        pself->h = 0;
    } else {
        pself->h = NUM2UINT(h);
    }

    if (s == Qnil) {
        pself->s = 0;
    } else {
        pself->s = NUM2UINT(s);
    }

    if (v == Qnil) {
        pself->v = 0;
    } else {
        pself->v = NUM2UINT(v);
    }

    return self;
}

static VALUE erl_ColorHSV_get_h(VALUE self)
{
    ColorHSV *c = VALUE2ColorHSV(self);
    return DBL2NUM((double)c->h);
}

static VALUE erl_ColorHSV_get_s(VALUE self)
{
    ColorHSV *c = VALUE2ColorHSV(self);
    return DBL2NUM((double)c->s);
}

static VALUE erl_ColorHSV_get_v(VALUE self)
{
    ColorHSV *c = VALUE2ColorHSV(self);
    return DBL2NUM((double)c->v);
}

static VALUE erl_ColorHSV_set_h(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ColorHSV *c = VALUE2ColorHSV(self);
    float nv = NUM2DBL(newvalue);
    
    c->h = nv;
    return DBL2NUM((double)c->h);
}

static VALUE erl_ColorHSV_set_s(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ColorHSV *c = VALUE2ColorHSV(self);
    float nv = NUM2DBL(newvalue);
    c->s = nv;
    return DBL2NUM((double)c->s);
}

static VALUE erl_ColorHSV_set_v(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ColorHSV *c = VALUE2ColorHSV(self);
    float nv = NUM2DBL(newvalue);
    c->v = nv;
    return DBL2NUM((double)c->v);
}

static VALUE erl_ColorHSV_to_vec3(VALUE self)
{
    ColorHSV *c = VALUE2ColorHSV(self);
    Vector3 v = ColorHSV2Vector3(*c);
    return Vector32VALUE(v);
}

static VALUE erl_ColorHSV_to_rgb(VALUE self)
{
    ColorHSV *c = VALUE2ColorHSV(self);
    Vector3 v = ColorHSV2Vector3(*c);
    Color rgb = ColorFromHSV(v.x, v.y, v.z);
    return Color2VALUE(rgb);
}

/***************************************/

void Init_easy_raylib_raylib_struct_color_hsv(void)
{
    erl_ColorHSV_keyword_ids[0] = erl_h_id;
    erl_ColorHSV_keyword_ids[1] = erl_s_id;
    erl_ColorHSV_keyword_ids[2] = erl_v_id;

    CLASS_TMPL_BASIC_DEFS(ColorHSV);

    rb_define_method(mRaylib_cColorHSV, "initialize", erl_ColorHSV_initialize, -1);

    rb_define_method(mRaylib_cColorHSV, "h",  erl_ColorHSV_get_h, 0);
    rb_define_method(mRaylib_cColorHSV, "s",  erl_ColorHSV_get_s, 0);
    rb_define_method(mRaylib_cColorHSV, "v",  erl_ColorHSV_get_v, 0);

    rb_define_method(mRaylib_cColorHSV, "h=", erl_ColorHSV_set_h, 1);
    rb_define_method(mRaylib_cColorHSV, "s=", erl_ColorHSV_set_s, 1);
    rb_define_method(mRaylib_cColorHSV, "v=", erl_ColorHSV_set_v, 1);

    rb_define_method(mRaylib_cColorHSV, "to_vec3", erl_ColorHSV_to_vec3, 0);
    rb_define_method(mRaylib_cColorHSV, "to_rgb",  erl_ColorHSV_to_rgb, 0);
}
