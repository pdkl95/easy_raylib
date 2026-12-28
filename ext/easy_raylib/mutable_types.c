#include "easy_raylib.h"

VALUE mRaylib_cMutableType;
VALUE mRaylib_cMutableNumeric;
VALUE mRaylib_cMutableBool;
VALUE mRaylib_cMutableInteger;
VALUE mRaylib_cMutableFloat;

bool GET_MutableBool(VALUE obj)
{
    if (NIL_P(obj)) {
        return false;
    } else if (rb_obj_is_kind_of(obj, mRaylib_cMutableBool)) {
        VALUE ret = rb_funcall(obj, erl_getobj_id, 0);
        return RTEST(ret);
    } else {
        if (RTEST(obj)) {
            WARN_OUTPUT_LOST_WITHOUT_MUTABLE_TYPE(true, MutableBool);
            return true;
        } else {
            WARN_OUTPUT_LOST_WITHOUT_MUTABLE_TYPE(false, MutableBool);
            return false;
        }
    }
}

void SET_MutableBool(VALUE obj, bool value)
{
    if (rb_obj_is_kind_of(obj, mRaylib_cMutableBool)) {
        rb_funcall(obj, erl_setobj_id, 1, value ? Qtrue : Qfalse);
    }
}

int GET_MutableInteger(VALUE obj)
{
    if (NIL_P(obj)) {
        return 0;
    } else if (rb_obj_is_kind_of(obj, mRaylib_cMutableNumeric)) {
        VALUE ret = rb_funcall(obj, erl_getobj_id, 0);
        return NUM2INT(ret);
    } else {
        VALUE intobj = rb_check_to_int(obj);
        if (intobj == Qnil) {
            rb_raise(rb_eTypeError, "expected a MutableInteger (or at least something that can be coerced into an Integer");
        } else {
            WARN_OUTPUT_LOST_WITHOUT_MUTABLE_TYPE(Integer, MutableInteger);
            return NUM2INT(intobj);
        }
    }
}

void SET_MutableInteger(VALUE obj, int value)
{
    if (rb_obj_is_kind_of(obj, mRaylib_cMutableNumeric)) {
        rb_funcall(obj, erl_setobj_id, 1, INT2NUM(value));
    }
}

float GET_MutableFloat(VALUE obj)
{
    if (NIL_P(obj)) {
        return 0.0f;
    } else if (rb_obj_is_kind_of(obj, mRaylib_cMutableNumeric)) {
        VALUE ret = rb_funcall(obj, erl_getobj_id, 0);
        return (float)NUM2DBL(ret);
    } else {
        VALUE floatobj = rb_check_to_float(obj);
        if (floatobj == Qnil) {
            rb_raise(rb_eTypeError, "expected a MutableFloat (or at least something that can be coerced into a Float");
        } else {
            WARN_OUTPUT_LOST_WITHOUT_MUTABLE_TYPE(Float, MutableFloat);
            return (float)NUM2DBL(floatobj);
        }
    }
}

void SET_MutableFloat(VALUE obj, float value)
{
    if (rb_obj_is_kind_of(obj, mRaylib_cMutableNumeric)) {
        rb_funcall(obj, erl_setobj_id, 1, DBL2NUM(value));
    }
}


void Init_easy_raylib_mutable_types(void)
{
    rb_require("delegate");
    VALUE cSimpleDelegator = rb_path2class("SimpleDelegator");
    mRaylib_cMutableType    = rb_define_class_under(mRaylib, "MutableType",    cSimpleDelegator);
    mRaylib_cMutableBool    = rb_define_class_under(mRaylib, "MutableBool",    mRaylib_cMutableType);
    mRaylib_cMutableNumeric = rb_define_class_under(mRaylib, "MutableNumeric", mRaylib_cMutableType);
    mRaylib_cMutableInteger = rb_define_class_under(mRaylib, "MutableInteger", mRaylib_cMutableNumeric);
    mRaylib_cMutableFloat   = rb_define_class_under(mRaylib, "MutableFloat",   mRaylib_cMutableNumeric);
}
