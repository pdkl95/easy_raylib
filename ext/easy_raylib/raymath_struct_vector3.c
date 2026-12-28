#include "easy_raylib.h"
#include "raymath_structs.h"

#define RAYMATH_STATIC_INLINE
#include "raylib/raymath.h"

VALUE mRaylib_cVector3;

ID erl_Vector3_keyword_ids[3];

static VALUE erl_Vector3_set_x(VALUE self, VALUE newvalue);
static VALUE erl_Vector3_set_y(VALUE self, VALUE newvalue);
static VALUE erl_Vector3_set_z(VALUE self, VALUE newvalue);

class_writer_func erl_Vector3_writer_func[] = {
    erl_Vector3_set_x,
    erl_Vector3_set_y,
    erl_Vector3_set_z
};

const rb_data_type_t erl_Vector3_type = {
    .wrap_struct_name = "Vector3",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
#ifdef EMBED_RAYMATH_VECTOR3
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED | RUBY_TYPED_EMBEDDABLE
#else
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
#endif
};

const rb_data_type_t erl_Vector3_wraponly_type = {
    .wrap_struct_name = "Vector3WrapOnly",
    .parent = &erl_Vector3_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(Vector3);

bool has_Vector3_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_x_id)
        && rb_respond_to(obj, erl_y_id)
        && rb_respond_to(obj, erl_z_id);

}

static VALUE erl_Vector3_initialize(int argc, VALUE *argv, VALUE self)
{
    Vector3 *pself = VALUE2Vector3(self);

    VALUE kwargs[3];
    VALUE x = Qnil;
    VALUE y = Qnil;
    VALUE z = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &x, &y, &z, &opt);

    if ((y == Qnil) && (z == Qnil)) {
        if (!NIL_P(x)) {
            VALUE in = x;
            if (has_Vector3_getters(in)) {
                x = rb_funcall(in, erl_x_id, 0);
                y = rb_funcall(in, erl_y_id, 0);
                z = rb_funcall(in, erl_z_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 entries (x, y, z)");
                }

                x = rb_ary_entry(in, 0);
                y = rb_ary_entry(in, 1);
                z = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 3-element array, an object with Vector3 getters (x, y, z) or 3 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Vector3_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { x = kwargs[0]; }
        if (kwargs[1] != Qundef) { y = kwargs[1]; }
        if (kwargs[2] != Qundef) { z = kwargs[2]; }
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

    return self;
}

static VALUE erl_Vector3_class_zero(VALUE klass)
{
    Vector3 *vobj;
    VALUE obj = TypedData_Make_Struct(mRaylib_cVector3, Vector3, &erl_Vector3_type, vobj);
    *vobj = Vector3Zero();
    return obj;
}

static VALUE erl_Vector3_class_one(VALUE klass)
{
    Vector3 *vobj;
    VALUE obj = TypedData_Make_Struct(mRaylib_cVector3, Vector3, &erl_Vector3_type, vobj);
    *vobj = Vector3One();
    return obj;
}

static VALUE erl_Vector3_get_x(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    return DBL2NUM((double)vself->x);
}

static VALUE erl_Vector3_set_x(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector3 *vself = VALUE2Vector3(self);
    float val = (float)NUM2DBL(newvalue);
    vself->x = val;
    return DBL2NUM((double)vself->x);
}

static VALUE erl_Vector3_get_y(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    return DBL2NUM((double)vself->y);
}

static VALUE erl_Vector3_set_y(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector3 *vself = VALUE2Vector3(self);
    float val = (float)NUM2DBL(newvalue);
    vself->y = val;
    return DBL2NUM((double)vself->y);
}

static VALUE erl_Vector3_get_z(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    return DBL2NUM((double)vself->z);
}

static VALUE erl_Vector3_set_z(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector3 *vself = VALUE2Vector3(self);
    float val = (float)NUM2DBL(newvalue);
    vself->z = val;
    return DBL2NUM((double)vself->z);
}

static VALUE erl_Vector3_bracket_operator_get(VALUE self, VALUE index)
{
    Vector3 *vself = VALUE2Vector3(self);
    int i = NUM2INT(index);
    float ret;
    switch (i) {
    case 0:
        ret = vself->x;
        break;

    case 1:
        ret = vself->y;
        break;

    case 2:
        ret = vself->z;
        break;

    default:
        rb_raise(rb_eRangeError, "index %d not in 0...3", i);
    }
    return DBL2NUM((double)ret);
}

static VALUE erl_Vector3_to_a(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    VALUE arr = rb_ary_new_capa(3);
    rb_ary_store(arr, 0, DBL2NUM((double)vself->x));
    rb_ary_store(arr, 1, DBL2NUM((double)vself->y));
    rb_ary_store(arr, 2, DBL2NUM((double)vself->z));
    return arr;
}

static VALUE erl_Vector3_bracket_operator_set(VALUE self, VALUE index, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector3 *vself = VALUE2Vector3(self);
    int i = NUM2INT(index);
    float val = (float)NUM2DBL(newvalue);
    float ret;
    switch (i) {
    case 0:
        ret = vself->x = val;
        break;

    case 1:
        ret = vself->y = val;
        break;

    case 2:
        ret = vself->z = val;
        break;

    default:
        rb_raise(rb_eRangeError, "index %d not in 0...3", i);
    }
    return DBL2NUM((double)ret);
}

static VALUE erl_Vector3_add(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Add(*vself, *vother));
}

static VALUE erl_Vector3_add_value(VALUE self, VALUE add)
{
    Vector3 *vself = VALUE2Vector3(self);
    return Vector32VALUE(Vector3AddValue(*vself, (float)NUM2DBL(add)));
}

static VALUE erl_Vector3_add_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Vector3_add_value(self, other);
    } else if (has_Vector3_getters(other)) {
        return erl_Vector3_add(self, other);
    } else {
        rb_raise(rb_eTypeError, "Vector3 can only be added by a Float or an object with Vector3 getters (x, y, z)");
    }
}

static VALUE erl_Vector3_subtract(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Subtract(*vself, *vother));
}

static VALUE erl_Vector3_subtract_value(VALUE self, VALUE sub)
{
    Vector3 *vself  = VALUE2Vector3(self);
    return Vector32VALUE(Vector3SubtractValue(*vself, (float)NUM2DBL(sub)));
}

static VALUE erl_Vector3_subtract_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Vector3_subtract_value(self, other);
    } else if (has_Vector3_getters(other)) {
        return erl_Vector3_subtract(self, other);
    } else {
        rb_raise(rb_eTypeError, "Vector3 can only be subtracted by a Float or an object with Vector3 getters (x, y, z)");
    }
}

static VALUE erl_Vector3_add_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    *vself = Vector3Add(*vself, *vother);
    return self;
}

static VALUE erl_Vector3_add_value_bang(VALUE self, VALUE add)
{
    erl_check_frozen(self);
    Vector3 *vself = VALUE2Vector3(self);
    *vself = Vector3AddValue(*vself, (float)NUM2DBL(add));
    return self;
}

static VALUE erl_Vector3_subtract_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    *vself = Vector3Subtract(*vself, *vother);
    return self;
}

static VALUE erl_Vector3_subtract_value_bang(VALUE self, VALUE sub)
{
    erl_check_frozen(self);
    Vector3 *vself  = VALUE2Vector3(self);
    *vself = Vector3SubtractValue(*vself, (float)NUM2DBL(sub));
    return self;
}

static VALUE erl_Vector3_scale(VALUE self, VALUE scalar)
{
    Vector3 *vself  = VALUE2Vector3(self);
    return Vector32VALUE(Vector3Scale(*vself, (float)NUM2DBL(scalar)));
}

static VALUE erl_Vector3_multiply(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Multiply(*vself, *vother));
}

static VALUE erl_Vector3_multiply_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Vector3_scale(self, other);
    } else if (has_Vector3_getters(other)) {
        return erl_Vector3_multiply(self, other);
    } else {
        rb_raise(rb_eTypeError, "Vector3 can only be multiplied by a Float or an object with Vector3 getters (x, y, z)");
    }
}

static VALUE erl_Vector3_scale_bang(VALUE self, VALUE scalar)
{
    erl_check_frozen(self);
    Vector3 *vself  = VALUE2Vector3(self);
    *vself = Vector3Scale(*vself, (float)NUM2DBL(scalar));
    return self;
}

static VALUE erl_Vector3_multiply_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    *vself = Vector3Multiply(*vself, *vother);
    return self;
}

static VALUE erl_Vector3_perpendicular(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    return Vector32VALUE(Vector3Perpendicular(*vself));
}

static VALUE erl_Vector3_perpendicular_bang(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 newvec = Vector3Perpendicular(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_length(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    float ret = Vector3Length(*vself);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector3_length_sqr(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    float ret = Vector3LengthSqr(*vself);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector3_dot_product(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    float ret = Vector3DotProduct(*vself, *vother);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector3_cross_product(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3CrossProduct(*vself, *vother));
}

static VALUE erl_Vector3_distance(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    float ret = Vector3Distance(*vself, *vother);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector3_distance_sqr(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    float ret = Vector3DistanceSqr(*vself, *vother);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector3_angle(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    float ret = Vector3Angle(*vself, *vother);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector3_invert(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    return Vector32VALUE(Vector3Invert(*vself));
}

static VALUE erl_Vector3_negate(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    return Vector32VALUE(Vector3Negate(*vself));
}

static VALUE erl_Vector3_invert_bang(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 newvec = Vector3Invert(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_negate_bang(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 newvec = Vector3Negate(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_divide(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Divide(*vself, *vother));
}

static VALUE erl_Vector3_divide_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    *vself = Vector3Divide(*vself, *vother);
    return self;
}

static VALUE erl_Vector3_divide_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        double invscale = NUM2DBL(other);
        double scale = 1.0 / invscale;
        return erl_Vector3_scale(self, rb_float_new(scale));
    } else if (has_Vector3_getters(other)) {
        return erl_Vector3_divide(self, other);
    } else {
        rb_raise(rb_eTypeError, "Vector3 can only be divided by a Float or an object with Vector3 getters (x, y, z)");
    }
}

static VALUE erl_Vector3_normalize(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    return Vector32VALUE(Vector3Normalize(*vself));
}

static VALUE erl_Vector3_normalize_bang(VALUE self)
{
    erl_check_frozen(self);
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 newvec = Vector3Normalize(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_project(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Project(*vself, *vother));
}

static VALUE erl_Vector3_reject(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Reject(*vself, *vother));
}

static VALUE erl_Vector3_project_bang(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    Vector3 newvec = Vector3Project(*vself, *vother);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_reject_bang(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    Vector3 newvec = Vector3Reject(*vself, *vother);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_ortho_normalize_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    Vector3OrthoNormalize(vself, vother);
    return self;
}

static VALUE erl_Vector3_transform(VALUE self, VALUE mat)
{
    Vector3 *vself = VALUE2Vector3(self);
    Matrix  *m     = VALUE2Matrix(mat);
    return Vector32VALUE(Vector3Transform(*vself, *m));
}

static VALUE erl_Vector3_transform_bang(VALUE self, VALUE mat)
{
    Vector3 *vself = VALUE2Vector3(self);
    Matrix  *m     = VALUE2Matrix(mat);
    Vector3 newvec = Vector3Transform(*vself, *m);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_rotate_by_quaternion(VALUE self, VALUE quat)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Quaternion *q = VALUE2Quaternion(quat);
    return Vector32VALUE(Vector3RotateByQuaternion(*vself, *q));
}

static VALUE erl_Vector3_rotate_by_axis_angle(VALUE self, VALUE axis, VALUE angle)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 *vaxis = VALUE2Vector3(axis);
    return Vector32VALUE(Vector3RotateByAxisAngle(*vself, *vaxis, (float)NUM2DBL(angle)));
}

static VALUE erl_Vector3_rotate_by_quaternion_bang(VALUE self, VALUE quat)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Quaternion *q = VALUE2Quaternion(quat);
    Vector3 newvec = Vector3RotateByQuaternion(*vself, *q);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_rotate_by_axis_angle_bang(VALUE self, VALUE axis, VALUE angle)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 *vaxis = VALUE2Vector3(axis);
    Vector3 newvec = Vector3RotateByAxisAngle(*vself, *vaxis, (float)NUM2DBL(angle));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_move_towards(VALUE self, VALUE target, VALUE maxDistance)
{
    Vector3 *vself   = VALUE2Vector3(self);
    Vector3 *vtarget = VALUE2Vector3(target);
    return Vector32VALUE(Vector3MoveTowards(*vself, *vtarget, (float)NUM2DBL(maxDistance)));
}

static VALUE erl_Vector3_move_towards_bang(VALUE self, VALUE target, VALUE maxDistance)
{
    Vector3 *vself   = VALUE2Vector3(self);
    Vector3 *vtarget = VALUE2Vector3(target);
    Vector3 newvec = Vector3MoveTowards(*vself, *vtarget, (float)NUM2DBL(maxDistance));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_cubic_hermite(VALUE self, VALUE tangent1, VALUE v2, VALUE tangent2, VALUE amount)
{
    Vector3 *vself     = VALUE2Vector3(self);
    Vector3 *vtangent1 = VALUE2Vector3(tangent1);
    Vector3 *vv2       = VALUE2Vector3(v2);
    Vector3 *vtangent2 = VALUE2Vector3(tangent2);
    return Vector32VALUE(Vector3CubicHermite(*vself, *vtangent1, *vv2, *vtangent2, (float)NUM2DBL(amount)));
}

static VALUE erl_Vector3_cubic_hermite_bang(VALUE self, VALUE tangent1, VALUE v2, VALUE tangent2, VALUE amount)
{
    Vector3 *vself     = VALUE2Vector3(self);
    Vector3 *vtangent1 = VALUE2Vector3(tangent1);
    Vector3 *vv2       = VALUE2Vector3(v2);
    Vector3 *vtangent2 = VALUE2Vector3(tangent2);
    Vector3 newvec = Vector3CubicHermite(*vself, *vtangent1, *vv2, *vtangent2, (float)NUM2DBL(amount));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_lerp(VALUE self, VALUE other, VALUE amount)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Lerp(*vself, *vother, (float)NUM2DBL(amount)));
}

static VALUE erl_Vector3_lerp_bang(VALUE self, VALUE other, VALUE amount)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    Vector3 newvec = Vector3Lerp(*vself, *vother, (float)NUM2DBL(amount));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_reflect(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Reflect(*vself, *vother));
}

static VALUE erl_Vector3_refract(VALUE self, VALUE n, VALUE r)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 *vn    = VALUE2Vector3(n);
    return Vector32VALUE(Vector3Refract(*vself, *vn, (float)NUM2DBL(r)));
}

static VALUE erl_Vector3_reflect_bang(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    Vector3 newvec = Vector3Reflect(*vself, *vother);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_refract_bang(VALUE self, VALUE n, VALUE r)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 *vn    = VALUE2Vector3(n);
    Vector3 newvec = Vector3Refract(*vself, *vn, (float)NUM2DBL(r));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_min(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Min(*vself, *vother));
}

static VALUE erl_Vector3_max(VALUE self, VALUE other)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);
    return Vector32VALUE(Vector3Max(*vself, *vother));
}

static VALUE erl_Vector3_barycenter(VALUE self, VALUE a, VALUE b, VALUE c)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 *va    = VALUE2Vector3(a);
    Vector3 *vb    = VALUE2Vector3(b);
    Vector3 *vc    = VALUE2Vector3(c);
    return Vector32VALUE(Vector3Barycenter(*vself, *va, *vb, *vc));
}

static VALUE erl_Vector3_barycenter_bang(VALUE self, VALUE a, VALUE b, VALUE c)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 *va    = VALUE2Vector3(a);
    Vector3 *vb    = VALUE2Vector3(b);
    Vector3 *vc    = VALUE2Vector3(c);
    Vector3 newvec = Vector3Barycenter(*vself, *va, *vb, *vc);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_unproject(VALUE self, VALUE projection, VALUE view)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Matrix *mprojection = VALUE2Matrix(projection);
    Matrix *mview = VALUE2Matrix(view);
    return Vector32VALUE(Vector3Unproject(*vself, *mprojection, *mview));
}

static VALUE erl_Vector3_unproject_bang(VALUE self, VALUE projection, VALUE view)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Matrix *mprojection = VALUE2Matrix(projection);
    Matrix *mview = VALUE2Matrix(view);
    Vector3 newvec = Vector3Unproject(*vself, *mprojection, *mview);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_clamp_Vector3(VALUE self, VALUE min, VALUE max)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 *vmin  = VALUE2Vector3(min);
    Vector3 *vmax  = VALUE2Vector3(max);
    return Vector32VALUE(Vector3Clamp(*vself, *vmin, *vmax));
}

static VALUE erl_Vector3_clamp_float(VALUE self, VALUE min, VALUE max)
{
    Vector3 *vself  = VALUE2Vector3(self);
    return Vector32VALUE(Vector3ClampValue(*vself, (float)NUM2DBL(min), (float)NUM2DBL(max)));
}

static VALUE erl_Vector3_clamp(VALUE self, VALUE min, VALUE max)
{
    if ((TYPE(min) == T_FLOAT) && (TYPE(max) == T_FLOAT)) {
        return erl_Vector3_clamp_float(self, min, max);
    } else if (has_Vector3_getters(min) && has_Vector3_getters(max)) {
        return erl_Vector3_clamp_Vector3(self, min, max);
    } else {
        rb_raise(rb_eTypeError, "Vector3#clamp requires both min and max to be Float or both be an object with Vector3 getters (x, y, z)");
    }
}

static VALUE erl_Vector3_clamp_Vector3_bang(VALUE self, VALUE min, VALUE max)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 *vmin  = VALUE2Vector3(min);
    Vector3 *vmax  = VALUE2Vector3(max);
    Vector3 newvec = Vector3Clamp(*vself, *vmin, *vmax);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_clamp_float_bang(VALUE self, VALUE min, VALUE max)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 newvec = Vector3ClampValue(*vself, (float)NUM2DBL(min), (float)NUM2DBL(max));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector3_clamp_bang(VALUE self, VALUE min, VALUE max)
{
    if ((TYPE(min) == T_FLOAT) && (TYPE(max) == T_FLOAT)) {
        return erl_Vector3_clamp_float_bang(self, min, max);
    } else if (has_Vector3_getters(min) && has_Vector3_getters(max)) {
        return erl_Vector3_clamp_Vector3_bang(self, min, max);
    } else {
        rb_raise(rb_eTypeError, "Vector3#clamp! requires both min and max to be Float or both be an object with Vector3 getters (x, y, z)");
    }
}

static VALUE erl_Vector3_almost_equal_qmark(VALUE self, VALUE other)
{
    if (NIL_P(other)) {
        return Qfalse;
    }

    Vector3 *vself  = VALUE2Vector3(self);
    Vector3 *vother = VALUE2Vector3(other);

    if (Vector3Equals(*vself, *vother)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Vector3_to_color(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Color c = {
        (unsigned char)(vself->x * 255),
        (unsigned char)(vself->y * 255),
        (unsigned char)(vself->z * 255),
        255
    };
    return Color2VALUE(c);
}

static VALUE erl_Vector3_to_vec2(VALUE self)
{
    Vector3 *vself  = VALUE2Vector3(self);
    Vector2 v2 = {
        .x = vself->x,
        .y = vself->y
    };
    return Vector22VALUE(v2);
}

static VALUE erl_Vector3_sin(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 newvec = {
        .x = sinf(vself->x),
        .y = sinf(vself->y),
        .z = sinf(vself->z)
    };
    return Vector32VALUE(newvec);
}

static VALUE erl_Vector3_cos(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 newvec = {
        .x = cosf(vself->x),
        .y = cosf(vself->y),
        .z = cosf(vself->z)
    };
    return Vector32VALUE(newvec);
}

static VALUE erl_Vector3_tan(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 newvec = {
        .x = tanf(vself->x),
        .y = tanf(vself->y),
        .z = tanf(vself->z)
    };
    return Vector32VALUE(newvec);
}

static VALUE erl_Vector3_asin(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 newvec = {
        .x = asinf(vself->x),
        .y = asinf(vself->y),
        .z = asinf(vself->z)
    };
    return Vector32VALUE(newvec);
}

static VALUE erl_Vector3_acos(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 newvec = {
        .x = acosf(vself->x),
        .y = acosf(vself->y),
        .z = acosf(vself->z)
    };
    return Vector32VALUE(newvec);
}

static VALUE erl_Vector3_atan(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 newvec = {
        .x = atanf(vself->x),
        .y = atanf(vself->y),
        .z = atanf(vself->z)
    };
    return Vector32VALUE(newvec);
}

static VALUE erl_Vector3_degrees(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 newvec = {
        .x = RAD2DEG * vself->x,
        .y = RAD2DEG * vself->y,
        .z = RAD2DEG * vself->z
    };
    return Vector32VALUE(newvec);
}

static VALUE erl_Vector3_radians(VALUE self)
{
    Vector3 *vself = VALUE2Vector3(self);
    Vector3 newvec = {
        .x = DEG2RAD * vself->x,
        .y = DEG2RAD * vself->y,
        .z = DEG2RAD * vself->z
    };
    return Vector32VALUE(newvec);
}

/**********************************************************/

static VALUE erl_Vector3Zero(VALUE self)
{
    return Vector32VALUE(Vector3Zero());
}

static VALUE erl_Vector3One(VALUE self)
{
    return Vector32VALUE(Vector3One());
}

static VALUE erl_Vector3Add(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3Add(*vv1, *vv2));
}

static VALUE erl_Vector3AddValue(VALUE self, VALUE v, VALUE add)
{
    Vector3 *vv = VALUE2Vector3(v);
    return Vector32VALUE(Vector3AddValue(*vv, (float)NUM2DBL(add)));
}

static VALUE erl_Vector3Subtract(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3Subtract(*vv1, *vv2));
}

static VALUE erl_Vector3SubtractValue(VALUE self, VALUE v, VALUE sub)
{
    Vector3 *vv = VALUE2Vector3(v);
    return Vector32VALUE(Vector3SubtractValue(*vv, (float)NUM2DBL(sub)));
}

static VALUE erl_Vector3Scale(VALUE self, VALUE v, VALUE scalar)
{
    Vector3 *vv = VALUE2Vector3(v);
    return Vector32VALUE(Vector3Scale(*vv, (float)NUM2DBL(scalar)));
}

static VALUE erl_Vector3Multiply(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3Multiply(*vv1, *vv2));
}

static VALUE erl_Vector3CrossProduct(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3CrossProduct(*vv1, *vv2));
}

static VALUE erl_Vector3Perpendicular(VALUE self, VALUE v)
{
    Vector3 *vv = VALUE2Vector3(v);
    return Vector32VALUE(Vector3Perpendicular(*vv));
}

static VALUE erl_Vector3Length(VALUE self, VALUE v)
{
    Vector3 *vv = VALUE2Vector3(v);
    return DBL2NUM((double)Vector3Length(*vv));
}

static VALUE erl_Vector3LengthSqr(VALUE self, VALUE v)
{
    Vector3 *vv = VALUE2Vector3(v);
    return DBL2NUM((double)Vector3LengthSqr(*vv));
}

static VALUE erl_Vector3DotProduct(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return DBL2NUM((double)Vector3DotProduct(*vv1, *vv2));
}

static VALUE erl_Vector3Distance(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return DBL2NUM((double)Vector3Distance(*vv1, *vv2));
}

static VALUE erl_Vector3DistanceSqr(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return DBL2NUM((double)Vector3DistanceSqr(*vv1, *vv2));
}

static VALUE erl_Vector3Angle(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return DBL2NUM((double)Vector3Angle(*vv1, *vv2));
}

static VALUE erl_Vector3Negate(VALUE self, VALUE v)
{
    Vector3 *vv = VALUE2Vector3(v);
    return Vector32VALUE(Vector3Negate(*vv));
}

static VALUE erl_Vector3Divide(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3Divide(*vv1, *vv2));
}

static VALUE erl_Vector3Normalize(VALUE self, VALUE v)
{
    Vector3 *vv = VALUE2Vector3(v);
    return Vector32VALUE(Vector3Normalize(*vv));
}

static VALUE erl_Vector3Project(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3Project(*vv1, *vv2));
}

static VALUE erl_Vector3Reject(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3Reject(*vv1, *vv2));
}

static VALUE erl_Vector3OrthoNormalize(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    Vector3OrthoNormalize(vv1, vv2);
    return Qnil;
}

static VALUE erl_Vector3Transform(VALUE self, VALUE v, VALUE mat)
{
    Vector3 *vv = VALUE2Vector3(v);
    Matrix *mmat = VALUE2Matrix(mat);
    return Vector32VALUE(Vector3Transform(*vv, *mmat));
}

static VALUE erl_Vector3RotateByQuaternion(VALUE self, VALUE v, VALUE q)
{
    Vector3 *vv = VALUE2Vector3(v);
    Quaternion *qq = VALUE2Quaternion(q);
    return Vector32VALUE(Vector3RotateByQuaternion(*vv, *qq));
}

static VALUE erl_Vector3RotateByAxisAngle(VALUE self, VALUE v, VALUE axis, VALUE angle)
{
    Vector3 *vv = VALUE2Vector3(v);
    Vector3 *vaxis = VALUE2Vector3(axis);
    return Vector32VALUE(Vector3RotateByAxisAngle(*vv, *vaxis, (float)NUM2DBL(angle)));
}

static VALUE erl_Vector3MoveTowards(VALUE self, VALUE v, VALUE target, VALUE maxDistance)
{
    Vector3 *vv = VALUE2Vector3(v);
    Vector3 *vtarget = VALUE2Vector3(target);
    return Vector32VALUE(Vector3MoveTowards(*vv, *vtarget, (float)NUM2DBL(maxDistance)));
}

static VALUE erl_Vector3Lerp(VALUE self, VALUE v1, VALUE v2, VALUE amount)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3Lerp(*vv1, *vv2, (float)NUM2DBL(amount)));
}

static VALUE erl_Vector3CubicHermite(VALUE self, VALUE v1, VALUE tangent1,  VALUE v2, VALUE tangent2, VALUE amount)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vtangent1 = VALUE2Vector3(tangent1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    Vector3 *vtangent2 = VALUE2Vector3(tangent2);
    return Vector32VALUE(Vector3CubicHermite(*vv1, *vtangent1, *vv2, *vtangent2, (float)NUM2DBL(amount)));
}

static VALUE erl_Vector3Reflect(VALUE self, VALUE v, VALUE normal)
{
    Vector3 *vv = VALUE2Vector3(v);
    Vector3 *vnormal = VALUE2Vector3(normal);
    return Vector32VALUE(Vector3Reflect(*vv, *vnormal));
}

static VALUE erl_Vector3Min(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3Min(*vv1, *vv2));
}

static VALUE erl_Vector3Max(VALUE self, VALUE v1, VALUE v2)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    return Vector32VALUE(Vector3Max(*vv1, *vv2));
}

static VALUE erl_Vector3Barycenter(VALUE self, VALUE p, VALUE a, VALUE b, VALUE c)
{
    Vector3 *vp = VALUE2Vector3(p);
    Vector3 *va = VALUE2Vector3(a);
    Vector3 *vb = VALUE2Vector3(b);
    Vector3 *vc = VALUE2Vector3(c);
    return Vector32VALUE(Vector3Barycenter(*vp, *va, *vb, *vc));
}

static VALUE erl_Vector3Unproject(VALUE self, VALUE source, VALUE projection, VALUE view)
{
    Vector3 *vsource = VALUE2Vector3(source);
    Matrix *mprojection = VALUE2Matrix(projection);
    Matrix *mview = VALUE2Matrix(view);
    return Vector32VALUE(Vector3Unproject(*vsource, *mprojection, *mview));
}

static VALUE erl_Vector3ToFloatV(VALUE self, VALUE v)
{
    Vector3 *vv = VALUE2Vector3(v);
    float *f3 = Vector3ToFloat(*vv);
    float *p = ERL_MALLOC(3 * sizeof(float));
    memcpy(p, f3, 3 * sizeof(float));
    return CArray_Float_acquire(p, 3);
}

static VALUE erl_Vector3Invert(VALUE self, VALUE v)
{
    Vector3 *vv = VALUE2Vector3(v);
    return Vector32VALUE(Vector3Invert(*vv));
}

static VALUE erl_Vector3Clamp(VALUE self, VALUE v, VALUE min, VALUE max)
{
    Vector3 *vv = VALUE2Vector3(v);
    Vector3 *vmin = VALUE2Vector3(min);
    Vector3 *vmax = VALUE2Vector3(max);
    return Vector32VALUE(Vector3Clamp(*vv, *vmin, *vmax));
}

static VALUE erl_Vector3ClampValue(VALUE self, VALUE v, VALUE min, VALUE max)
{
    Vector3 *vv = VALUE2Vector3(v);
    return Vector32VALUE(Vector3ClampValue(*vv, (float)NUM2DBL(min), (float)NUM2DBL(max)));
}

static VALUE erl_Vector3Equals(VALUE self, VALUE p, VALUE q)
{
    Vector3 *vp = VALUE2Vector3(p);
    Vector3 *vq = VALUE2Vector3(q);
    if (Vector3Equals(*vp, *vq)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Vector3Refract(VALUE self, VALUE v, VALUE n, VALUE r)
{
    Vector3 *vv = VALUE2Vector3(v);
    Vector3 *vn = VALUE2Vector3(n);
    return Vector32VALUE(Vector3Refract(*vv, *vn, (float)NUM2DBL(r)));
}

void Init_easy_raylib_raymath_struct_vector3(void)
{
    erl_Vector3_keyword_ids[0] = erl_x_id;
    erl_Vector3_keyword_ids[1] = erl_y_id;
    erl_Vector3_keyword_ids[2] = erl_z_id;

    CLASS_TMPL_BASIC_DEFS(Vector3);

    rb_define_method(mRaylib_cVector3, "initialize", erl_Vector3_initialize, -1);

    rb_define_singleton_method(mRaylib_cVector3, "zero", erl_Vector3_class_zero, 0);
    rb_define_singleton_method(mRaylib_cVector3, "one", erl_Vector3_class_one, 0);

    rb_define_method(mRaylib_cVector3, "x", erl_Vector3_get_x, 0);
    rb_define_method(mRaylib_cVector3, "y", erl_Vector3_get_y, 0);
    rb_define_method(mRaylib_cVector3, "z", erl_Vector3_get_z, 0);

    rb_define_method(mRaylib_cVector3, "x=", erl_Vector3_set_x, 1);
    rb_define_method(mRaylib_cVector3, "y=", erl_Vector3_set_y, 1);
    rb_define_method(mRaylib_cVector3, "z=", erl_Vector3_set_z, 1);

    rb_define_method(mRaylib_cVector3, "[]",  erl_Vector3_bracket_operator_get, 1);
    rb_define_method(mRaylib_cVector3, "[]=", erl_Vector3_bracket_operator_set, 2);

    rb_define_method(mRaylib_cVector3, "to_a", erl_Vector3_to_a, 0);
    rb_define_alias(mRaylib_cVector3, "to_ary", "to_a");

    rb_define_method(mRaylib_cVector3, "add", erl_Vector3_add, 1);
    rb_define_method(mRaylib_cVector3, "add_value", erl_Vector3_add_value, 1);
    rb_define_method(mRaylib_cVector3, "subtract", erl_Vector3_subtract, 1);
    rb_define_method(mRaylib_cVector3, "subtract_value", erl_Vector3_subtract_value, 1);
    rb_define_method(mRaylib_cVector3, "+", erl_Vector3_add_operator, 1);
    rb_define_method(mRaylib_cVector3, "-", erl_Vector3_subtract_operator, 1);

    rb_define_method(mRaylib_cVector3, "add!", erl_Vector3_add_bang, 1);
    rb_define_method(mRaylib_cVector3, "add_value!", erl_Vector3_add_value_bang, 1);
    rb_define_method(mRaylib_cVector3, "subtract!", erl_Vector3_subtract_bang, 1);
    rb_define_method(mRaylib_cVector3, "subtract_value!", erl_Vector3_subtract_value_bang, 1);

    rb_define_method(mRaylib_cVector3, "scale", erl_Vector3_scale, 1);
    rb_define_method(mRaylib_cVector3, "multiply", erl_Vector3_multiply, 1);
    rb_define_method(mRaylib_cVector3, "*", erl_Vector3_multiply_operator, 1);

    rb_define_method(mRaylib_cVector3, "divide", erl_Vector3_divide, 1);
    rb_define_method(mRaylib_cVector3, "/", erl_Vector3_divide_operator, 1);

    rb_define_method(mRaylib_cVector3, "scale!", erl_Vector3_scale_bang, 1);
    rb_define_method(mRaylib_cVector3, "multiply!", erl_Vector3_multiply_bang, 1);
    rb_define_method(mRaylib_cVector3, "divide!", erl_Vector3_divide_bang, 1);

    rb_define_method(mRaylib_cVector3, "perpendicular", erl_Vector3_perpendicular, 0);
    rb_define_method(mRaylib_cVector3, "perpendicular!", erl_Vector3_perpendicular_bang, 0);

    rb_define_method(mRaylib_cVector3, "length", erl_Vector3_length, 0);
    rb_define_method(mRaylib_cVector3, "length_sqr", erl_Vector3_length_sqr, 0);

    rb_define_method(mRaylib_cVector3, "dot_product", erl_Vector3_dot_product, 1);
    rb_define_method(mRaylib_cVector3, "cross_product", erl_Vector3_cross_product, 1);
    rb_define_alias(mRaylib_cVector3, "dot", "dot_product");
    rb_define_alias(mRaylib_cVector3, "cross", "cross_product");

    rb_define_method(mRaylib_cVector3, "distance", erl_Vector3_distance, 1);
    rb_define_method(mRaylib_cVector3, "distance_sqr", erl_Vector3_distance_sqr, 1);

    rb_define_method(mRaylib_cVector3, "angle", erl_Vector3_angle, 1);

    rb_define_method(mRaylib_cVector3, "invert", erl_Vector3_invert, 0);
    rb_define_method(mRaylib_cVector3, "negate", erl_Vector3_negate, 0);
    rb_define_method(mRaylib_cVector3, "invert!", erl_Vector3_invert_bang, 0);
    rb_define_method(mRaylib_cVector3, "negate!", erl_Vector3_negate_bang, 0);
    rb_define_alias(mRaylib_cVector3, "-@", "negate");

    rb_define_method(mRaylib_cVector3, "normalize", erl_Vector3_normalize, 0);
    rb_define_method(mRaylib_cVector3, "normalize!", erl_Vector3_normalize_bang, 0);

    rb_define_method(mRaylib_cVector3, "project", erl_Vector3_project, 1);
    rb_define_method(mRaylib_cVector3, "reject", erl_Vector3_reject, 1);
    rb_define_method(mRaylib_cVector3, "project!", erl_Vector3_project_bang, 1);
    rb_define_method(mRaylib_cVector3, "reject!", erl_Vector3_reject_bang, 1);

    rb_define_method(mRaylib_cVector3, "ortho_normalize!", erl_Vector3_ortho_normalize_bang, 1);
    rb_define_method(mRaylib_cVector3, "transform", erl_Vector3_transform, 1);
    rb_define_method(mRaylib_cVector3, "transform!", erl_Vector3_transform_bang, 1);

    rb_define_method(mRaylib_cVector3, "rotate_by_quaternion", erl_Vector3_rotate_by_quaternion, 1);
    rb_define_method(mRaylib_cVector3, "rotate_by_axis_angle", erl_Vector3_rotate_by_axis_angle, 2);
    rb_define_method(mRaylib_cVector3, "rotate_by_quaternion!", erl_Vector3_rotate_by_quaternion_bang, 1);
    rb_define_method(mRaylib_cVector3, "rotate_by_axis_angle!", erl_Vector3_rotate_by_axis_angle_bang, 2);

    rb_define_method(mRaylib_cVector3, "move_towards", erl_Vector3_move_towards, 2);
    rb_define_method(mRaylib_cVector3, "move_towards!", erl_Vector3_move_towards_bang, 2);

    rb_define_method(mRaylib_cVector3, "cubic_hermite", erl_Vector3_cubic_hermite, 4);
    rb_define_method(mRaylib_cVector3, "cubic_hermite!", erl_Vector3_cubic_hermite_bang, 4);

    rb_define_method(mRaylib_cVector3, "lerp", erl_Vector3_lerp, 2);
    rb_define_method(mRaylib_cVector3, "lerp!", erl_Vector3_lerp_bang, 2);
    rb_define_method(mRaylib_cVector3, "reflect", erl_Vector3_reflect, 1);
    rb_define_method(mRaylib_cVector3, "refract", erl_Vector3_refract, 2);
    rb_define_method(mRaylib_cVector3, "reflect!", erl_Vector3_reflect_bang, 1);
    rb_define_method(mRaylib_cVector3, "refract!", erl_Vector3_refract_bang, 2);

    rb_define_method(mRaylib_cVector3, "min", erl_Vector3_min, 1);
    rb_define_method(mRaylib_cVector3, "max", erl_Vector3_max, 1);

    rb_define_method(mRaylib_cVector3, "barycenter", erl_Vector3_barycenter, 3);
    rb_define_method(mRaylib_cVector3, "barycenter!", erl_Vector3_barycenter_bang, 3);
    rb_define_method(mRaylib_cVector3, "unproject", erl_Vector3_unproject, 2);
    rb_define_method(mRaylib_cVector3, "unproject!", erl_Vector3_unproject_bang, 2);

    rb_define_method(mRaylib_cVector3, "clamp", erl_Vector3_clamp, 2);
    rb_define_method(mRaylib_cVector3, "clamp!", erl_Vector3_clamp_bang, 2);

    rb_define_method(mRaylib_cVector3, "almost_equal?", erl_Vector3_almost_equal_qmark, 1);
    rb_define_alias(mRaylib_cVector3, "==", "almost_equal?");

    rb_define_method(mRaylib_cVector3, "to_color", erl_Vector3_to_color, 0);
    rb_define_alias(mRaylib_cVector3, "to_rgb", "to_color");
    rb_define_method(mRaylib_cVector3, "to_vec2", erl_Vector3_to_vec2, 0);

    rb_define_method(mRaylib_cVector3, "sin", erl_Vector3_sin, 0);
    rb_define_method(mRaylib_cVector3, "cos", erl_Vector3_cos, 0);
    rb_define_method(mRaylib_cVector3, "tan", erl_Vector3_tan, 0);

    rb_define_method(mRaylib_cVector3, "asin", erl_Vector3_asin, 0);
    rb_define_method(mRaylib_cVector3, "acos", erl_Vector3_acos, 0);
    rb_define_method(mRaylib_cVector3, "atan", erl_Vector3_atan, 0);

    rb_define_method(mRaylib_cVector3, "degrees", erl_Vector3_degrees, 0);
    rb_define_method(mRaylib_cVector3, "radians", erl_Vector3_radians, 0);

    /**********************************************************/

    W(Vector3Zero, 0);
    W(Vector3One, 0);
    W(Vector3Add, 2);
    W(Vector3AddValue, 2);
    W(Vector3Subtract, 2);
    W(Vector3SubtractValue, 2);
    W(Vector3Scale, 2);
    W(Vector3Multiply, 2);
    W(Vector3CrossProduct, 2);
    W(Vector3Perpendicular, 1);
    W(Vector3Length, 1);
    W(Vector3LengthSqr, 1);
    W(Vector3DotProduct, 2);
    W(Vector3Distance, 2);
    W(Vector3DistanceSqr, 2);
    W(Vector3Angle, 2);
    W(Vector3Negate, 1);
    W(Vector3Divide, 2);
    W(Vector3Normalize, 1);
    W(Vector3Project, 2);
    W(Vector3Reject, 2);
    W(Vector3OrthoNormalize, 2);
    W(Vector3Transform, 2);
    W(Vector3RotateByQuaternion, 2);
    W(Vector3RotateByAxisAngle, 3);
    W(Vector3MoveTowards, 3);
    W(Vector3Lerp, 3);
    W(Vector3CubicHermite, 5);
    W(Vector3Reflect, 2);
    W(Vector3Min, 2);
    W(Vector3Max, 2);
    W(Vector3Barycenter, 4);
    W(Vector3Unproject, 3);
    W(Vector3ToFloatV, 1);
    rb_define_alias(mRaylib, "Vector3ToFloat", "Vector3ToFloatV");
    W(Vector3Invert, 1);
    W(Vector3Clamp, 3);
    W(Vector3ClampValue, 3);
    W(Vector3Equals, 2);
    W(Vector3Refract, 3);
}
