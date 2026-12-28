#include "easy_raylib.h"

VALUE mRaylib_cGlyphInfo;

ID erl_GlyphInfo_keyword_ids[5];

static VALUE erl_GlyphInfo_set_value(VALUE self, VALUE newvalue);
static VALUE erl_GlyphInfo_set_offsetX(VALUE self, VALUE newvalue);
static VALUE erl_GlyphInfo_set_offsetY(VALUE self, VALUE newvalue);
static VALUE erl_GlyphInfo_set_advanceX(VALUE self, VALUE newvalue);
static VALUE erl_GlyphInfo_set_image(VALUE self, VALUE newvalue);

class_writer_func erl_GlyphInfo_writer_func[] = {
    erl_GlyphInfo_set_value,
    erl_GlyphInfo_set_offsetX,
    erl_GlyphInfo_set_offsetY,
    erl_GlyphInfo_set_advanceX,
    erl_GlyphInfo_set_image
};

RUBY_REFERENCES(GlyphInfoWrap_refs) = {
    RUBY_REF_EDGE(GlyphInfoWrap, image),
    RUBY_REF_END
};

static void erl_GlyphInfo_free(void *ptr)
{
    GlyphInfoWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->ginfo);
    ERL_SAFEFREE(wrap);
}

const rb_data_type_t erl_GlyphInfo_type = {
    .wrap_struct_name = "GlyphInfo",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(GlyphInfoWrap_refs),
        .dfree = erl_GlyphInfo_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_GlyphInfo_wraponly_type = {
    .wrap_struct_name = "GlyphInfoWrapOnly",
    .parent = &erl_GlyphInfo_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(GlyphInfoWrap_refs),
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void GlyphInfo_setup_internal_object_refs(GlyphInfoWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->image, ImageWrapVALUE(&wrap->ginfo->image));
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(GlyphInfo, ginfo);

bool has_GlyphInfo_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_value_id)
        && rb_respond_to(obj, erl_offsetX_id)
        && rb_respond_to(obj, erl_offsetY_id)
        && rb_respond_to(obj, erl_advanceX_id)
        && rb_respond_to(obj, erl_image_id);
}

static VALUE erl_GlyphInfo_initialize(int argc, VALUE *argv, VALUE self)
{
    GlyphInfo *pself = VALUE2GlyphInfo(self);

    VALUE kwargs[5];
    VALUE value = Qnil;
    VALUE offsetX = Qnil;
    VALUE offsetY = Qnil;
    VALUE advanceX = Qnil;
    VALUE image = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "05:", &value, &offsetX, &offsetY, &advanceX, &image, &opt);

    if ((offsetX == Qnil) && (offsetY == Qnil) && (advanceX == Qnil) && (image == Qnil)) {
        if (!NIL_P(value)) {
            VALUE in = value;
            if (has_GlyphInfo_getters(in)) {
                value    = rb_funcall(in, erl_value_id, 0);
                offsetX  = rb_funcall(in, erl_offsetX_id, 0);
                offsetY  = rb_funcall(in, erl_offsetY_id, 0);
                advanceX = rb_funcall(in, erl_advanceX_id, 0);
                image    = rb_funcall(in, erl_image_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 5) {
                    rb_raise(rb_eArgError, "array is too short - expected 5 entries (value, offsetX, offsetY, advanceX, image)");
                }

                value    = rb_ary_entry(in, 0);
                offsetX  = rb_ary_entry(in, 1);
                offsetY  = rb_ary_entry(in, 2);
                advanceX = rb_ary_entry(in, 3);
                image    = rb_ary_entry(in, 4);
            } else {
                rb_raise(rb_eTypeError, "expected a 5-element array, an object with GlyphInfo getters (value, offsetX, offsetY, advanceX, image) or 5 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_GlyphInfo_keyword_ids, 0, 5, kwargs);
        if (kwargs[0] != Qundef) { value    = kwargs[0]; }
        if (kwargs[1] != Qundef) { offsetX  = kwargs[1]; }
        if (kwargs[2] != Qundef) { offsetY  = kwargs[2]; }
        if (kwargs[3] != Qundef) { advanceX = kwargs[3]; }
        if (kwargs[4] != Qundef) { image    = kwargs[4]; }
    }

    if (value == Qnil) {
        pself->value = 0;
    } else {
        pself->value = NUM2INT(value);
    }

    if (offsetX == Qnil) {
        pself->offsetX = 0;
    } else {
        pself->offsetX = NUM2INT(offsetX);
    }

    if (offsetY == Qnil) {
        pself->offsetY = 0;
    } else {
        pself->offsetY = NUM2INT(offsetY);
    }

    if (advanceX == Qnil) {
        pself->advanceX = 0;
    } else {
        pself->advanceX = NUM2INT(advanceX);
    }

    if (image != Qnil) {
        erl_GlyphInfo_set_image(self, image);
    }

    return self;
}

static VALUE erl_GlyphInfo_get_value(VALUE self)
{
    GlyphInfo *gi = VALUE2GlyphInfo(self);
    return INT2NUM(gi->value);
}

static VALUE erl_GlyphInfo_get_offsetX(VALUE self)
{
    GlyphInfo *gi = VALUE2GlyphInfo(self);
    return INT2NUM(gi->offsetX);
}

static VALUE erl_GlyphInfo_get_offsetY(VALUE self)
{
    GlyphInfo *gi = VALUE2GlyphInfo(self);
    return INT2NUM(gi->offsetY);
}

static VALUE erl_GlyphInfo_get_advanceX(VALUE self)
{
    GlyphInfo *gi = VALUE2GlyphInfo(self);
    return INT2NUM(gi->advanceX);
}

static VALUE erl_GlyphInfo_get_image(VALUE self)
{
    GlyphInfoWrap *wrap = VALUE2GlyphInfoWrap(self);
    return wrap->image;
}

static VALUE erl_GlyphInfo_set_value(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    GlyphInfo *gi = VALUE2GlyphInfo(self);
    gi->value = NUM2INT(newvalue);
    return INT2NUM(gi->value);
}

static VALUE erl_GlyphInfo_set_offsetX(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    GlyphInfo *gi = VALUE2GlyphInfo(self);
    gi->offsetX = NUM2INT(newvalue);
    return INT2NUM(gi->offsetX);
}

static VALUE erl_GlyphInfo_set_offsetY(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    GlyphInfo *gi = VALUE2GlyphInfo(self);
    gi->offsetY = NUM2INT(newvalue);
    return INT2NUM(gi->offsetY);
}

static VALUE erl_GlyphInfo_set_advanceX(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    GlyphInfo *gi = VALUE2GlyphInfo(self);
    gi->advanceX = NUM2INT(newvalue);
    return INT2NUM(gi->advanceX);
}

static VALUE erl_GlyphInfo_set_image(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    GlyphInfoWrap *wrap = VALUE2GlyphInfoWrap(self);
    Image *img = VALUE2Image(newvalue);
    wrap->ginfo->image = *img;
    return wrap->image;
}

void Init_easy_raylib_raylib_struct_glyphinfo(void)
{
    erl_GlyphInfo_keyword_ids[0] = erl_value_id;
    erl_GlyphInfo_keyword_ids[1] = erl_offsetX_id;
    erl_GlyphInfo_keyword_ids[2] = erl_offsetY_id;
    erl_GlyphInfo_keyword_ids[3] = erl_advanceX_id;
    erl_GlyphInfo_keyword_ids[4] = erl_image_id;

    CLASS_TMPL_BASIC_DEFS(GlyphInfo);

    rb_define_method(mRaylib_cGlyphInfo, "initialize",  erl_GlyphInfo_initialize, -1);

    rb_define_method(mRaylib_cGlyphInfo, "value",  erl_GlyphInfo_get_value, 0);
    rb_define_method(mRaylib_cGlyphInfo, "offsetX",  erl_GlyphInfo_get_offsetX, 0);
    rb_define_method(mRaylib_cGlyphInfo, "offsetY",  erl_GlyphInfo_get_offsetY, 0);
    rb_define_method(mRaylib_cGlyphInfo, "advanceX",  erl_GlyphInfo_get_advanceX, 0);
    rb_define_method(mRaylib_cGlyphInfo, "image",  erl_GlyphInfo_get_image, 0);

    rb_define_method(mRaylib_cGlyphInfo, "value=", erl_GlyphInfo_set_value, 1);
    rb_define_method(mRaylib_cGlyphInfo, "offsetX=", erl_GlyphInfo_set_offsetX, 1);
    rb_define_method(mRaylib_cGlyphInfo, "offsetY=", erl_GlyphInfo_set_offsetY, 1);
    rb_define_method(mRaylib_cGlyphInfo, "advanceX=", erl_GlyphInfo_set_advanceX, 1);
    rb_define_method(mRaylib_cGlyphInfo, "image=", erl_GlyphInfo_set_image, 1);
}
