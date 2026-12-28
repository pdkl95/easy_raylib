#include "easy_raylib.h"

VALUE mRaylib_cTexture2D;
VALUE mRaylib_cTexture;
VALUE mRaylib_cTextureCubemap;

ID erl_Texture2D_keyword_ids[5];

static VALUE erl_Texture2D_set_id(VALUE self, VALUE newvalue);
static VALUE erl_Texture2D_set_width(VALUE self, VALUE newvalue);
static VALUE erl_Texture2D_set_height(VALUE self, VALUE newvalue);
static VALUE erl_Texture2D_set_mipmaps(VALUE self, VALUE newvalue);
static VALUE erl_Texture2D_set_format(VALUE self, VALUE newvalue);

class_writer_func erl_Texture2D_writer_func[] = {
    erl_Texture2D_set_id,
    erl_Texture2D_set_width,
    erl_Texture2D_set_height,
    erl_Texture2D_set_mipmaps,
    erl_Texture2D_set_format
};

const rb_data_type_t erl_Texture2D_type = {
    .wrap_struct_name = "Texture2D",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_Texture2D_wraponly_type = {
    .wrap_struct_name = "Texture2DWrapOnly",
    .parent = &erl_Texture2D_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(Texture2D);

bool has_Texture2D_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_id_id)
        && rb_respond_to(obj, erl_width_id)
        && rb_respond_to(obj, erl_height_id)
        && rb_respond_to(obj, erl_mipmaps_id)
        && rb_respond_to(obj, erl_format_id);
}

static VALUE erl_Texture2D_initialize(int argc, VALUE *argv, VALUE self)
{
    Texture2D *pself = VALUE2Texture2D(self);

    VALUE kwargs[5];
    VALUE id = Qnil;
    VALUE width = Qnil;
    VALUE height = Qnil;
    VALUE mipmaps = Qnil;
    VALUE format = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "05:", &id, &width, &height, &mipmaps, &format, &opt);

    if ((width == Qnil) && (height == Qnil) && (mipmaps == Qnil) && (format == Qnil)) {
        if (!NIL_P(id)) {
            VALUE in = id;
            if (has_Texture2D_getters(in)) {
                id      = rb_funcall(in, erl_id_id, 0);
                width   = rb_funcall(in, erl_width_id, 0);
                height  = rb_funcall(in, erl_height_id, 0);
                mipmaps = rb_funcall(in, erl_mipmaps_id, 0);
                format  = rb_funcall(in, erl_format_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 5) {
                    rb_raise(rb_eArgError, "array is too short - expected 5 entries (id, width, height, mipmaps, format)");
                }

                id      = rb_ary_entry(in, 0);
                width   = rb_ary_entry(in, 1);
                height  = rb_ary_entry(in, 2);
                mipmaps = rb_ary_entry(in, 3);
                format  = rb_ary_entry(in, 4);
            } else {
                rb_raise(rb_eTypeError, "expected a 5-element array, an object with Texture2D getters (id, width, height, mipmaps, format) or 5 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Texture2D_keyword_ids, 0, 5, kwargs);
        if (kwargs[0] != Qundef) { id      = kwargs[0]; }
        if (kwargs[1] != Qundef) { width   = kwargs[1]; }
        if (kwargs[2] != Qundef) { height  = kwargs[2]; }
        if (kwargs[3] != Qundef) { mipmaps = kwargs[3]; }
        if (kwargs[4] != Qundef) { format  = kwargs[4]; }
    }

    if (id == Qnil) {
        pself->id = 0;
    } else {
        pself->id = NUM2UINT(id);
    }

    if (width == Qnil) {
        pself->width = 0;
    } else {
        pself->width = NUM2INT(width);
    }

    if (height == Qnil) {
        pself->height = 0;
    } else {
        pself->height = NUM2INT(height);
    }

    if (mipmaps == Qnil) {
        pself->mipmaps = 0;
    } else {
        pself->mipmaps = NUM2INT(mipmaps);
    }

    if (format == Qnil) {
        pself->format = 0;
    } else {
        pself->format = NUM2INT(format);
    }

    return self;
}

static VALUE erl_Texture2D_get_id(VALUE self)
{
    Texture2D *t = VALUE2Texture2D(self);
    return UINT2NUM(t->id);
}

static VALUE erl_Texture2D_get_width(VALUE self)
{
    Texture2D *t = VALUE2Texture2D(self);
    return INT2NUM(t->width);
}

static VALUE erl_Texture2D_get_height(VALUE self)
{
    Texture2D *t = VALUE2Texture2D(self);
    return INT2NUM(t->height);
}

static VALUE erl_Texture2D_get_mipmaps(VALUE self)
{
    Texture2D *t = VALUE2Texture2D(self);
    return INT2NUM(t->mipmaps);
}

static VALUE erl_Texture2D_get_format(VALUE self)
{
    Texture2D *t = VALUE2Texture2D(self);
    return INT2NUM(t->format);
}

static VALUE erl_Texture2D_set_id(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Texture2D *t = VALUE2Texture2D(self);
    t->id = NUM2UINT(newvalue);
    return UINT2NUM(t->id);
}

static VALUE erl_Texture2D_set_width(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Texture2D *t = VALUE2Texture2D(self);
    t->width = NUM2INT(newvalue);
    return INT2NUM(t->width);
}

static VALUE erl_Texture2D_set_height(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Texture2D *t = VALUE2Texture2D(self);
    t->height = NUM2INT(newvalue);
    return INT2NUM(t->height);
}

static VALUE erl_Texture2D_set_mipmaps(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Texture2D *t = VALUE2Texture2D(self);
    t->mipmaps = NUM2INT(newvalue);
    return INT2NUM(t->mipmaps);
}

static VALUE erl_Texture2D_set_format(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Texture2D *t = VALUE2Texture2D(self);
    t->format = NUM2INT(newvalue);
    return INT2NUM(t->format);
}

static VALUE erl_Texture2D_valid_qmark(VALUE self)
{
    Texture2D *t = VALUE2Texture2D(self);
    if (IsTextureValid(*t)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Texture2D_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Texture2D *t = VALUE2Texture2D(self);
    UnloadTexture(*t);
    return Qnil;
}

static VALUE erl_Texture2D_gen_mipmaps_bang(VALUE self)
{
    erl_check_frozen(self);
    Texture2D *t = VALUE2Texture2D(self);
    GenTextureMipmaps(t);
    return self;
}

static VALUE erl_Texture2D_set_filter_bang(VALUE self, VALUE filter)
{
    erl_check_frozen(self);
    Texture2D *t = VALUE2Texture2D(self);
    SetTextureFilter(*t, NUM2INT(filter));
    return self;
}

static VALUE erl_Texture2D_set_wrap_bang(VALUE self, VALUE wrap)
{
    erl_check_frozen(self);
    Texture2D *t = VALUE2Texture2D(self);
    SetTextureWrap(*t, NUM2INT(wrap));
    return self;
}

static VALUE erl_Texture2D_class_load(VALUE klass, VALUE filename)
{
    return Texture2D2VALUE(LoadTexture(StringValueCStr(filename)));
}

static VALUE erl_Texture2D_class_load_from_image(VALUE klass, VALUE image)
{
    Image *img = VALUE2Image(image);
    return Texture2D2VALUE(LoadTextureFromImage(*img));
}

static VALUE erl_Texture2D_to_rectangle(VALUE self)
{
    Texture2D *t = VALUE2Texture2D(self);
    Rectangle rec = {
        .x = 0,
        .y = 0,
        .width  = t->width,
        .height = t->height
    };
    return Rectangle2VALUE(rec);
}

void Init_easy_raylib_raylib_struct_texture2d(void)
{
    erl_Texture2D_keyword_ids[0] = erl_id_id;
    erl_Texture2D_keyword_ids[1] = erl_width_id;
    erl_Texture2D_keyword_ids[2] = erl_height_id;
    erl_Texture2D_keyword_ids[3] = erl_mipmaps_id;
    erl_Texture2D_keyword_ids[4] = erl_format_id;

    CLASS_TMPL_BASIC_DEFS(Texture2D);

    mRaylib_cTexture        = rb_define_class_under(mRaylib, "Texture",        mRaylib_cTexture2D);
    mRaylib_cTextureCubemap = rb_define_class_under(mRaylib, "TextureCubemap", mRaylib_cTexture2D);

    rb_define_singleton_method(mRaylib_cTexture2D, "load", erl_Texture2D_class_load, 1);
    rb_define_singleton_method(mRaylib_cTexture2D, "load_from_image", erl_Texture2D_class_load_from_image, 1);

    rb_define_method(mRaylib_cTexture2D, "initialize", erl_Texture2D_initialize, -1);

    rb_define_method(mRaylib_cTexture2D, "id",      erl_Texture2D_get_id, 0);
    rb_define_method(mRaylib_cTexture2D, "width",   erl_Texture2D_get_width, 0);
    rb_define_method(mRaylib_cTexture2D, "height",  erl_Texture2D_get_height, 0);
    rb_define_method(mRaylib_cTexture2D, "mipmaps", erl_Texture2D_get_mipmaps, 0);
    rb_define_method(mRaylib_cTexture2D, "format",  erl_Texture2D_get_format, 0);

    rb_define_method(mRaylib_cTexture2D, "id=",      erl_Texture2D_set_id, 1);
    rb_define_method(mRaylib_cTexture2D, "width=",   erl_Texture2D_set_width, 1);
    rb_define_method(mRaylib_cTexture2D, "height=",  erl_Texture2D_set_height, 1);
    rb_define_method(mRaylib_cTexture2D, "mipmaps=", erl_Texture2D_set_mipmaps, 1);
    rb_define_method(mRaylib_cTexture2D, "format=",  erl_Texture2D_set_format, 1);

    rb_define_method(mRaylib_cTexture2D, "valid?",  erl_Texture2D_valid_qmark, 0);

    rb_define_method(mRaylib_cTexture2D, "unload!",  erl_Texture2D_unload_bang, 0);
    rb_define_method(mRaylib_cTexture2D, "gen_mipmaps!",  erl_Texture2D_gen_mipmaps_bang, 0);
    rb_define_method(mRaylib_cTexture2D, "set_filter!",  erl_Texture2D_set_filter_bang, 1);
    rb_define_method(mRaylib_cTexture2D, "set_wrap!",  erl_Texture2D_set_wrap_bang, 1);

    rb_define_method(mRaylib_cTexture2D, "to_rectangle",  erl_Texture2D_to_rectangle, 0);
}
