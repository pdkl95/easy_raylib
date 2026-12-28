#include "easy_raylib.h"

VALUE mRaylib_cVrStereoConfig;

#define VR_STEREO_CONFIG_ARG_COUNT 8
ID erl_VrStereoConfig_keyword_ids[VR_STEREO_CONFIG_ARG_COUNT];

static VALUE erl_VrStereoConfig_set_projection(VALUE self, VALUE newvalue);
static VALUE erl_VrStereoConfig_set_viewOffset(VALUE self, VALUE newvalue);
static VALUE erl_VrStereoConfig_set_leftLensCenter(VALUE self, VALUE newvalue);
static VALUE erl_VrStereoConfig_set_rightLensCenter(VALUE self, VALUE newvalue);
static VALUE erl_VrStereoConfig_set_leftScreenCenter(VALUE self, VALUE newvalue);
static VALUE erl_VrStereoConfig_set_rightScreenCenter(VALUE self, VALUE newvalue);
static VALUE erl_VrStereoConfig_set_scale(VALUE self, VALUE newvalue);
static VALUE erl_VrStereoConfig_set_scaleIn(VALUE self, VALUE newvalue);

class_writer_func erl_VrStereoConfig_writer_func[] = {
    erl_VrStereoConfig_set_projection,
    erl_VrStereoConfig_set_viewOffset,
    erl_VrStereoConfig_set_leftLensCenter,
    erl_VrStereoConfig_set_rightLensCenter,
    erl_VrStereoConfig_set_leftScreenCenter,
    erl_VrStereoConfig_set_rightScreenCenter,
    erl_VrStereoConfig_set_scale,
    erl_VrStereoConfig_set_scaleIn
};

RUBY_REFERENCES(VrStereoConfigWrap_refs) = {
    RUBY_REF_EDGE(VrStereoConfigWrap, projection),
    RUBY_REF_EDGE(VrStereoConfigWrap, viewOffset),
    RUBY_REF_EDGE(VrStereoConfigWrap, leftLensCenter),
    RUBY_REF_EDGE(VrStereoConfigWrap, rightLensCenter),
    RUBY_REF_EDGE(VrStereoConfigWrap, leftScreenCenter),
    RUBY_REF_EDGE(VrStereoConfigWrap, rightScreenCenter),
    RUBY_REF_EDGE(VrStereoConfigWrap, scale),
    RUBY_REF_EDGE(VrStereoConfigWrap, scaleIn),
    RUBY_REF_END
};

const rb_data_type_t erl_VrStereoConfig_type = {
    .wrap_struct_name = "VrStereoConfig",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(VrStereoConfigWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void VrStereoConfig_setup_internal_object_refs(VrStereoConfigWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->projection,        CArray_Matrix_wrap(wrap->config.projection, 2, self));
    RB_OBJ_WRITE(self, &wrap->viewOffset,        CArray_Matrix_wrap(wrap->config.viewOffset, 2, self));
    RB_OBJ_WRITE(self, &wrap->leftLensCenter,    CArray_Float_wrap(wrap->config.leftLensCenter, 2, self));
    RB_OBJ_WRITE(self, &wrap->rightLensCenter,   CArray_Float_wrap(wrap->config.rightLensCenter, 2, self));
    RB_OBJ_WRITE(self, &wrap->leftScreenCenter,  CArray_Float_wrap(wrap->config.leftScreenCenter, 2, self));
    RB_OBJ_WRITE(self, &wrap->rightScreenCenter, CArray_Float_wrap(wrap->config.rightScreenCenter, 2, self));
    RB_OBJ_WRITE(self, &wrap->scale,             CArray_Float_wrap(wrap->config.scale, 2, self));
    RB_OBJ_WRITE(self, &wrap->scaleIn,           CArray_Float_wrap(wrap->config.scaleIn, 2, self));
}

CLASS_TMPL_WRAP_FUNCTIONS(VrStereoConfig, config);

bool has_VrStereoConfig_getters(VALUE obj)
{
    for (int i=0; i<VR_STEREO_CONFIG_ARG_COUNT; i++) {
        if (!rb_respond_to(obj, erl_VrStereoConfig_keyword_ids[i])) {
            return false;
        }
    }
    return true;
}

static VALUE erl_VrStereoConfig_initialize(int argc, VALUE *argv, VALUE self)
{
    VALUE kwargs[VR_STEREO_CONFIG_ARG_COUNT];
    VALUE projection = Qnil;
    VALUE viewOffset = Qnil;
    VALUE leftLensCenter = Qnil;
    VALUE rightLensCenter = Qnil;
    VALUE leftScreenCenter = Qnil;
    VALUE rightScreenCenter = Qnil;
    VALUE scale = Qnil;
    VALUE scaleIn = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "08:", &projection, &viewOffset, &leftLensCenter, &rightLensCenter, &leftScreenCenter, &rightScreenCenter, &scale, &scaleIn, &opt);
    if ((viewOffset == Qnil) && (leftLensCenter == Qnil) && (rightLensCenter == Qnil) && (leftScreenCenter == Qnil) && (rightScreenCenter == Qnil) && (scale == Qnil) && (scaleIn == Qnil)) {
        if (!NIL_P(projection)) {
            VALUE in = projection;
            if (has_VrStereoConfig_getters(in)) {
                projection        = rb_funcall(in, erl_VrStereoConfig_keyword_ids[0], 0);
                viewOffset        = rb_funcall(in, erl_VrStereoConfig_keyword_ids[1], 0);
                leftLensCenter    = rb_funcall(in, erl_VrStereoConfig_keyword_ids[2], 0);
                rightLensCenter   = rb_funcall(in, erl_VrStereoConfig_keyword_ids[3], 0);
                leftScreenCenter  = rb_funcall(in, erl_VrStereoConfig_keyword_ids[4], 0);
                rightScreenCenter = rb_funcall(in, erl_VrStereoConfig_keyword_ids[5], 0);
                scale             = rb_funcall(in, erl_VrStereoConfig_keyword_ids[6], 0);
                scaleIn           = rb_funcall(in, erl_VrStereoConfig_keyword_ids[7], 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 8) {
                    rb_raise(rb_eArgError, "array is too short - expected 8 entries (projection, viewOffset, leftLensCenter, rightLensCenter, leftScreenCenter, rightScreenCenter, scale, scaleIn)");
                }

                projection        = rb_ary_entry(in, 0);
                viewOffset        = rb_ary_entry(in, 1);
                leftLensCenter    = rb_ary_entry(in, 2);
                rightLensCenter   = rb_ary_entry(in, 3);
                leftScreenCenter  = rb_ary_entry(in, 4);
                rightScreenCenter = rb_ary_entry(in, 5);
                viewOffset        = rb_ary_entry(in, 6);
                viewOffset        = rb_ary_entry(in, 7);
            } else {
                rb_raise(rb_eTypeError, "expected a 8-element array, an object with VRStereoConfig getters (projection, viewOffset, leftLensCenter, rightLensCenter, leftScreenCenter, rightScreenCenter, scale, scaleIn) or 8 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_VrStereoConfig_keyword_ids, 0, 8, kwargs);
        if (kwargs[0] != Qundef) { projection        = kwargs[0]; }
        if (kwargs[1] != Qundef) { viewOffset        = kwargs[1]; }
        if (kwargs[2] != Qundef) { leftLensCenter    = kwargs[2]; }
        if (kwargs[3] != Qundef) { rightLensCenter   = kwargs[3]; }
        if (kwargs[4] != Qundef) { leftScreenCenter  = kwargs[4]; }
        if (kwargs[5] != Qundef) { rightScreenCenter = kwargs[5]; }
        if (kwargs[6] != Qundef) { scale             = kwargs[6]; }
        if (kwargs[7] != Qundef) { scaleIn           = kwargs[7]; }
    }

    if (projection != Qnil) {
        erl_VrStereoConfig_set_projection(self, projection);
    }

    if (viewOffset != Qnil) {
        erl_VrStereoConfig_set_viewOffset(self, viewOffset);
    }

    if (leftLensCenter != Qnil) {
        erl_VrStereoConfig_set_leftLensCenter(self, leftLensCenter);
    }

    if (rightLensCenter != Qnil) {
        erl_VrStereoConfig_set_rightLensCenter(self, rightLensCenter);
    }

    if (leftScreenCenter != Qnil) {
        erl_VrStereoConfig_set_leftScreenCenter(self, leftScreenCenter);
    }

    if (rightScreenCenter != Qnil) {
        erl_VrStereoConfig_set_rightScreenCenter(self, rightScreenCenter);
    }

    if (scale != Qnil) {
        erl_VrStereoConfig_set_scale(self, scale);
    }

    if (scaleIn != Qnil) {
        erl_VrStereoConfig_set_scaleIn(self, scaleIn);
    }

    return self;
}

static VALUE erl_VrStereoConfig_get_projection(VALUE self)
{
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    return wrap->projection;
}

static VALUE erl_VrStereoConfig_get_viewOffset(VALUE self)
{
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    return wrap->viewOffset;
}

static VALUE erl_VrStereoConfig_get_leftLensCenter(VALUE self)
{
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    return wrap->leftLensCenter;
}

static VALUE erl_VrStereoConfig_get_rightLensCenter(VALUE self)
{
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    return wrap->rightLensCenter;
}

static VALUE erl_VrStereoConfig_get_leftScreenCenter(VALUE self)
{
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    return wrap->leftScreenCenter;
}

static VALUE erl_VrStereoConfig_get_rightScreenCenter(VALUE self)
{
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    return wrap->rightScreenCenter;
}

static VALUE erl_VrStereoConfig_get_scale(VALUE self)
{
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    return wrap->scale;
}

static VALUE erl_VrStereoConfig_get_scaleIn(VALUE self)
{
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    return wrap->scaleIn;
}

static void set_matrix_pair(VrStereoConfig *config, VALUE newvalue, size_t offset)
{
    char *base = (char *)config;
    Matrix *pair = (Matrix *)(base + offset);
    Matrix *entry_matrix;

    switch (TYPE(newvalue)) {
    case T_ARRAY:
        entry_matrix = VALUE2Matrix(rb_ary_entry(newvalue, 0));
        pair[0] = *entry_matrix;
        entry_matrix = VALUE2Matrix(rb_ary_entry(newvalue, 1));
        pair[1] = *entry_matrix;
        return;

    case T_DATA:
        if (is_carray_Matrix(newvalue)) {
            carray *arr = VALUE2Matrix_carray(newvalue);
            Matrix *p = Matrix_carray_get_pointer(arr);
            pair[0] = p[0];
            pair[1] = p[1];
            return;
        }
    }

    rb_raise(rb_eTypeError, "invalid type - expected Array[Matrix] or Raylib::CArray::Matrix");
}

static VALUE erl_VrStereoConfig_set_projection(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    set_matrix_pair(&wrap->config, newvalue, offsetof(VrStereoConfig, projection));
    return wrap->projection;
}

static VALUE erl_VrStereoConfig_set_viewOffset(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    set_matrix_pair(&wrap->config, newvalue, offsetof(VrStereoConfig, viewOffset));
    return wrap->viewOffset;
}

static void set_float_pair(VrStereoConfig *config, VALUE newvalue, size_t offset)
{
    char *base = (char *)config;
    float *pair = (float *)(base + offset);

    switch (TYPE(newvalue)) {
    case T_ARRAY:
        pair[0] = (float)NUM2DBL(rb_ary_entry(newvalue, 0));
        pair[1] = (float)NUM2DBL(rb_ary_entry(newvalue, 1));
        return;

    case T_DATA:
        if (is_carray_Float(newvalue)) {
            carray *arr = VALUE2Float_carray(newvalue);
            float *p = Float_carray_get_pointer(arr);
            pair[0] = p[0];
            pair[1] = p[1];
            return;
        }
    }

    rb_raise(rb_eTypeError, "invalid type - expected Array[Float] or Raylib::CArray::Float");
}

static VALUE erl_VrStereoConfig_set_leftLensCenter(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    set_float_pair(&wrap->config, newvalue, offsetof(VrStereoConfig, leftLensCenter));
    return wrap->leftLensCenter;
}

static VALUE erl_VrStereoConfig_set_rightLensCenter(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    set_float_pair(&wrap->config, newvalue, offsetof(VrStereoConfig, rightLensCenter));
    return wrap->rightLensCenter;
}

static VALUE erl_VrStereoConfig_set_leftScreenCenter(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    set_float_pair(&wrap->config, newvalue, offsetof(VrStereoConfig, leftScreenCenter));
    return wrap->leftScreenCenter;
}

static VALUE erl_VrStereoConfig_set_rightScreenCenter(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    set_float_pair(&wrap->config, newvalue, offsetof(VrStereoConfig, rightScreenCenter));
    return wrap->rightScreenCenter;
}

static VALUE erl_VrStereoConfig_set_scale(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    set_float_pair(&wrap->config, newvalue, offsetof(VrStereoConfig, scale));
    return wrap->scale;
}

static VALUE erl_VrStereoConfig_set_scaleIn(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(self);
    set_float_pair(&wrap->config, newvalue, offsetof(VrStereoConfig, scaleIn));
    return wrap->scaleIn;
}

void Init_easy_raylib_raylib_struct_vr_stereo_config(void)
{
    CONST_ID(erl_VrStereoConfig_keyword_ids[0], "projection");
    CONST_ID(erl_VrStereoConfig_keyword_ids[1], "vieOffset");
    CONST_ID(erl_VrStereoConfig_keyword_ids[2], "leftLenseCenter");
    CONST_ID(erl_VrStereoConfig_keyword_ids[3], "rightLenseCenter");

    CONST_ID(erl_VrStereoConfig_keyword_ids[4], "leftScreenCenter");
    CONST_ID(erl_VrStereoConfig_keyword_ids[5], "rightScreenCenter");
    CONST_ID(erl_VrStereoConfig_keyword_ids[6], "scale");
    CONST_ID(erl_VrStereoConfig_keyword_ids[7], "scaleIn");

    CLASS_TMPL_BASIC_DEFS(VrStereoConfig);

    rb_define_method(mRaylib_cVrStereoConfig, "initialize",        erl_VrStereoConfig_initialize,           -1);

    rb_define_method(mRaylib_cVrStereoConfig, "projection",        erl_VrStereoConfig_get_projection,        0);
    rb_define_method(mRaylib_cVrStereoConfig, "viewOffset",        erl_VrStereoConfig_get_viewOffset,        0);
    rb_define_method(mRaylib_cVrStereoConfig, "leftLensCenter",    erl_VrStereoConfig_get_leftLensCenter,    0);
    rb_define_method(mRaylib_cVrStereoConfig, "rightLensCenter",   erl_VrStereoConfig_get_rightLensCenter,   0);
    rb_define_method(mRaylib_cVrStereoConfig, "leftScreenCenter",  erl_VrStereoConfig_get_leftScreenCenter,  0);
    rb_define_method(mRaylib_cVrStereoConfig, "rightScreenCenter", erl_VrStereoConfig_get_rightScreenCenter, 0);
    rb_define_method(mRaylib_cVrStereoConfig, "scale",             erl_VrStereoConfig_get_scale,             0);
    rb_define_method(mRaylib_cVrStereoConfig, "scaleIn",           erl_VrStereoConfig_get_scaleIn,           0);

    rb_define_method(mRaylib_cVrStereoConfig, "projection=",        erl_VrStereoConfig_set_projection,        1);
    rb_define_method(mRaylib_cVrStereoConfig, "viewOffset=",        erl_VrStereoConfig_set_viewOffset,        1);
    rb_define_method(mRaylib_cVrStereoConfig, "leftLensCenter=",    erl_VrStereoConfig_set_leftLensCenter,    1);
    rb_define_method(mRaylib_cVrStereoConfig, "rightLensCenter=",   erl_VrStereoConfig_set_rightLensCenter,   1);
    rb_define_method(mRaylib_cVrStereoConfig, "leftScreenCenter=",  erl_VrStereoConfig_set_leftScreenCenter,  1);
    rb_define_method(mRaylib_cVrStereoConfig, "rightScreenCenter=", erl_VrStereoConfig_set_rightScreenCenter, 1);
    rb_define_method(mRaylib_cVrStereoConfig, "scale=",             erl_VrStereoConfig_set_scale,             1);
    rb_define_method(mRaylib_cVrStereoConfig, "scaleIn=",           erl_VrStereoConfig_set_scaleIn,           1);
}
