#include "easy_raylib.h"

VALUE mRaylib_cVrDeviceInfo;

#define VR_DEVICE_INFO_ARG_COUNT 9
ID erl_VrDeviceInfo_keyword_ids[VR_DEVICE_INFO_ARG_COUNT];

static VALUE erl_VrDeviceInfo_set_hResolution(VALUE self, VALUE newvalue);
static VALUE erl_VrDeviceInfo_set_vResolution(VALUE self, VALUE newvalue);
static VALUE erl_VrDeviceInfo_set_hScreenSize(VALUE self, VALUE newvalue);
static VALUE erl_VrDeviceInfo_set_vScreenSize(VALUE self, VALUE newvalue);
static VALUE erl_VrDeviceInfo_set_eyeToScreenDistance(VALUE self, VALUE newvalue);
static VALUE erl_VrDeviceInfo_set_lensSeparationDistance(VALUE self, VALUE newvalue);
static VALUE erl_VrDeviceInfo_set_interpupillaryDistance(VALUE self, VALUE newvalue);
static VALUE erl_VrDeviceInfo_set_lensDistortionValues(VALUE self, VALUE newvalue);
static VALUE erl_VrDeviceInfo_set_chromaAbCorrection(VALUE self, VALUE newvalue);

class_writer_func erl_VrDeviceInfo_writer_func[] = {
    erl_VrDeviceInfo_set_hResolution,
    erl_VrDeviceInfo_set_vResolution,
    erl_VrDeviceInfo_set_hScreenSize,
    erl_VrDeviceInfo_set_vScreenSize,
    erl_VrDeviceInfo_set_eyeToScreenDistance,
    erl_VrDeviceInfo_set_lensSeparationDistance,
    erl_VrDeviceInfo_set_interpupillaryDistance,
    erl_VrDeviceInfo_set_lensDistortionValues,
    erl_VrDeviceInfo_set_chromaAbCorrection
};

RUBY_REFERENCES(VrDeviceInfoWrap_refs) = {
    RUBY_REF_EDGE(VrDeviceInfoWrap, lensDistortionValues),
    RUBY_REF_EDGE(VrDeviceInfoWrap, chromaAbCorrection),
    RUBY_REF_END
};

const rb_data_type_t erl_VrDeviceInfo_type = {
    .wrap_struct_name = "VrDeviceInfo",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(VrDeviceInfoWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void VrDeviceInfo_setup_internal_object_refs(VrDeviceInfoWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->lensDistortionValues, CArray_Float_wrap(wrap->device_info.lensDistortionValues, 4, self));
    RB_OBJ_WRITE(self, &wrap->chromaAbCorrection, CArray_Float_wrap(wrap->device_info.chromaAbCorrection, 4, self));
}

CLASS_TMPL_WRAP_FUNCTIONS(VrDeviceInfo, device_info);

bool has_VrDeviceInfo_getters(VALUE obj)
{
    for (int i=0; i<VR_DEVICE_INFO_ARG_COUNT; i++) {
        if (!rb_respond_to(obj, erl_VrDeviceInfo_keyword_ids[i])) {
            return false;
        }
    }
    return true;
}

static VALUE erl_VrDeviceInfo_initialize(int argc, VALUE *argv, VALUE self)
{
    VrDeviceInfoWrap *wrap = VALUE2VrDeviceInfoWrap(self);
    VrDeviceInfo *vself = &wrap->device_info;

    VALUE kwargs[9];
    VALUE hResolution = Qnil;
    VALUE vResolution = Qnil;
    VALUE hScreenSize = Qnil;
    VALUE vScreenSize = Qnil;
    VALUE eyeToScreenDistance = Qnil;
    VALUE lensSeparationDistance = Qnil;
    VALUE interpupillaryDistance = Qnil;
    VALUE lensDistortionValues = Qnil;
    VALUE chromaAbCorrection = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "09:", &hResolution, &vResolution, &hScreenSize, &vScreenSize, &eyeToScreenDistance, &lensSeparationDistance, &interpupillaryDistance, &lensDistortionValues, &chromaAbCorrection, &opt);

    if ((vResolution == Qnil) && (hScreenSize == Qnil) && (vScreenSize == Qnil) && (eyeToScreenDistance == Qnil) && (lensSeparationDistance == Qnil) && (interpupillaryDistance == Qnil) && (lensDistortionValues == Qnil) && (chromaAbCorrection == Qnil)) {
        if (!NIL_P(hResolution)) {
            VALUE in = hResolution;
            if (has_VrDeviceInfo_getters(in)) {
                hResolution            = rb_funcall(in, erl_VrDeviceInfo_keyword_ids[0], 0);
                vResolution            = rb_funcall(in, erl_VrDeviceInfo_keyword_ids[1], 0);
                hScreenSize            = rb_funcall(in, erl_VrDeviceInfo_keyword_ids[2], 0);
                vScreenSize            = rb_funcall(in, erl_VrDeviceInfo_keyword_ids[3], 0);
                eyeToScreenDistance    = rb_funcall(in, erl_VrDeviceInfo_keyword_ids[4], 0);
                lensSeparationDistance = rb_funcall(in, erl_VrDeviceInfo_keyword_ids[5], 0);
                interpupillaryDistance = rb_funcall(in, erl_VrDeviceInfo_keyword_ids[6], 0);
                lensDistortionValues   = rb_funcall(in, erl_VrDeviceInfo_keyword_ids[7], 0);
                chromaAbCorrection     = rb_funcall(in, erl_VrDeviceInfo_keyword_ids[8], 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 9) {
                    rb_raise(rb_eArgError, "array is too short - expected 9 entries (hResolution, vResolution, hScreenSize, vScreenSize, eyeToScreenDistance, lensSeparationDistance, interpupillaryDistance, lensDistortionValues, chromaAbCorrection)");
                }

                hResolution            = rb_ary_entry(in, 0);
                vResolution            = rb_ary_entry(in, 1);
                hScreenSize            = rb_ary_entry(in, 2);
                vScreenSize            = rb_ary_entry(in, 3);
                eyeToScreenDistance    = rb_ary_entry(in, 4);
                lensSeparationDistance = rb_ary_entry(in, 5);
                interpupillaryDistance = rb_ary_entry(in, 6);
                lensDistortionValues   = rb_ary_entry(in, 7);
                chromaAbCorrection     = rb_ary_entry(in, 8);
            } else {
                rb_raise(rb_eTypeError, "expected a 9-element array, an object with VRDeviceInfo getters (hResolution, vResolution, hScreenSize, vScreenSize, eyeToScreenDistance, lensSeparationDistance, interpupillaryDistance, lensDistortionValues, chromaAbCorrection) or 9 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_VrDeviceInfo_keyword_ids, 0, 9, kwargs);
        if (kwargs[0] != Qundef) { hResolution            = kwargs[0]; }
        if (kwargs[1] != Qundef) { vResolution            = kwargs[1]; }
        if (kwargs[2] != Qundef) { hScreenSize            = kwargs[2]; }
        if (kwargs[3] != Qundef) { vScreenSize            = kwargs[3]; }
        if (kwargs[4] != Qundef) { eyeToScreenDistance    = kwargs[4]; }
        if (kwargs[5] != Qundef) { lensSeparationDistance = kwargs[5]; }
        if (kwargs[6] != Qundef) { interpupillaryDistance = kwargs[6]; }
        if (kwargs[7] != Qundef) { lensDistortionValues   = kwargs[7]; }
        if (kwargs[8] != Qundef) { chromaAbCorrection     = kwargs[8]; }
    }

    if (hResolution == Qnil) {
        vself->hResolution = 0;
    } else {
        vself->hResolution = NUM2INT(hResolution);
    }

    if (vResolution == Qnil) {
        vself->vResolution = 0;
    } else {
        vself->vResolution = NUM2INT(vResolution);
    }

    if (hScreenSize == Qnil) {
        vself->hScreenSize = 0.0f;
    } else {
        vself->hScreenSize = (float)NUM2DBL(hScreenSize);
    }

    if (vScreenSize == Qnil) {
        vself->vScreenSize = 0.0f;
    } else {
        vself->vScreenSize = (float)NUM2DBL(vScreenSize);
    }

    if (eyeToScreenDistance == Qnil) {
        vself->eyeToScreenDistance = 0.0f;
    } else {
        vself->eyeToScreenDistance = (float)NUM2DBL(eyeToScreenDistance);
    }

    if (lensSeparationDistance == Qnil) {
        vself->lensSeparationDistance = 0.0f;
    } else {
        vself->lensSeparationDistance = (float)NUM2DBL(lensSeparationDistance);
    }

    if (interpupillaryDistance == Qnil) {
        vself->interpupillaryDistance = 0.0f;
    } else {
        vself->interpupillaryDistance = (float)NUM2DBL(interpupillaryDistance);
    }

    if (lensDistortionValues != Qnil) {
        erl_VrDeviceInfo_set_lensDistortionValues(self, lensDistortionValues);
    }

    if (chromaAbCorrection != Qnil) {
        erl_VrDeviceInfo_set_chromaAbCorrection(self, chromaAbCorrection);
    }

    return self;
}

static VALUE erl_VrDeviceInfo_get_hResolution(VALUE self)
{
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    return INT2NUM(dinfo->hResolution);
}

static VALUE erl_VrDeviceInfo_get_vResolution(VALUE self)
{
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    return INT2NUM(dinfo->vResolution);
}

static VALUE erl_VrDeviceInfo_get_hScreenSize(VALUE self)
{
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    return DBL2NUM((float)dinfo->hScreenSize);
}

static VALUE erl_VrDeviceInfo_get_vScreenSize(VALUE self)
{
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    return DBL2NUM((float)dinfo->vScreenSize);
}

static VALUE erl_VrDeviceInfo_get_eyeToScreenDistance(VALUE self)
{
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    return DBL2NUM((float)dinfo->eyeToScreenDistance);
}

static VALUE erl_VrDeviceInfo_get_lensSeparationDistance(VALUE self)
{
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    return DBL2NUM((float)dinfo->lensSeparationDistance);
}

static VALUE erl_VrDeviceInfo_get_interpupillaryDistance(VALUE self)
{
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    return DBL2NUM((float)dinfo->interpupillaryDistance);
}

static VALUE erl_VrDeviceInfo_get_lensDistortionValues(VALUE self)
{
    VrDeviceInfoWrap *wrap = VALUE2VrDeviceInfoWrap(self);
    return wrap->lensDistortionValues;
}

static VALUE erl_VrDeviceInfo_get_chromaAbCorrection(VALUE self)
{
    VrDeviceInfoWrap *wrap = VALUE2VrDeviceInfoWrap(self);
    return wrap->chromaAbCorrection;
}

static VALUE erl_VrDeviceInfo_set_hResolution(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    dinfo->hResolution = NUM2INT(newvalue);
    return INT2NUM(dinfo->hResolution);
}

static VALUE erl_VrDeviceInfo_set_vResolution(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    dinfo->vResolution = NUM2INT(newvalue);
    return INT2NUM(dinfo->vResolution);
}

static VALUE erl_VrDeviceInfo_set_hScreenSize(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    dinfo->hScreenSize = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)dinfo->hScreenSize);
}

static VALUE erl_VrDeviceInfo_set_vScreenSize(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    dinfo->vScreenSize = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)dinfo->vScreenSize);
}

static VALUE erl_VrDeviceInfo_set_eyeToScreenDistance(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    dinfo->eyeToScreenDistance = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)dinfo->eyeToScreenDistance);
}

static VALUE erl_VrDeviceInfo_set_lensSeparationDistance(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    dinfo->lensSeparationDistance = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)dinfo->lensSeparationDistance);
}

static VALUE erl_VrDeviceInfo_set_interpupillaryDistance(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(self);
    dinfo->interpupillaryDistance = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)dinfo->interpupillaryDistance);
}

static void set_float_quad(VrDeviceInfo *device_info, VALUE newvalue, size_t offset)
{
    char *base = (char *)device_info;
    float *quad = (float *)(base + offset);

    switch (TYPE(newvalue)) {
    case T_ARRAY:
        quad[0] = (float)NUM2DBL(rb_ary_entry(newvalue, 0));
        quad[1] = (float)NUM2DBL(rb_ary_entry(newvalue, 1));
        quad[2] = (float)NUM2DBL(rb_ary_entry(newvalue, 2));
        quad[3] = (float)NUM2DBL(rb_ary_entry(newvalue, 3));
        return;

    case T_DATA:
        if (is_carray_Float(newvalue)) {
            carray *arr = VALUE2Float_carray(newvalue);
            float *p = Float_carray_get_pointer(arr);
            quad[0] = p[0];
            quad[1] = p[1];
            quad[2] = p[2];
            quad[3] = p[3];
            return;
        }
    }

    rb_raise(rb_eTypeError, "invalid type - expected Array[Float] or Raylib::CArray::Float");
}

static VALUE erl_VrDeviceInfo_set_lensDistortionValues(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrDeviceInfoWrap *wrap = VALUE2VrDeviceInfoWrap(self);
    set_float_quad(&wrap->device_info, newvalue, offsetof(VrDeviceInfo, lensDistortionValues));
    return wrap->lensDistortionValues;
}

static VALUE erl_VrDeviceInfo_set_chromaAbCorrection(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    VrDeviceInfoWrap *wrap = VALUE2VrDeviceInfoWrap(self);
    set_float_quad(&wrap->device_info, newvalue, offsetof(VrDeviceInfo, chromaAbCorrection));
    return wrap->chromaAbCorrection;
}

void Init_easy_raylib_raylib_struct_vr_device_info(void)
{
    CONST_ID(erl_VrDeviceInfo_keyword_ids[0], "hResolution");
    CONST_ID(erl_VrDeviceInfo_keyword_ids[1], "vResolution");
    CONST_ID(erl_VrDeviceInfo_keyword_ids[2], "hScreenSize");
    CONST_ID(erl_VrDeviceInfo_keyword_ids[3], "vScreenSize");
    CONST_ID(erl_VrDeviceInfo_keyword_ids[4], "eyeToScreenDistance");
    CONST_ID(erl_VrDeviceInfo_keyword_ids[5], "lensSeparationDistance");
    CONST_ID(erl_VrDeviceInfo_keyword_ids[6], "interpupillaryDistance");
    CONST_ID(erl_VrDeviceInfo_keyword_ids[7], "lensDistortionValues");
    CONST_ID(erl_VrDeviceInfo_keyword_ids[8], "chromaAbCorrection");

    CLASS_TMPL_BASIC_DEFS(VrDeviceInfo);

    rb_define_method(mRaylib_cVrDeviceInfo, "initialize", erl_VrDeviceInfo_initialize, -1);

    rb_define_method(mRaylib_cVrDeviceInfo, "hResolution",             erl_VrDeviceInfo_get_hResolution,            0);
    rb_define_method(mRaylib_cVrDeviceInfo, "vResolution",             erl_VrDeviceInfo_get_vResolution,            0);
    rb_define_method(mRaylib_cVrDeviceInfo, "hScreenSize",             erl_VrDeviceInfo_get_hScreenSize,            0);
    rb_define_method(mRaylib_cVrDeviceInfo, "vScreenSize",             erl_VrDeviceInfo_get_vScreenSize,            0);
    rb_define_method(mRaylib_cVrDeviceInfo, "eyeToScreenDistance",     erl_VrDeviceInfo_get_eyeToScreenDistance,    0);
    rb_define_method(mRaylib_cVrDeviceInfo, "lensSeparationDistance",  erl_VrDeviceInfo_get_lensSeparationDistance, 0);
    rb_define_method(mRaylib_cVrDeviceInfo, "interpupillaryDistance",  erl_VrDeviceInfo_get_interpupillaryDistance, 0);
    rb_define_method(mRaylib_cVrDeviceInfo, "lensDistortionValues",    erl_VrDeviceInfo_get_lensDistortionValues,   0);
    rb_define_method(mRaylib_cVrDeviceInfo, "chromaAbCorrection",      erl_VrDeviceInfo_get_chromaAbCorrection,     0);

    rb_define_method(mRaylib_cVrDeviceInfo, "hResolution=",            erl_VrDeviceInfo_set_hResolution,            1);
    rb_define_method(mRaylib_cVrDeviceInfo, "vResolution=",            erl_VrDeviceInfo_set_vResolution,            1);
    rb_define_method(mRaylib_cVrDeviceInfo, "hScreenSize=",            erl_VrDeviceInfo_set_hScreenSize,            1);
    rb_define_method(mRaylib_cVrDeviceInfo, "vScreenSize=",            erl_VrDeviceInfo_set_vScreenSize,            1);
    rb_define_method(mRaylib_cVrDeviceInfo, "eyeToScreenDistance=",    erl_VrDeviceInfo_set_eyeToScreenDistance,    1);
    rb_define_method(mRaylib_cVrDeviceInfo, "lensSeparationDistance=", erl_VrDeviceInfo_set_lensSeparationDistance, 1);
    rb_define_method(mRaylib_cVrDeviceInfo, "interpupillaryDistance=", erl_VrDeviceInfo_set_interpupillaryDistance, 1);
    rb_define_method(mRaylib_cVrDeviceInfo, "lensDistortionValues=",   erl_VrDeviceInfo_set_lensDistortionValues,   1);
    rb_define_method(mRaylib_cVrDeviceInfo, "chromaAbCorrection=",     erl_VrDeviceInfo_set_chromaAbCorrection,     1);
}
