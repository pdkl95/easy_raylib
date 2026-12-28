#include "easy_raylib.h"
#include "raymath_structs.h"

#define RAYMATH_STATIC_INLINE
#include "raylib/raymath.h"

VALUE mRaylib_cQuaternion;

ID erl_Quaternion_keyword_ids[4];

static VALUE erl_Quaternion_set_x(VALUE self, VALUE newvalue);
static VALUE erl_Quaternion_set_y(VALUE self, VALUE newvalue);
static VALUE erl_Quaternion_set_z(VALUE self, VALUE newvalue);
static VALUE erl_Quaternion_set_w(VALUE self, VALUE newvalue);

class_writer_func erl_Quaternion_writer_func[] = {
    erl_Quaternion_set_x,
    erl_Quaternion_set_y,
    erl_Quaternion_set_z,
    erl_Quaternion_set_w
};

const rb_data_type_t erl_Quaternion_type = {
    .wrap_struct_name = "Quaternion",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
#ifdef EMBED_RAYMATH_QUATERNION
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED | RUBY_TYPED_EMBEDDABLE
#else
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
#endif
};

const rb_data_type_t erl_Quaternion_wraponly_type = {
    .wrap_struct_name = "QuaternionWrapOnly",
    .parent = &erl_Quaternion_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(Quaternion);

static inline bool has_Quaternion_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_x_id)
        && rb_respond_to(obj, erl_y_id)
        && rb_respond_to(obj, erl_z_id)
        && rb_respond_to(obj, erl_w_id);
}

static VALUE erl_Quaternion_initialize(int argc, VALUE *argv, VALUE self)
{
    Quaternion *pself = VALUE2Quaternion(self);


    VALUE kwargs[4];
    VALUE x = Qnil;
    VALUE y = Qnil;
    VALUE z = Qnil;
    VALUE w = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "04:", &x, &y, &z, &w, &opt);

    if ((y == Qnil) && (z == Qnil) && (w == Qnil)) {
        if (!NIL_P(x)) {
            VALUE in = x;
            if (has_Quaternion_getters(in)) {
                x = rb_funcall(in, erl_x_id, 0);
                y = rb_funcall(in, erl_y_id, 0);
                z = rb_funcall(in, erl_z_id, 0);
                w = rb_funcall(in, erl_w_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 4) {
                    rb_raise(rb_eArgError, "array is too short - expected 4 entries (x, y, z, w)");
                }

                x = rb_ary_entry(in, 0);
                y = rb_ary_entry(in, 1);
                z = rb_ary_entry(in, 2);
                w = rb_ary_entry(in, 3);
            } else {
                rb_raise(rb_eTypeError, "expected a 4-element array, an object with Quaternion getters (x, y, z, w) or 4 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Quaternion_keyword_ids, 0, 4, kwargs);
        if (kwargs[0] != Qundef) { x = kwargs[0]; }
        if (kwargs[1] != Qundef) { y = kwargs[1]; }
        if (kwargs[2] != Qundef) { z = kwargs[2]; }
        if (kwargs[3] != Qundef) { w = kwargs[3]; }
    }

    if (x == Qnil) {
        pself->x = 0.0f;
    } else {
        pself->x = (float)NUM2DBL(x);
    }

    if (y == Qnil) {
        pself->y = 0.0f;
    } else {
        pself->y = (float)NUM2DBL(y);
    }

    if (z == Qnil) {
        pself->z = 0.0f;
    } else {
        pself->z = (float)NUM2DBL(z);
    }

    if (w == Qnil) {
        pself->w = 0.0f;
    } else {
        pself->w = (float)NUM2DBL(w);
    }

    return self;
}

static VALUE erl_Quaternion_get_x(VALUE self)
{
    Quaternion *v = VALUE2Quaternion(self);
    return DBL2NUM((double)v->x);
}

static VALUE erl_Quaternion_set_x(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Quaternion *v = VALUE2Quaternion(self);
    float val = (float)NUM2DBL(newvalue);
    v->x = val;
    return DBL2NUM((double)v->x);
}

static VALUE erl_Quaternion_get_y(VALUE self)
{
    Quaternion *v = VALUE2Quaternion(self);
    return DBL2NUM((double)v->y);
}

static VALUE erl_Quaternion_set_y(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Quaternion *v = VALUE2Quaternion(self);
    float val = (float)NUM2DBL(newvalue);
    v->y = val;
    return DBL2NUM((double)v->y);
}

static VALUE erl_Quaternion_get_z(VALUE self)
{
    Quaternion *v = VALUE2Quaternion(self);
    return DBL2NUM((double)v->z);
}

static VALUE erl_Quaternion_set_z(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Quaternion *v = VALUE2Quaternion(self);
    float val = (float)NUM2DBL(newvalue);
    v->z = val;
    return DBL2NUM((double)v->z);
}

static VALUE erl_Quaternion_get_w(VALUE self)
{
    Quaternion *v = VALUE2Quaternion(self);
    return DBL2NUM((double)v->w);
}

static VALUE erl_Quaternion_set_w(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Quaternion *v = VALUE2Quaternion(self);
    float val = (float)NUM2DBL(newvalue);
    v->w = val;
    return DBL2NUM((double)v->w);
}

static VALUE erl_Quaternion_to_a(VALUE self)
{
    Quaternion *vself  = VALUE2Quaternion(self);
    VALUE arr = rb_ary_new_capa(4);
    rb_ary_store(arr, 0, DBL2NUM((double)vself->x));
    rb_ary_store(arr, 1, DBL2NUM((double)vself->y));
    rb_ary_store(arr, 2, DBL2NUM((double)vself->z));
    rb_ary_store(arr, 3, DBL2NUM((double)vself->w));
    return arr;
}

static VALUE erl_Quaternion_add(VALUE self, VALUE other)
{
    Quaternion *vself  = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    return Quaternion2VALUE(QuaternionAdd(*vself, *vother));
}

static VALUE erl_Quaternion_add_value(VALUE self, VALUE add)
{
    Quaternion *vself = VALUE2Quaternion(self);
    return Quaternion2VALUE(QuaternionAddValue(*vself, (float)NUM2DBL(add)));
}

static VALUE erl_Quaternion_add_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Quaternion_add_value(self, other);
    } else if (has_Quaternion_getters(other)) {
        return erl_Quaternion_add(self, other);
    } else {
        rb_raise(rb_eTypeError, "Quaternion can only be added by a Float or an object with Quaternion getters (x, y, z, w)");
    }
}

static VALUE erl_Quaternion_subtract(VALUE self, VALUE other)
{
    Quaternion *vself  = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    return Quaternion2VALUE(QuaternionSubtract(*vself, *vother));
}

static VALUE erl_Quaternion_subtract_value(VALUE self, VALUE sub)
{
    Quaternion *vself = VALUE2Quaternion(self);
    return Quaternion2VALUE(QuaternionSubtractValue(*vself, (float)NUM2DBL(sub)));
}

static VALUE erl_Quaternion_subtract_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Quaternion_subtract_value(self, other);
    } else if (has_Quaternion_getters(other)) {
        return erl_Quaternion_subtract(self, other);
    } else {
        rb_raise(rb_eTypeError, "Quaternion can only be subtracted by a Float or an object with Quaternion getters (x, y, z, w)");
    }
}

static VALUE erl_Quaternion_add_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Quaternion *vself  = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    *vself = QuaternionAdd(*vself, *vother);
    return self;
}

static VALUE erl_Quaternion_add_value_bang(VALUE self, VALUE add)
{
    erl_check_frozen(self);
    Quaternion *vself = VALUE2Quaternion(self);
    *vself = QuaternionAddValue(*vself, (float)NUM2DBL(add));
    return self;
}

static VALUE erl_Quaternion_subtract_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Quaternion *vself  = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    *vself = QuaternionSubtract(*vself, *vother);
    return self;
}

static VALUE erl_Quaternion_subtract_value_bang(VALUE self, VALUE sub)
{
    erl_check_frozen(self);
    Quaternion *vself = VALUE2Quaternion(self);
    *vself = QuaternionSubtractValue(*vself, (float)NUM2DBL(sub));
    return self;
}

static VALUE erl_Quaternion_scale(VALUE self, VALUE scalar)
{
    Quaternion *vself = VALUE2Quaternion(self);
    return Quaternion2VALUE(QuaternionScale(*vself, (float)NUM2DBL(scalar)));
}

static VALUE erl_Quaternion_multiply(VALUE self, VALUE other)
{
    Quaternion *vself  = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    return Quaternion2VALUE(QuaternionMultiply(*vself, *vother));
}

static VALUE erl_Quaternion_multiply_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Quaternion_scale(self, other);
    } else if (has_Quaternion_getters(other)) {
        return erl_Quaternion_multiply(self, other);
    } else {
        rb_raise(rb_eTypeError, "Quaternion can only be multiplied by a Float or an object with Quaternion getters (x, y, z, w)");
    }
}

static VALUE erl_Quaternion_length(VALUE self)
{
    Quaternion *vself = VALUE2Quaternion(self);
    float ret = QuaternionLength(*vself);
    return rb_float_new((double)ret);
}

static VALUE erl_Quaternion_invert(VALUE self)
{
    Quaternion *vself = VALUE2Quaternion(self);
    return Quaternion2VALUE(QuaternionInvert(*vself));
}

static VALUE erl_Quaternion_divide(VALUE self, VALUE other)
{
    Quaternion *vself = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    return Quaternion2VALUE(QuaternionDivide(*vself, *vother));
}

static VALUE erl_Quaternion_divide_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        double invscale = NUM2DBL(other);
        double scale = 1.0 / invscale;
        return erl_Quaternion_scale(self, rb_float_new(scale));
    } else if (has_Quaternion_getters(other)) {
        return erl_Quaternion_divide(self, other);
    } else {
        rb_raise(rb_eTypeError, "Quaternion can only be divided by a Float or an object with Quaternion getters (x, y, z, w)");
    }
}

static VALUE erl_Quaternion_scale_bang(VALUE self, VALUE scalar)
{
    erl_check_frozen(self);
    Quaternion *vself = VALUE2Quaternion(self);
    *vself = QuaternionScale(*vself, (float)NUM2DBL(scalar));
    return self;
}

static VALUE erl_Quaternion_multiply_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Quaternion *vself  = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    *vself = QuaternionMultiply(*vself, *vother);
    return self;
}

static VALUE erl_Quaternion_divide_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Quaternion *vself = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    *vself = QuaternionDivide(*vself, *vother);
    return self;
}

static VALUE erl_Quaternion_normalize(VALUE self)
{
    Quaternion *vself = VALUE2Quaternion(self);
    return Quaternion2VALUE(QuaternionNormalize(*vself));
}

static VALUE erl_Quaternion_normalize_bang(VALUE self)
{
    erl_check_frozen(self);
    Quaternion *vself = VALUE2Quaternion(self);
    Quaternion newq = QuaternionNormalize(*vself);
    *vself = newq;
    return self;
}

static VALUE erl_Quaternion_lerp(VALUE self, VALUE other, VALUE amount)
{
    Quaternion *vself = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    return Quaternion2VALUE(QuaternionLerp(*vself, *vother, (float)NUM2DBL(amount)));
}

static VALUE erl_Quaternion_nlerp(VALUE self, VALUE other, VALUE amount)
{
    Quaternion *vself = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    return Quaternion2VALUE(QuaternionNlerp(*vself, *vother, (float)NUM2DBL(amount)));
}

static VALUE erl_Quaternion_slerp(VALUE self, VALUE other, VALUE amount)
{
    Quaternion *vself = VALUE2Quaternion(self);
    Quaternion *vother = VALUE2Quaternion(other);
    return Quaternion2VALUE(QuaternionSlerp(*vself, *vother, (float)NUM2DBL(amount)));
}

static VALUE erl_Quaternion_cubic_hermite_spline(VALUE self, VALUE outTangent1, VALUE q2, VALUE inTangent2, VALUE t)
{
    Quaternion *qself = VALUE2Quaternion(self);
    Quaternion *qoutTangent1 = VALUE2Quaternion(outTangent1);
    Quaternion *qq2 = VALUE2Quaternion(q2);
    Quaternion *qinTangent2 = VALUE2Quaternion(inTangent2);
    return Quaternion2VALUE(QuaternionCubicHermiteSpline(*qself, *qoutTangent1, *qq2, *qinTangent2, (float)NUM2DBL(t)));
}


static VALUE erl_Quaternion_transform(VALUE self, VALUE mat)
{
    Matrix *m = VALUE2Matrix(mat); 
    Quaternion *qself = VALUE2Quaternion(self);
    return Quaternion2VALUE(QuaternionTransform(*qself, *m));
}

static VALUE erl_Quaternion_to_matrix(VALUE self)
{
    Quaternion *qself = VALUE2Quaternion(self);
    return Matrix2VALUE(QuaternionToMatrix(*qself));
}

static VALUE erl_Quaternion_to_euler(VALUE self)
{
    Quaternion *qself = VALUE2Quaternion(self);
    return Vector32VALUE(QuaternionToEuler(*qself));
}

static VALUE erl_Quaternion_almost_equal_qmark(VALUE self, VALUE other)
{
    Quaternion *qself = VALUE2Quaternion(self);
    Quaternion *qother = VALUE2Quaternion(other);
    if (QuaternionEquals(*qself, *qother)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Quaternion_class_identity(VALUE klass)
{
    return Quaternion2VALUE(QuaternionIdentity());
}

static VALUE erl_Quaternion_class_from_vector3_to_vector3(VALUE klass, VALUE from, VALUE to)
{
    Vector3 *vfrom = VALUE2Vector3(from);
    Vector3 *vto   = VALUE2Vector3(to);
    return Quaternion2VALUE(QuaternionFromVector3ToVector3(*vfrom, *vto));
}

static VALUE erl_Quaternion_class_from_axis_angle(VALUE klass, VALUE axis, VALUE angle)
{
    Vector3 *vaxis = VALUE2Vector3(axis);
    return Quaternion2VALUE(QuaternionFromAxisAngle(*vaxis, (float)NUM2DBL(angle)));
}

static VALUE erl_Quaternion_class_from_matrix(VALUE klass, VALUE mat)
{
    Matrix *m = VALUE2Matrix(mat);
    return Quaternion2VALUE(QuaternionFromMatrix(*m));
}

static VALUE erl_Quaternion_class_from_euler(VALUE klass, VALUE pitch, VALUE yaw, VALUE roll)
{
    return Quaternion2VALUE(QuaternionFromEuler((float)NUM2DBL(pitch), (float)NUM2DBL(yaw), (float)NUM2DBL(roll)));
}

/**********************************************************/

static VALUE erl_QuaternionAdd(VALUE self, VALUE q1, VALUE q2)
{
    Quaternion *qq1 = VALUE2Quaternion(q1);
    Quaternion *qq2 = VALUE2Quaternion(q2);
    return Quaternion2VALUE(QuaternionAdd(*qq1, *qq2));
}

static VALUE erl_QuaternionAddValue(VALUE self, VALUE q, VALUE add)
{
    Quaternion *qq = VALUE2Quaternion(q);
    return Quaternion2VALUE(QuaternionAddValue(*qq, (float)NUM2DBL(add)));
}

static VALUE erl_QuaternionSubtract(VALUE self, VALUE q1, VALUE q2)
{
    Quaternion *qq1 = VALUE2Quaternion(q1);
    Quaternion *qq2 = VALUE2Quaternion(q2);
    return Quaternion2VALUE(QuaternionSubtract(*qq1, *qq2));
}

static VALUE erl_QuaternionSubtractValue(VALUE self, VALUE q, VALUE sub)
{
    Quaternion *qq = VALUE2Quaternion(q);
    return Quaternion2VALUE(QuaternionSubtractValue(*qq, (float)NUM2DBL(sub)));
}

static VALUE erl_QuaternionIdentity(VALUE self)
{
    return Quaternion2VALUE(QuaternionIdentity());
}

static VALUE erl_QuaternionLength(VALUE self, VALUE q)
{
    Quaternion *qq = VALUE2Quaternion(q);
    return DBL2NUM((double)QuaternionLength(*qq));
}

static VALUE erl_QuaternionNormalize(VALUE self, VALUE q)
{
    Quaternion *qq = VALUE2Quaternion(q);
    return Quaternion2VALUE(QuaternionNormalize(*qq));
}

static VALUE erl_QuaternionInvert(VALUE self, VALUE q)
{
    Quaternion *qq = VALUE2Quaternion(q);
    return Quaternion2VALUE(QuaternionInvert(*qq));
}

static VALUE erl_QuaternionMultiply(VALUE self, VALUE q1, VALUE q2)
{
    Quaternion *qq1 = VALUE2Quaternion(q1);
    Quaternion *qq2 = VALUE2Quaternion(q2);
    return Quaternion2VALUE(QuaternionMultiply(*qq1, *qq2));
}

static VALUE erl_QuaternionScale(VALUE self, VALUE q, VALUE mul)
{
    Quaternion *qq = VALUE2Quaternion(q);
    return Quaternion2VALUE(QuaternionScale(*qq, (float)NUM2DBL(mul)));
}

static VALUE erl_QuaternionDivide(VALUE self, VALUE q1, VALUE q2)
{
    Quaternion *qq1 = VALUE2Quaternion(q1);
    Quaternion *qq2 = VALUE2Quaternion(q2);
    return Quaternion2VALUE(QuaternionDivide(*qq1, *qq2));
}

static VALUE erl_QuaternionLerp(VALUE self, VALUE q1, VALUE q2, VALUE amount)
{
    Quaternion *qq1 = VALUE2Quaternion(q1);
    Quaternion *qq2 = VALUE2Quaternion(q2);
    return Quaternion2VALUE(QuaternionLerp(*qq1, *qq2, (float)NUM2DBL(amount)));
}

static VALUE erl_QuaternionNlerp(VALUE self, VALUE q1, VALUE q2, VALUE amount)
{
    Quaternion *qq1 = VALUE2Quaternion(q1);
    Quaternion *qq2 = VALUE2Quaternion(q2);
    return Quaternion2VALUE(QuaternionNlerp(*qq1, *qq2, (float)NUM2DBL(amount)));
}

static VALUE erl_QuaternionSlerp(VALUE self, VALUE q1, VALUE q2, VALUE amount)
{
    Quaternion *qq1 = VALUE2Quaternion(q1);
    Quaternion *qq2 = VALUE2Quaternion(q2);
    return Quaternion2VALUE(QuaternionSlerp(*qq1, *qq2, (float)NUM2DBL(amount)));
}

static VALUE erl_QuaternionCubicHermiteSpline(VALUE self, VALUE q1, VALUE outTangent1, VALUE q2, VALUE inTangent2, VALUE t)
{
    Quaternion *qq1 = VALUE2Quaternion(q1);
    Quaternion *qoutTangent1 = VALUE2Quaternion(outTangent1);
    Quaternion *qq2 = VALUE2Quaternion(q2);
    Quaternion *qinTangent2 = VALUE2Quaternion(inTangent2);
    return Quaternion2VALUE(QuaternionCubicHermiteSpline(*qq1, *qoutTangent1, *qq2, *qinTangent2, (float)NUM2DBL(t)));
}

static VALUE erl_QuaternionFromVector3ToVector3(VALUE self, VALUE from, VALUE to)
{
    Vector3 *vfrom = VALUE2Vector3(from);
    Vector3 *vto = VALUE2Vector3(to);
    return Quaternion2VALUE(QuaternionFromVector3ToVector3(*vfrom, *vto));
}

static VALUE erl_QuaternionFromMatrix(VALUE self, VALUE mat)
{
    Matrix *mmat = VALUE2Matrix(mat);
    return Quaternion2VALUE(QuaternionFromMatrix(*mmat));
}

static VALUE erl_QuaternionToMatrix(VALUE self, VALUE q)
{
    Quaternion *qq = VALUE2Quaternion(q);
    return Matrix2VALUE(QuaternionToMatrix(*qq));
}

static VALUE erl_QuaternionFromAxisAngle(VALUE self, VALUE axis, VALUE angle)
{
    Vector3 *vaxis = VALUE2Vector3(axis);
    return Quaternion2VALUE(QuaternionFromAxisAngle(*vaxis, (float)NUM2DBL(angle)));
}

static VALUE erl_QuaternionToAxisAngle(VALUE self, VALUE q, VALUE axis, VALUE angle)
{
    Quaternion *qq = VALUE2Quaternion(q);
    Vector3 *vaxis = VALUE2Vector3(axis);
    float fangle = GET_MutableFloat(angle);
    QuaternionToAxisAngle(*qq, vaxis, &fangle);
    SET_MutableFloat(angle, fangle);
    return DBL2NUM((double)fangle);
}

static VALUE erl_QuaternionFromEuler(VALUE self, VALUE roll, VALUE yaw, VALUE pitch)
{
    return Quaternion2VALUE(QuaternionFromEuler((float)NUM2DBL(roll),
                                                (float)NUM2DBL(yaw),
                                                (float)NUM2DBL(pitch)));
}

static VALUE erl_QuaternionToEuler(VALUE self, VALUE q)
{
    Quaternion *qq = VALUE2Quaternion(q);
    return Vector32VALUE(QuaternionToEuler(*qq));
}

static VALUE erl_QuaternionTransform(VALUE self, VALUE q, VALUE mat)
{
    Quaternion *qq = VALUE2Quaternion(q);
    Matrix *mmat = VALUE2Matrix(mat);
    return Quaternion2VALUE(QuaternionTransform(*qq, *mmat));
}

static VALUE erl_QuaternionEquals(VALUE self, VALUE p, VALUE q)
{
    Quaternion *qp = VALUE2Quaternion(p);
    Quaternion *qq = VALUE2Quaternion(q);
    if (QuaternionEquals(*qp, *qq)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

void Init_easy_raylib_raymath_struct_quaternion(void)
{
    erl_Quaternion_keyword_ids[0] = erl_x_id;
    erl_Quaternion_keyword_ids[1] = erl_y_id;
    erl_Quaternion_keyword_ids[2] = erl_z_id;
    erl_Quaternion_keyword_ids[3] = erl_w_id;

    CLASS_TMPL_BASIC_DEFS(Quaternion);

    rb_define_method(mRaylib_cQuaternion, "initialize", erl_Quaternion_initialize, -1);

    rb_define_method(mRaylib_cQuaternion, "x", erl_Quaternion_get_x, 0);
    rb_define_method(mRaylib_cQuaternion, "y", erl_Quaternion_get_y, 0);
    rb_define_method(mRaylib_cQuaternion, "z", erl_Quaternion_get_z, 0);
    rb_define_method(mRaylib_cQuaternion, "w", erl_Quaternion_get_w, 0);

    rb_define_method(mRaylib_cQuaternion, "x=", erl_Quaternion_set_x, 1);
    rb_define_method(mRaylib_cQuaternion, "y=", erl_Quaternion_set_y, 1);
    rb_define_method(mRaylib_cQuaternion, "z=", erl_Quaternion_set_z, 1);
    rb_define_method(mRaylib_cQuaternion, "w=", erl_Quaternion_set_w, 1);

    rb_define_method(mRaylib_cQuaternion, "to_a", erl_Quaternion_to_a, 0);
    rb_define_alias(mRaylib_cQuaternion, "to_ary", "to_a");

    rb_define_method(mRaylib_cQuaternion, "add", erl_Quaternion_add, 1);
    rb_define_method(mRaylib_cQuaternion, "add_value", erl_Quaternion_add_value, 1);
    rb_define_method(mRaylib_cQuaternion, "subtract", erl_Quaternion_subtract, 1);
    rb_define_method(mRaylib_cQuaternion, "subtract_value", erl_Quaternion_subtract_value, 1);
    rb_define_method(mRaylib_cQuaternion, "+", erl_Quaternion_add_operator, 1);
    rb_define_method(mRaylib_cQuaternion, "-", erl_Quaternion_subtract_operator, 1);

    rb_define_method(mRaylib_cQuaternion, "add!", erl_Quaternion_add_bang, 1);
    rb_define_method(mRaylib_cQuaternion, "add_value!", erl_Quaternion_add_value_bang, 1);
    rb_define_method(mRaylib_cQuaternion, "subtract!", erl_Quaternion_subtract_bang, 1);
    rb_define_method(mRaylib_cQuaternion, "subtract_value!", erl_Quaternion_subtract_value_bang, 1);

    rb_define_method(mRaylib_cQuaternion, "scale", erl_Quaternion_scale, 1);
    rb_define_method(mRaylib_cQuaternion, "multiply", erl_Quaternion_multiply, 1);
    rb_define_method(mRaylib_cQuaternion, "*", erl_Quaternion_multiply_operator, 1);

    rb_define_method(mRaylib_cQuaternion, "divide", erl_Quaternion_divide, 1);
    rb_define_method(mRaylib_cQuaternion, "/", erl_Quaternion_divide_operator, 1);

    rb_define_method(mRaylib_cQuaternion, "scale!", erl_Quaternion_scale_bang, 1);
    rb_define_method(mRaylib_cQuaternion, "multiply!", erl_Quaternion_multiply_bang, 1);
    rb_define_method(mRaylib_cQuaternion, "divide!", erl_Quaternion_divide_bang, 1);

    rb_define_method(mRaylib_cQuaternion, "length", erl_Quaternion_length, 0);
    rb_define_method(mRaylib_cQuaternion, "normalize", erl_Quaternion_normalize, 0);
    rb_define_method(mRaylib_cQuaternion, "normalize!", erl_Quaternion_normalize_bang, 0);
    rb_define_method(mRaylib_cQuaternion, "invert", erl_Quaternion_invert, 0);

    rb_define_method(mRaylib_cQuaternion, "lerp", erl_Quaternion_lerp, 2);
    rb_define_method(mRaylib_cQuaternion, "nlerp", erl_Quaternion_nlerp, 2);
    rb_define_method(mRaylib_cQuaternion, "slerp", erl_Quaternion_slerp, 2);

    rb_define_method(mRaylib_cQuaternion, "cubic_hermite_spline", erl_Quaternion_cubic_hermite_spline, 4);
    rb_define_method(mRaylib_cQuaternion, "transform", erl_Quaternion_transform, 1);

    rb_define_method(mRaylib_cQuaternion, "to_matrix", erl_Quaternion_to_matrix, 0);
    rb_define_method(mRaylib_cQuaternion, "to_euler", erl_Quaternion_to_euler, 0);

    rb_define_method(mRaylib_cQuaternion, "almost_equal?", erl_Quaternion_almost_equal_qmark, 1);
    rb_define_alias(mRaylib_cQuaternion, "==", "almost_equal?");

    rb_define_singleton_method(mRaylib_cQuaternion, "identity", erl_Quaternion_class_identity, 0);
    rb_define_singleton_method(mRaylib_cQuaternion, "from_vector3_to_vector3", erl_Quaternion_class_from_vector3_to_vector3, 2);
    rb_define_singleton_method(mRaylib_cQuaternion, "from_matrix", erl_Quaternion_class_from_matrix, 1);
    rb_define_singleton_method(mRaylib_cQuaternion, "from_axis_angle", erl_Quaternion_class_from_axis_angle, 2);
    rb_define_singleton_method(mRaylib_cQuaternion, "from_euler", erl_Quaternion_class_from_euler, 3);

    /**********************************************************/

    W(QuaternionAdd, 2);
    W(QuaternionAddValue, 2);
    W(QuaternionSubtract, 2);
    W(QuaternionSubtractValue, 2);
    W(QuaternionIdentity, 0);
    W(QuaternionLength, 1);
    W(QuaternionNormalize, 1);
    W(QuaternionInvert, 1);
    W(QuaternionMultiply, 2);
    W(QuaternionScale, 2);
    W(QuaternionDivide, 2);
    W(QuaternionLerp, 3);
    W(QuaternionNlerp, 3);
    W(QuaternionSlerp, 3);
    W(QuaternionCubicHermiteSpline, 5);
    W(QuaternionFromVector3ToVector3, 2);
    W(QuaternionFromMatrix, 1);
    W(QuaternionToMatrix, 1);
    W(QuaternionFromAxisAngle, 2);
    W(QuaternionToAxisAngle, 3);
    W(QuaternionFromEuler, 3);
    W(QuaternionToEuler, 1);
    W(QuaternionTransform, 2);
    W(QuaternionEquals, 2);
}
