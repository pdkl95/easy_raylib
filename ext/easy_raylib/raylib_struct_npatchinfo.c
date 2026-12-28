#include "easy_raylib.h"

VALUE mRaylib_cNPatchInfo;

ID erl_NPatchInfo_keyword_ids[6];

static VALUE erl_NPatchInfo_set_source(VALUE self, VALUE newvalue);
static VALUE erl_NPatchInfo_set_left(VALUE self, VALUE newvalue);
static VALUE erl_NPatchInfo_set_top(VALUE self, VALUE newvalue);
static VALUE erl_NPatchInfo_set_right(VALUE self, VALUE newvalue);
static VALUE erl_NPatchInfo_set_bottom(VALUE self, VALUE newvalue);
static VALUE erl_NPatchInfo_set_layout(VALUE self, VALUE newvalue);

class_writer_func erl_NPatchInfo_writer_func[] = {
    erl_NPatchInfo_set_source,
    erl_NPatchInfo_set_left,
    erl_NPatchInfo_set_top,
    erl_NPatchInfo_set_right,
    erl_NPatchInfo_set_bottom,
    erl_NPatchInfo_set_layout
};

RUBY_REFERENCES(NPatchInfoWrap_refs) = {
    RUBY_REF_EDGE(NPatchInfoWrap, source),
    RUBY_REF_END
};

const rb_data_type_t erl_NPatchInfo_type = {
    .wrap_struct_name = "NPatchInfo",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(NPatchInfoWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void NPatchInfo_setup_internal_object_refs(NPatchInfoWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->source, RectangleWrapVALUE(&wrap->npinfo.source));
}

CLASS_TMPL_WRAP_FUNCTIONS(NPatchInfo, npinfo);

bool has_NPatchInfo_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_source_id)
        && rb_respond_to(obj, erl_left_id)
        && rb_respond_to(obj, erl_top_id)
        && rb_respond_to(obj, erl_right_id)
        && rb_respond_to(obj, erl_bottom_id)
        && rb_respond_to(obj, erl_layout_id);
}

static VALUE erl_NPatchInfo_initialize(int argc, VALUE *argv, VALUE self)
{
    NPatchInfoWrap *wrap = VALUE2NPatchInfoWrap(self);
    NPatchInfo *pself = &wrap->npinfo;

    VALUE kwargs[6];
    VALUE source = Qnil;
    VALUE left = Qnil;
    VALUE top = Qnil;
    VALUE right = Qnil;
    VALUE bottom = Qnil;
    VALUE layout = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "06:", &source, &left, &top, &right, &bottom, &layout, &opt);

    if ((left == Qnil) && (top == Qnil) && (right == Qnil) && (bottom == Qnil) && (layout == Qnil)) {
        if (!NIL_P(source)) {
            VALUE in = source;
            if (has_NPatchInfo_getters(in)) {
                source = rb_funcall(in, erl_source_id, 0);
                left   = rb_funcall(in, erl_left_id, 0);
                top    = rb_funcall(in, erl_top_id, 0);
                right  = rb_funcall(in, erl_right_id, 0);
                bottom = rb_funcall(in, erl_bottom_id, 0);
                layout = rb_funcall(in, erl_layout_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 6) {
                    rb_raise(rb_eArgError, "array is too short - expected 6 entries (source, left, top, right, bottom, layout)");
                }

                source = rb_ary_entry(in, 0);
                left   = rb_ary_entry(in, 1);
                top    = rb_ary_entry(in, 2);
                right  = rb_ary_entry(in, 3);
                bottom = rb_ary_entry(in, 4);
                layout = rb_ary_entry(in, 4);
            } else {
                rb_raise(rb_eTypeError, "expected a 5-element array, an object with NPatchInfo getters (source, left, top, right, bottom, layout) or 6 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_NPatchInfo_keyword_ids, 0, 6, kwargs);
        if (kwargs[0] != Qundef) { source = kwargs[0]; }
        if (kwargs[1] != Qundef) { left   = kwargs[1]; }
        if (kwargs[2] != Qundef) { top    = kwargs[2]; }
        if (kwargs[3] != Qundef) { right  = kwargs[3]; }
        if (kwargs[4] != Qundef) { bottom = kwargs[4]; }
        if (kwargs[5] != Qundef) { layout = kwargs[5]; }
    }

    if (source != Qnil) {
        erl_NPatchInfo_set_source(self, source);
    }

    if (left == Qnil) {
        pself->left = 0;
    } else {
        pself->left = NUM2INT(left);
    }

    if (top == Qnil) {
        pself->top = 0;
    } else {
        pself->top = NUM2INT(top);
    }

    if (right == Qnil) {
        pself->right = 0;
    } else {
        pself->right = NUM2INT(right);
    }

    if (bottom == Qnil) {
        pself->bottom = 0;
    } else {
        pself->bottom = NUM2INT(bottom);
    }

    if (layout == Qnil) {
        pself->layout = 0;
    } else {
        pself->layout = NUM2INT(layout);
    }

    return self;
}

static VALUE erl_NPatchInfo_get_source(VALUE self)
{
    NPatchInfoWrap *wrap = VALUE2NPatchInfoWrap(self);
    return wrap->source;
}

static VALUE erl_NPatchInfo_get_left(VALUE self)
{
    NPatchInfo *np = VALUE2NPatchInfo(self);
    return INT2NUM(np->left);
}

static VALUE erl_NPatchInfo_get_top(VALUE self)
{
    NPatchInfo *np = VALUE2NPatchInfo(self);
    return INT2NUM(np->top);
}

static VALUE erl_NPatchInfo_get_right(VALUE self)
{
    NPatchInfo *np = VALUE2NPatchInfo(self);
    return INT2NUM(np->right);
}

static VALUE erl_NPatchInfo_get_bottom(VALUE self)
{
    NPatchInfo *np = VALUE2NPatchInfo(self);
    return INT2NUM(np->bottom);
}

static VALUE erl_NPatchInfo_get_layout(VALUE self)
{
    NPatchInfo *np = VALUE2NPatchInfo(self);
    return INT2NUM(np->layout);
}

static VALUE erl_NPatchInfo_set_source(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    NPatchInfoWrap *wrap = VALUE2NPatchInfoWrap(self);
    Rectangle *r = VALUE2Rectangle(newvalue);
    wrap->npinfo.source = *r;
    return wrap->source;
}

static VALUE erl_NPatchInfo_set_left(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    NPatchInfo *np = VALUE2NPatchInfo(self);
    np->left = NUM2INT(newvalue);
    return INT2NUM(np->left);
}

static VALUE erl_NPatchInfo_set_top(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    NPatchInfo *np = VALUE2NPatchInfo(self);
    np->top = NUM2INT(newvalue);
    return INT2NUM(np->top);
}

static VALUE erl_NPatchInfo_set_right(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    NPatchInfo *np = VALUE2NPatchInfo(self);
    np->right = NUM2INT(newvalue);
    return INT2NUM(np->right);
}

static VALUE erl_NPatchInfo_set_bottom(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    NPatchInfo *np = VALUE2NPatchInfo(self);
    np->bottom = NUM2INT(newvalue);
    return INT2NUM(np->bottom);
}

static VALUE erl_NPatchInfo_set_layout(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    NPatchInfo *np = VALUE2NPatchInfo(self);
    np->layout = NUM2INT(newvalue);
    return INT2NUM(np->layout);
}

void Init_easy_raylib_raylib_struct_npatchinfo(void)
{
    erl_NPatchInfo_keyword_ids[0] = erl_source_id;
    erl_NPatchInfo_keyword_ids[1] = erl_left_id;
    erl_NPatchInfo_keyword_ids[2] = erl_top_id;
    erl_NPatchInfo_keyword_ids[3] = erl_right_id;
    erl_NPatchInfo_keyword_ids[4] = erl_bottom_id;
    erl_NPatchInfo_keyword_ids[5] = erl_layout_id;

    CLASS_TMPL_BASIC_DEFS(NPatchInfo);
    
    rb_define_method(mRaylib_cNPatchInfo, "initialize",  erl_NPatchInfo_initialize, -1);

    rb_define_method(mRaylib_cNPatchInfo, "source",  erl_NPatchInfo_get_source, 0);
    rb_define_method(mRaylib_cNPatchInfo, "left",  erl_NPatchInfo_get_left, 0);
    rb_define_method(mRaylib_cNPatchInfo, "top",  erl_NPatchInfo_get_top, 0);
    rb_define_method(mRaylib_cNPatchInfo, "right",  erl_NPatchInfo_get_right, 0);
    rb_define_method(mRaylib_cNPatchInfo, "bottom",  erl_NPatchInfo_get_bottom, 0);
    rb_define_method(mRaylib_cNPatchInfo, "layout",  erl_NPatchInfo_get_layout, 0);

    rb_define_method(mRaylib_cNPatchInfo, "source=", erl_NPatchInfo_set_source, 1);
    rb_define_method(mRaylib_cNPatchInfo, "left=", erl_NPatchInfo_set_left, 1);
    rb_define_method(mRaylib_cNPatchInfo, "top=", erl_NPatchInfo_set_top, 1);
    rb_define_method(mRaylib_cNPatchInfo, "right=", erl_NPatchInfo_set_right, 1);
    rb_define_method(mRaylib_cNPatchInfo, "bottom=", erl_NPatchInfo_set_bottom, 1);
    rb_define_method(mRaylib_cNPatchInfo, "layout=", erl_NPatchInfo_set_layout, 1);
}
