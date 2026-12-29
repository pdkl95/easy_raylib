#include "easy_raylib.h"

VALUE mRaylib_cRectangle;

ID erl_Rectangle_keyword_ids[4];
ID erl_Rectangle_extended_keyword_ids[6];

static VALUE erl_Rectangle_set_x(VALUE self, VALUE newvalue);
static VALUE erl_Rectangle_set_y(VALUE self, VALUE newvalue);
static VALUE erl_Rectangle_set_width(VALUE self, VALUE newvalue);
static VALUE erl_Rectangle_set_height(VALUE self, VALUE newvalue);
static VALUE erl_Rectangle_set_position(VALUE self, VALUE newvalue);
static VALUE erl_Rectangle_set_size(VALUE self, VALUE newvalue);

class_writer_func erl_Rectangle_writer_func[] = {
    erl_Rectangle_set_x,
    erl_Rectangle_set_y,
    erl_Rectangle_set_width,
    erl_Rectangle_set_height
};

const rb_data_type_t erl_Rectangle_type = {
    .wrap_struct_name = "Rectangle",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
#ifdef EMBED_RECTANGLE
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED | RUBY_TYPED_EMBEDDABLE
#else
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
#endif
};

const rb_data_type_t erl_Rectangle_wraponly_type = {
    .wrap_struct_name = "RectangleWrapOnly",
    .parent = &erl_Rectangle_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(Rectangle);

bool has_Rectangle_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_x_id)
        && rb_respond_to(obj, erl_y_id)
        && rb_respond_to(obj, erl_width_id)
        && rb_respond_to(obj, erl_height_id);
}

static VALUE erl_Rectangle_initialize(int argc, VALUE *argv, VALUE self)
{
    Rectangle *vself = VALUE2Rectangle(self);

    VALUE kwargs[6];
    VALUE x = Qnil;
    VALUE y = Qnil;
    VALUE width = Qnil;
    VALUE height = Qnil;
    VALUE position = Qnil;
    VALUE size = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "04:", &x, &y, &width, &height, &opt);

    if ((y == Qnil) && (width == Qnil) && (height == Qnil)) {
        if (!NIL_P(x)) {
            VALUE in = x;
            if (has_Rectangle_getters(in)) {
                x      = rb_funcall(in, erl_x_id, 0);
                y      = rb_funcall(in, erl_y_id, 0);
                width  = rb_funcall(in, erl_width_id, 0);
                height = rb_funcall(in, erl_height_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 4) {
                    rb_raise(rb_eArgError, "array is too short - expected 4 Numeric entries (for x, y, width, height)");
                }

                x      = rb_ary_entry(in, 0);
                y      = rb_ary_entry(in, 1);
                width  = rb_ary_entry(in, 2);
                height = rb_ary_entry(in, 3);
            } else {
                rb_raise(rb_eTypeError, "expected a 4-element array, an object with Rectangle getters (x, y, width, height) or 4 Numeric (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Rectangle_extended_keyword_ids, 0, 6, kwargs);
        if (kwargs[0] != Qundef) { x        = kwargs[0]; }
        if (kwargs[1] != Qundef) { y        = kwargs[1]; }
        if (kwargs[2] != Qundef) { width    = kwargs[2]; }
        if (kwargs[3] != Qundef) { height   = kwargs[3]; }
        if (kwargs[4] != Qundef) { position = kwargs[4]; }
        if (kwargs[5] != Qundef) { size     = kwargs[5]; }
    }

    if (x == Qnil) {
        vself->x = 0.0f;
    } else {
        vself->x = (float)NUM2DBL(x);
    }

    if (y == Qnil) {
        vself->y = 0.0f;
    } else {
        vself->y = (float)NUM2DBL(y);
    }

    if (width == Qnil) {
        vself->width = 0.0f;
    } else {
        vself->width = (float)NUM2DBL(width);
    }

    if (height == Qnil) {
        vself->height = 0.0f;
    } else {
        vself->height = (float)NUM2DBL(height);
    }

    if (position != Qnil) {
        erl_Rectangle_set_position(self, position);
    }

    if (size != Qnil) {
        erl_Rectangle_set_size(self, size);
    }

    return self;
}

#if 0
static VALUE erl_Rectangle_class_create_fast(VALUE klass, VALUE x, VALUE y, VALUE width, VALUE height)
{
    Rectangle rec = {
        .x = (float)NUM2DBL(x),
        .y = (float)NUM2DBL(y),
        .width = (float)NUM2DBL(width),
        .height = (float)NUM2DBL(height)
    };
    return Rectangle2VALUE(rec);
}
#endif

static VALUE erl_Rectangle_get_x(VALUE self)
{
    Rectangle *r = VALUE2Rectangle(self);
    return DBL2NUM((double)r->x);
}

static VALUE erl_Rectangle_set_x(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Rectangle *r = VALUE2Rectangle(self);
    r->x = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)r->x);
}

static VALUE erl_Rectangle_get_y(VALUE self)
{
    Rectangle *r = VALUE2Rectangle(self);
    return DBL2NUM((double)r->y);
}

static VALUE erl_Rectangle_set_y(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Rectangle *r = VALUE2Rectangle(self);
    r->y = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)r->y);
}

static VALUE erl_Rectangle_get_width(VALUE self)
{
    Rectangle *r = VALUE2Rectangle(self);
    return DBL2NUM((double)r->width);
}

static VALUE erl_Rectangle_set_width(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Rectangle *r = VALUE2Rectangle(self);
    r->width = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)r->width);
}

static VALUE erl_Rectangle_get_height(VALUE self)
{
    Rectangle *r = VALUE2Rectangle(self);
    return DBL2NUM((double)r->height);
}

static VALUE erl_Rectangle_set_height(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Rectangle *r = VALUE2Rectangle(self);
    r->height = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)r->height);
}

static VALUE erl_Rectangle_get_position(VALUE self)
{
    Rectangle *r = VALUE2Rectangle(self);
    Vector2 ret = { .x = r->x, .y = r->y };
    return Vector22VALUE(ret);
}

static VALUE erl_Rectangle_get_size(VALUE self)
{
    Rectangle *r = VALUE2Rectangle(self);
    Vector2 ret = { .x = r->width, .y = r->height };
    return Vector22VALUE(ret);
}

static VALUE erl_Rectangle_set_position(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Rectangle *r = VALUE2Rectangle(self);
    Vector2 *vnewvalue = VALUE2Vector2(newvalue);
    r->x = vnewvalue->x;
    r->y = vnewvalue->y;
    Vector2 ret = { .x = r->x, .y = r->y };
    return Vector22VALUE(ret);
}

static VALUE erl_Rectangle_set_size(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Rectangle *r = VALUE2Rectangle(self);
    Vector2 *vnewvalue = VALUE2Vector2(newvalue);
    r->width  = vnewvalue->x;
    r->height = vnewvalue->y;
    Vector2 ret = { .x = r->width, .y = r->height };
    return Vector22VALUE(ret);
}

static int RectangleEquals(Rectangle p, Rectangle q)
{
#if !defined(EPSILON)
    #define EPSILON 0.000001f
#endif

    int result = ((fabsf(p.x - q.x)) <= (EPSILON*fmaxf(1.0f, fmaxf(fabsf(p.x), fabsf(q.x))))) &&
                 ((fabsf(p.y - q.y)) <= (EPSILON*fmaxf(1.0f, fmaxf(fabsf(p.y), fabsf(q.y))))) &&
                 ((fabsf(p.width - q.width)) <= (EPSILON*fmaxf(1.0f, fmaxf(fabsf(p.width), fabsf(q.width))))) &&
                 ((fabsf(p.height - q.height)) <= (EPSILON*fmaxf(1.0f, fmaxf(fabsf(p.height), fabsf(q.height)))));
    return result;
}

static VALUE erl_Rectangle_double_equals_operator(VALUE self, VALUE other)
{
    Rectangle *rself  = VALUE2Rectangle(self);
    Rectangle *rother = VALUE2Rectangle(other);
    if (RectangleEquals(*rself, *rother)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

void Init_easy_raylib_raylib_struct_rectangle(void)
{
    erl_Rectangle_keyword_ids[0] = erl_x_id;
    erl_Rectangle_keyword_ids[1] = erl_y_id;
    erl_Rectangle_keyword_ids[2] = erl_width_id;
    erl_Rectangle_keyword_ids[3] = erl_height_id;

    erl_Rectangle_extended_keyword_ids[0] = erl_x_id;
    erl_Rectangle_extended_keyword_ids[1] = erl_y_id;
    erl_Rectangle_extended_keyword_ids[2] = erl_width_id;
    erl_Rectangle_extended_keyword_ids[3] = erl_height_id;
    erl_Rectangle_extended_keyword_ids[4] = erl_position_id;
    erl_Rectangle_extended_keyword_ids[5] = erl_size_id;

    CLASS_TMPL_BASIC_DEFS(Rectangle);

    /* rb_define_singleton_method(mRaylib_cRectangle, "create_fast", erl_Rectangle_class_create_fast, 4); */

    rb_define_method(mRaylib_cRectangle, "initialize", erl_Rectangle_initialize, -1);

    rb_define_method(mRaylib_cRectangle, "x",      erl_Rectangle_get_x,      0);
    rb_define_method(mRaylib_cRectangle, "y",      erl_Rectangle_get_y,      0);
    rb_define_method(mRaylib_cRectangle, "width",  erl_Rectangle_get_width,  0);
    rb_define_method(mRaylib_cRectangle, "height", erl_Rectangle_get_height, 0);

    rb_define_method(mRaylib_cRectangle, "x=",      erl_Rectangle_set_x,      1);
    rb_define_method(mRaylib_cRectangle, "y=",      erl_Rectangle_set_y,      1);
    rb_define_method(mRaylib_cRectangle, "width=",  erl_Rectangle_set_width,  1);
    rb_define_method(mRaylib_cRectangle, "height=", erl_Rectangle_set_height, 1);

    rb_define_method(mRaylib_cRectangle, "position",  erl_Rectangle_get_position, 0);
    rb_define_method(mRaylib_cRectangle, "position=", erl_Rectangle_set_position, 1);
    rb_define_method(mRaylib_cRectangle, "size",      erl_Rectangle_get_size, 0);
    rb_define_method(mRaylib_cRectangle, "size=",     erl_Rectangle_set_size, 1);

    rb_define_method(mRaylib_cRectangle, "==", erl_Rectangle_double_equals_operator, 1);
}
