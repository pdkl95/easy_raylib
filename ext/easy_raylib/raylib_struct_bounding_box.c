#include "easy_raylib.h"

VALUE mRaylib_cBoundingBox;

ID erl_BoundingBox_keyword_ids[2];

static VALUE erl_BoundingBox_set_min(VALUE self, VALUE newvalue);
static VALUE erl_BoundingBox_set_max(VALUE self, VALUE newvalue);

class_writer_func erl_BoundingBox_writer_func[] = {
    erl_BoundingBox_set_min,
    erl_BoundingBox_set_max,
};

RUBY_REFERENCES(BoundingBoxWrap_refs) = {
    RUBY_REF_EDGE(BoundingBoxWrap, min),
    RUBY_REF_EDGE(BoundingBoxWrap, max),
    RUBY_REF_END
};

const rb_data_type_t erl_BoundingBox_type = {
    .wrap_struct_name = "BoundingBox",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(BoundingBoxWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void BoundingBox_setup_internal_object_refs(BoundingBoxWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->min, Vector3WrapVALUE(&wrap->bbox.min));
    RB_OBJ_WRITE(self, &wrap->max, Vector3WrapVALUE(&wrap->bbox.max));
}

CLASS_TMPL_WRAP_FUNCTIONS(BoundingBox, bbox);

bool has_BoundingBox_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_BoundingBox_keyword_ids[0])
        && rb_respond_to(obj, erl_BoundingBox_keyword_ids[1]);
}


static VALUE erl_BoundingBox_initialize(int argc, VALUE *argv, VALUE self)
{
    BoundingBoxWrap *wrap = VALUE2BoundingBoxWrap(self);
    BoundingBox *pself = &wrap->bbox;

    VALUE kwargs[2];
    VALUE min = Qnil;
    VALUE max = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "02:", &min, &max, &opt);

    if (max == Qnil) {
        if (!NIL_P(min)) {
            VALUE in = min;
            if (has_BoundingBox_getters(in)) {
                min = rb_funcall(in, erl_BoundingBox_keyword_ids[0], 0);
                max = rb_funcall(in, erl_BoundingBox_keyword_ids[1], 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 2) {
                    rb_raise(rb_eArgError, "array is too short - expected 2 Vector3 entries (for min, max)");
                }

                min = rb_ary_entry(in, 0);
                max = rb_ary_entry(in, 1);
            } else {
                rb_raise(rb_eTypeError, "expected a 2-element array, an object with BoundingBox getters (min, max) or 2 Vector3 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_BoundingBox_keyword_ids, 0, 2, kwargs);
        if (kwargs[0] != Qundef) { min = kwargs[0]; }
        if (kwargs[1] != Qundef) { max = kwargs[1]; }
    }

    if (min == Qnil) {
        pself->min.x = 0.0f;
        pself->min.y = 0.0f;
        pself->min.z = 0.0f;
    } else {
        Vector3 *pmin = VALUE2Vector3(min);
        pself->min = *pmin;
    }
    
    if (max == Qnil) {
        pself->max.x = 0.0f;
        pself->max.y = 0.0f;
        pself->max.z = 0.0f;
    } else {
        Vector3 *pmax = VALUE2Vector3(max);
        pself->max = *pmax;
    }
    
    return self;
}

static VALUE erl_BoundingBox_get_min(VALUE self)
{
    BoundingBoxWrap *wrap = VALUE2BoundingBoxWrap(self);
    return wrap->min;
}

static VALUE erl_BoundingBox_get_max(VALUE self)
{
    BoundingBoxWrap *wrap = VALUE2BoundingBoxWrap(self);
    return wrap->max;
}

static VALUE erl_BoundingBox_set_min(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    BoundingBoxWrap *wrap = VALUE2BoundingBoxWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->bbox.min = *v;
    return wrap->min;
}

static VALUE erl_BoundingBox_set_max(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    BoundingBoxWrap *wrap = VALUE2BoundingBoxWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->bbox.max = *v;
    return wrap->max;
}

void Init_easy_raylib_raylib_struct_bounding_box(void)
{
    erl_BoundingBox_keyword_ids[0] = erl_min_id;
    erl_BoundingBox_keyword_ids[1] = erl_max_id;

    CLASS_TMPL_BASIC_DEFS(BoundingBox);

    rb_define_method(mRaylib_cBoundingBox, "initialize", erl_BoundingBox_initialize, -1);

    rb_define_method(mRaylib_cBoundingBox, "min",  erl_BoundingBox_get_min, 0);
    rb_define_method(mRaylib_cBoundingBox, "max",  erl_BoundingBox_get_max, 0);

    rb_define_method(mRaylib_cBoundingBox, "min=", erl_BoundingBox_set_min, 1);
    rb_define_method(mRaylib_cBoundingBox, "max=", erl_BoundingBox_set_max, 1);
}
