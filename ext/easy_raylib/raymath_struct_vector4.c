#include "easy_raylib.h"
#include "raymath_structs.h"

#define RAYMATH_STATIC_INLINE
#include "raylib/raymath.h"

VALUE mRaylib_cVector4;

ID erl_Vector4_keyword_ids[4];

static VALUE erl_Vector4_set_x(VALUE self, VALUE newvalue);
static VALUE erl_Vector4_set_y(VALUE self, VALUE newvalue);
static VALUE erl_Vector4_set_z(VALUE self, VALUE newvalue);
static VALUE erl_Vector4_set_w(VALUE self, VALUE newvalue);

class_writer_func erl_Vector4_writer_func[] = {
    erl_Vector4_set_x,
    erl_Vector4_set_y,
    erl_Vector4_set_z,
    erl_Vector4_set_w
};

const rb_data_type_t erl_Vector4_type = {
    .wrap_struct_name = "Vector4",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
#ifdef EMBED_RAYMATH_VECTOR4
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED | RUBY_TYPED_EMBEDDABLE
#else
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
#endif
};

const rb_data_type_t erl_Vector4_wraponly_type = {
    .wrap_struct_name = "Vector4WrapOnly",
    .parent = &erl_Vector4_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(Vector4);

bool has_Vector4_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_x_id)
        && rb_respond_to(obj, erl_y_id)
        && rb_respond_to(obj, erl_z_id)
        && rb_respond_to(obj, erl_w_id);
}

static VALUE erl_Vector4_initialize(int argc, VALUE *argv, VALUE self)
{
    Vector4 *pself = VALUE2Vector4(self);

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
            if (has_Vector4_getters(in)) {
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
                rb_raise(rb_eTypeError, "expected a 4-element array, an object with Vector4 getters (x, y, z, w) or 4 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Vector4_keyword_ids, 0, 4, kwargs);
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

static VALUE erl_Vector4_class_zero(VALUE klass)
{
    Vector4 *vobj;
    VALUE obj = TypedData_Make_Struct(mRaylib_cVector4, Vector4, &erl_Vector4_type, vobj);
    *vobj = Vector4Zero();
    return obj;
}

static VALUE erl_Vector4_class_one(VALUE klass)
{
    Vector4 *vobj;
    VALUE obj = TypedData_Make_Struct(mRaylib_cVector4, Vector4, &erl_Vector4_type, vobj);
    *vobj = Vector4One();
    return obj;
}

static VALUE erl_Vector4_get_x(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    return DBL2NUM((double)vself->x);
}

static VALUE erl_Vector4_set_x(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    vself->x = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)vself->x);
}

static VALUE erl_Vector4_get_y(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    return DBL2NUM((double)vself->y);
}

static VALUE erl_Vector4_set_y(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    vself->y = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)vself->y);
}

static VALUE erl_Vector4_get_z(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    return DBL2NUM((double)vself->z);
}

static VALUE erl_Vector4_set_z(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    vself->z = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)vself->z);
}

static VALUE erl_Vector4_get_w(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    return DBL2NUM((double)vself->w);
}

static VALUE erl_Vector4_set_w(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    vself->w = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)vself->w);
}

static VALUE erl_Vector4_bracket_operator_get(VALUE self, VALUE index)
{
    Vector4 *vself = VALUE2Vector4(self);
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

    case 3:
        ret = vself->w;
        break;

    default:
        rb_raise(rb_eRangeError, "index %d not in 0...4", i);
    }
    return DBL2NUM((double)ret);
}

static VALUE erl_Vector4_bracket_operator_set(VALUE self, VALUE index, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector4 *vself = VALUE2Vector4(self);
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

    case 3:
        ret = vself->w = val;
        break;

    default:
        rb_raise(rb_eRangeError, "index %d not in 0...4", i);
    }
    return DBL2NUM((double)ret);
}

static VALUE erl_Vector4_to_a(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    VALUE arr = rb_ary_new_capa(4);
    rb_ary_store(arr, 0, DBL2NUM((double)vself->x));
    rb_ary_store(arr, 1, DBL2NUM((double)vself->y));
    rb_ary_store(arr, 2, DBL2NUM((double)vself->z));
    rb_ary_store(arr, 3, DBL2NUM((double)vself->w));
    return arr;
}

static VALUE erl_Vector4_add(VALUE self, VALUE other)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    return Vector42VALUE(Vector4Add(*vself, *vother));
}

static VALUE erl_Vector4_add_value(VALUE self, VALUE add)
{
    Vector4 *vself  = VALUE2Vector4(self);
    return Vector42VALUE(Vector4AddValue(*vself, (float)NUM2DBL(add)));
}

static VALUE erl_Vector4_add_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Vector4_add_value(self, other);
    } else if (has_Vector4_getters(other)) {
        return erl_Vector4_add(self, other);
    } else {
        rb_raise(rb_eTypeError, "Vector4 can only be added by a Float or an object with Vector4 getters (x, y, z, w)");
    }
}

static VALUE erl_Vector4_subtract(VALUE self, VALUE other)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    return Vector42VALUE(Vector4Subtract(*vself, *vother));
}

static VALUE erl_Vector4_subtract_value(VALUE self, VALUE sub)
{
    Vector4 *vself  = VALUE2Vector4(self);
    return Vector42VALUE(Vector4SubtractValue(*vself, (float)NUM2DBL(sub)));
}

static VALUE erl_Vector4_subtract_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Vector4_subtract_value(self, other);
    } else if (has_Vector4_getters(other)) {
        return erl_Vector4_subtract(self, other);
    } else {
        rb_raise(rb_eTypeError, "Vector4 can only be subtracted by a Float or an object with Vector4 getters (x, y, z, w)");
    }
}

static VALUE erl_Vector4_add_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    *vself = Vector4Add(*vself, *vother);
    return self;
}

static VALUE erl_Vector4_add_value_bang(VALUE self, VALUE add)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    *vself = Vector4AddValue(*vself, (float)NUM2DBL(add));
    return self;
}

static VALUE erl_Vector4_subtract_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    *vself = Vector4Subtract(*vself, *vother);
    return self;
}

static VALUE erl_Vector4_subtract_value_bang(VALUE self, VALUE sub)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    *vself = Vector4SubtractValue(*vself, (float)NUM2DBL(sub));
    return self;
}

static VALUE erl_Vector4_scale(VALUE self, VALUE scalar)
{
    Check_Type(scalar, T_FLOAT);
    Vector4 *vself  = VALUE2Vector4(self);
    return Vector42VALUE(Vector4Scale(*vself, (float)NUM2DBL(scalar)));
}

static VALUE erl_Vector4_multiply(VALUE self, VALUE other)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    return Vector42VALUE(Vector4Multiply(*vself, *vother));
}

static VALUE erl_Vector4_multiply_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Vector4_scale(self, other);
    } else if (has_Vector4_getters(other)) {
        return erl_Vector4_multiply(self, other);
    } else {
        rb_raise(rb_eTypeError, "Vector4 can only be multiplied by a Float or an object with Vector4 getters (x, y, z, w)");
    }
}

static VALUE erl_Vector4_scale_bang(VALUE self, VALUE scalar)
{
    Check_Type(scalar, T_FLOAT);
    Vector4 *vself  = VALUE2Vector4(self);
    *vself = Vector4Scale(*vself, (float)NUM2DBL(scalar));
    return self;
}

static VALUE erl_Vector4_multiply_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    *vself = Vector4Multiply(*vself, *vother);
    return self;
}

static VALUE erl_Vector4_length(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    float ret = Vector4Length(*vself);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector4_length_sqr(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    float ret = Vector4LengthSqr(*vself);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector4_dot_product(VALUE self, VALUE other)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    float ret = Vector4DotProduct(*vself, *vother);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector4_distance(VALUE self, VALUE other)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    float ret = Vector4Distance(*vself, *vother);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector4_distance_sqr(VALUE self, VALUE other)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    float ret = Vector4DistanceSqr(*vself, *vother);
    return rb_float_new((double)ret);
}

static VALUE erl_Vector4_invert(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    return Vector42VALUE(Vector4Invert(*vself));
}

static VALUE erl_Vector4_negate(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    return Vector42VALUE(Vector4Negate(*vself));
}

static VALUE erl_Vector4_invert_bang(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 newvec = Vector4Invert(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector4_negate_bang(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    Vector4 newvec = Vector4Negate(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector4_divide(VALUE self, VALUE other)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    return Vector42VALUE(Vector4Divide(*vself, *vother));
}

static VALUE erl_Vector4_divide_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        double invscale = NUM2DBL(other);
        double scale = 1.0 / invscale;
        return erl_Vector4_scale(self, rb_float_new(scale));
    } else if (has_Vector4_getters(other)) {
        return erl_Vector4_divide(self, other);
    } else {
        rb_raise(rb_eTypeError, "Vector4 can only be divided by a Float or an object with Vector4 getters (x, y, z, w)");
    }
}

static VALUE erl_Vector4_divide_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    *vself = Vector4Divide(*vself, *vother);
    return self;
}

static VALUE erl_Vector4_normalize(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    return Vector42VALUE(Vector4Normalize(*vself));
}

static VALUE erl_Vector4_normalize_bang(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 newvec = Vector4Normalize(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector4_move_towards(VALUE self, VALUE target, VALUE maxDistance)
{
    Vector4 *vself   = VALUE2Vector4(self);
    Vector4 *vtarget = VALUE2Vector4(target);
    return Vector42VALUE(Vector4MoveTowards(*vself, *vtarget, (float)NUM2DBL(maxDistance)));
}

static VALUE erl_Vector4_move_towards_bang(VALUE self, VALUE target, VALUE maxDistance)
{
    Vector4 *vself   = VALUE2Vector4(self);
    Vector4 *vtarget = VALUE2Vector4(target);
    Vector4 newvec = Vector4MoveTowards(*vself, *vtarget, (float)NUM2DBL(maxDistance));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector4_lerp(VALUE self, VALUE other, VALUE amount)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    return Vector42VALUE(Vector4Lerp(*vself, *vother, (float)NUM2DBL(amount)));
}

static VALUE erl_Vector4_lerp_bang(VALUE self, VALUE other, VALUE amount)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    Vector4 newvec = Vector4Lerp(*vself, *vother, (float)NUM2DBL(amount));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector4_min(VALUE self, VALUE other)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    return Vector42VALUE(Vector4Min(*vself, *vother));
}

static VALUE erl_Vector4_max(VALUE self, VALUE other)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);
    return Vector42VALUE(Vector4Max(*vself, *vother));
}

static VALUE erl_Vector4_almost_equal_qmark(VALUE self, VALUE other)
{
    if (NIL_P(other)) {
        return Qfalse;
    }

    Vector4 *vself  = VALUE2Vector4(self);
    Vector4 *vother = VALUE2Vector4(other);

    if (Vector4Equals(*vself, *vother)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Vector4_to_rgb(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Color c = {
        (unsigned char)(vself->x * 255),
        (unsigned char)(vself->y * 255),
        (unsigned char)(vself->z * 255),
        255
    };
    return Color2VALUE(c);
}

static VALUE erl_Vector4_to_color(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Color c = {
        (unsigned char)(vself->x * 255),
        (unsigned char)(vself->y * 255),
        (unsigned char)(vself->z * 255),
        (unsigned char)(vself->w * 255)
    };
    return Color2VALUE(c);
}

static VALUE erl_Vector4_to_vec2(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector2 v2 = {
        .x = vself->x,
        .y = vself->y
    };
    return Vector22VALUE(v2);
}

static VALUE erl_Vector4_to_vec3(VALUE self)
{
    Vector4 *vself  = VALUE2Vector4(self);
    Vector3 v3 = {
        .x = vself->x,
        .y = vself->y,
        .z = vself->z
   };
    return Vector32VALUE(v3);
}

static VALUE erl_Vector4_sin(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    Vector4 newvec = {
        .x = sinf(vself->x),
        .y = sinf(vself->y),
        .z = sinf(vself->z),
        .w = sinf(vself->w)
    };
    return Vector42VALUE(newvec);
}

static VALUE erl_Vector4_cos(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    Vector4 newvec = {
        .x = cosf(vself->x),
        .y = cosf(vself->y),
        .z = cosf(vself->z),
        .w = cosf(vself->w)
    };
    return Vector42VALUE(newvec);
}

static VALUE erl_Vector4_tan(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    Vector4 newvec = {
        .x = tanf(vself->x),
        .y = tanf(vself->y),
        .z = tanf(vself->z),
        .w = tanf(vself->w)
    };
    return Vector42VALUE(newvec);
}

static VALUE erl_Vector4_asin(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    Vector4 newvec = {
        .x = asinf(vself->x),
        .y = asinf(vself->y),
        .z = asinf(vself->z),
        .w = asinf(vself->w)
    };
    return Vector42VALUE(newvec);
}

static VALUE erl_Vector4_acos(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    Vector4 newvec = {
        .x = acosf(vself->x),
        .y = acosf(vself->y),
        .z = acosf(vself->z),
        .w = acosf(vself->w)
    };
    return Vector42VALUE(newvec);
}

static VALUE erl_Vector4_atan(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    Vector4 newvec = {
        .x = atanf(vself->x),
        .y = atanf(vself->y),
        .z = atanf(vself->z),
        .w = atanf(vself->w)
    };
    return Vector42VALUE(newvec);
}

static VALUE erl_Vector4_degrees(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    Vector4 newvec = {
        .x = RAD2DEG * vself->x,
        .y = RAD2DEG * vself->y,
        .z = RAD2DEG * vself->z,
        .w = RAD2DEG * vself->w
    };
    return Vector42VALUE(newvec);
}

static VALUE erl_Vector4_radians(VALUE self)
{
    Vector4 *vself = VALUE2Vector4(self);
    Vector4 newvec = {
        .x = DEG2RAD * vself->x,
        .y = DEG2RAD * vself->y,
        .z = DEG2RAD * vself->z,
        .w = DEG2RAD * vself->w
    };
    return Vector42VALUE(newvec);
}

/**********************************************************/

static VALUE erl_Vector4Zero(VALUE self)
{
    return Vector42VALUE(Vector4Zero());
}

static VALUE erl_Vector4One(VALUE self)
{
    return Vector42VALUE(Vector4One());
}

static VALUE erl_Vector4Add(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return Vector42VALUE(Vector4Add(*vv1, *vv2));
}

static VALUE erl_Vector4AddValue(VALUE self, VALUE v, VALUE add)
{
    Vector4 *vv = VALUE2Vector4(v);
    return Vector42VALUE(Vector4AddValue(*vv, (float)NUM2DBL(add)));
}

static VALUE erl_Vector4Subtract(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return Vector42VALUE(Vector4Subtract(*vv1, *vv2));
}

static VALUE erl_Vector4SubtractValue(VALUE self, VALUE v, VALUE sub)
{
    Vector4 *vv = VALUE2Vector4(v);
    return Vector42VALUE(Vector4SubtractValue(*vv, (float)NUM2DBL(sub)));
}

static VALUE erl_Vector4Length(VALUE self, VALUE v)
{
    Vector4 *vv = VALUE2Vector4(v);
    return DBL2NUM((double)Vector4Length(*vv));
}

static VALUE erl_Vector4LengthSqr(VALUE self, VALUE v)
{
    Vector4 *vv = VALUE2Vector4(v);
    return DBL2NUM((double)Vector4LengthSqr(*vv));
}

static VALUE erl_Vector4DotProduct(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return DBL2NUM((double)Vector4DotProduct(*vv1, *vv2));
}

static VALUE erl_Vector4Distance(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return DBL2NUM((double)Vector4Distance(*vv1, *vv2));
}

static VALUE erl_Vector4DistanceSqr(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return DBL2NUM((double)Vector4DistanceSqr(*vv1, *vv2));
}

static VALUE erl_Vector4Scale(VALUE self, VALUE v, VALUE scale)
{
    Vector4 *vv = VALUE2Vector4(v);
    return Vector42VALUE(Vector4Scale(*vv, (float)NUM2DBL(scale)));
}

static VALUE erl_Vector4Multiply(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return Vector42VALUE(Vector4Multiply(*vv1, *vv2));
}

static VALUE erl_Vector4Negate(VALUE self, VALUE v)
{
    Vector4 *vv = VALUE2Vector4(v);
    return Vector42VALUE(Vector4Negate(*vv));
}

static VALUE erl_Vector4Divide(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return Vector42VALUE(Vector4Divide(*vv1, *vv2));
}

static VALUE erl_Vector4Normalize(VALUE self, VALUE v)
{
    Vector4 *vv = VALUE2Vector4(v);
    return Vector42VALUE(Vector4Normalize(*vv));
}

static VALUE erl_Vector4Min(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return Vector42VALUE(Vector4Min(*vv1, *vv2));
}

static VALUE erl_Vector4Max(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return Vector42VALUE(Vector4Max(*vv1, *vv2));
}

static VALUE erl_Vector4Lerp(VALUE self, VALUE v1, VALUE v2, VALUE amount)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    return Vector42VALUE(Vector4Lerp(*vv1, *vv2, (float)NUM2DBL(amount)));
}

static VALUE erl_Vector4MoveTowards(VALUE self, VALUE v, VALUE target, VALUE maxDistance)
{
    Vector4 *vv = VALUE2Vector4(v);
    Vector4 *vtarget = VALUE2Vector4(target);
    return Vector42VALUE(Vector4MoveTowards(*vv, *vtarget, (float)NUM2DBL(maxDistance)));
}

static VALUE erl_Vector4Invert(VALUE self, VALUE v)
{
    Vector4 *vv = VALUE2Vector4(v);
    return Vector42VALUE(Vector4Invert(*vv));
}

static VALUE erl_Vector4Equals(VALUE self, VALUE v1, VALUE v2)
{
    Vector4 *vv1 = VALUE2Vector4(v1);
    Vector4 *vv2 = VALUE2Vector4(v2);
    if (Vector4Equals(*vv1, *vv2)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

void Init_easy_raylib_raymath_struct_vector4(void)
{
    erl_Vector4_keyword_ids[0] = erl_x_id;
    erl_Vector4_keyword_ids[1] = erl_y_id;
    erl_Vector4_keyword_ids[2] = erl_z_id;
    erl_Vector4_keyword_ids[3] = erl_w_id;

    CLASS_TMPL_BASIC_DEFS(Vector4);

    rb_define_method(mRaylib_cVector4, "initialize", erl_Vector4_initialize, -1);

    rb_define_singleton_method(mRaylib_cVector4, "zero", erl_Vector4_class_zero, 0);
    rb_define_singleton_method(mRaylib_cVector4, "one", erl_Vector4_class_one, 0);

    rb_define_method(mRaylib_cVector4, "x", erl_Vector4_get_x, 0);
    rb_define_method(mRaylib_cVector4, "y", erl_Vector4_get_y, 0);
    rb_define_method(mRaylib_cVector4, "z", erl_Vector4_get_z, 0);
    rb_define_method(mRaylib_cVector4, "w", erl_Vector4_get_w, 0);

    rb_define_method(mRaylib_cVector4, "x=", erl_Vector4_set_x, 1);
    rb_define_method(mRaylib_cVector4, "y=", erl_Vector4_set_y, 1);
    rb_define_method(mRaylib_cVector4, "z=", erl_Vector4_set_z, 1);
    rb_define_method(mRaylib_cVector4, "w=", erl_Vector4_set_w, 1);

    rb_define_method(mRaylib_cVector4, "[]",  erl_Vector4_bracket_operator_get, 1);
    rb_define_method(mRaylib_cVector4, "[]=", erl_Vector4_bracket_operator_set, 2);

    rb_define_method(mRaylib_cVector4, "to_a", erl_Vector4_to_a, 0);
    rb_define_alias(mRaylib_cVector4, "to_ary", "to_a");

    rb_define_method(mRaylib_cVector4, "add", erl_Vector4_add, 1);
    rb_define_method(mRaylib_cVector4, "add_value", erl_Vector4_add_value, 1);
    rb_define_method(mRaylib_cVector4, "subtract", erl_Vector4_subtract, 1);
    rb_define_method(mRaylib_cVector4, "subtract_value", erl_Vector4_subtract_value, 1);
    rb_define_method(mRaylib_cVector4, "+", erl_Vector4_add_operator, 1);
    rb_define_method(mRaylib_cVector4, "-", erl_Vector4_subtract_operator, 1);

    rb_define_method(mRaylib_cVector4, "add!", erl_Vector4_add_bang, 1);
    rb_define_method(mRaylib_cVector4, "add_value!", erl_Vector4_add_value_bang, 1);
    rb_define_method(mRaylib_cVector4, "subtract!", erl_Vector4_subtract_bang, 1);
    rb_define_method(mRaylib_cVector4, "subtract_value!", erl_Vector4_subtract_value_bang, 1);

    rb_define_method(mRaylib_cVector4, "scale", erl_Vector4_scale, 1);
    rb_define_method(mRaylib_cVector4, "multiply", erl_Vector4_multiply, 1);
    rb_define_method(mRaylib_cVector4, "*", erl_Vector4_multiply_operator, 1);

    rb_define_method(mRaylib_cVector4, "divide", erl_Vector4_divide, 1);
    rb_define_method(mRaylib_cVector4, "/", erl_Vector4_divide_operator, 1);

    rb_define_method(mRaylib_cVector4, "scale!", erl_Vector4_scale_bang, 1);
    rb_define_method(mRaylib_cVector4, "multiply!", erl_Vector4_multiply_bang, 1);
    rb_define_method(mRaylib_cVector4, "divide!", erl_Vector4_divide_bang, 1);

    rb_define_method(mRaylib_cVector4, "length", erl_Vector4_length, 0);
    rb_define_method(mRaylib_cVector4, "length_sqr", erl_Vector4_length_sqr, 0);

    rb_define_method(mRaylib_cVector4, "dot_product", erl_Vector4_dot_product, 1);
    rb_define_alias(mRaylib_cVector4, "dot", "dot_product");

    rb_define_method(mRaylib_cVector4, "distance", erl_Vector4_distance, 1);
    rb_define_method(mRaylib_cVector4, "distance_sqr", erl_Vector4_distance_sqr, 1);

    rb_define_method(mRaylib_cVector4, "invert", erl_Vector4_invert, 0);
    rb_define_method(mRaylib_cVector4, "negate", erl_Vector4_negate, 0);
    rb_define_method(mRaylib_cVector4, "invert!", erl_Vector4_invert_bang, 0);
    rb_define_method(mRaylib_cVector4, "negate!", erl_Vector4_negate_bang, 0);
    rb_define_alias(mRaylib_cVector4, "-@", "negate");

    rb_define_method(mRaylib_cVector4, "normalize", erl_Vector4_normalize, 0);
    rb_define_method(mRaylib_cVector4, "normalize!", erl_Vector4_normalize_bang, 0);

    rb_define_method(mRaylib_cVector4, "move_towards", erl_Vector4_move_towards, 2);
    rb_define_method(mRaylib_cVector4, "move_towards!", erl_Vector4_move_towards_bang, 2);
    rb_define_method(mRaylib_cVector4, "lerp", erl_Vector4_lerp, 2);
    rb_define_method(mRaylib_cVector4, "lerp!", erl_Vector4_lerp_bang, 2);

    rb_define_method(mRaylib_cVector4, "min", erl_Vector4_min, 1);
    rb_define_method(mRaylib_cVector4, "max", erl_Vector4_max, 1);

    rb_define_method(mRaylib_cVector4, "almost_equal?", erl_Vector4_almost_equal_qmark, 1);
    rb_define_alias(mRaylib_cVector4, "==", "almost_equal?");

    rb_define_method(mRaylib_cVector4, "to_rgb", erl_Vector4_to_rgb, 0);
    rb_define_method(mRaylib_cVector4, "to_color", erl_Vector4_to_color, 0);
    rb_define_alias(mRaylib_cVector4, "to_rgba", "to_color");
    rb_define_method(mRaylib_cVector4, "to_vec2", erl_Vector4_to_vec2, 0);
    rb_define_method(mRaylib_cVector4, "to_vec3", erl_Vector4_to_vec3, 0);

    rb_define_method(mRaylib_cVector4, "sin", erl_Vector4_sin, 0);
    rb_define_method(mRaylib_cVector4, "cos", erl_Vector4_cos, 0);
    rb_define_method(mRaylib_cVector4, "tan", erl_Vector4_tan, 0);

    rb_define_method(mRaylib_cVector4, "asin", erl_Vector4_asin, 0);
    rb_define_method(mRaylib_cVector4, "acos", erl_Vector4_acos, 0);
    rb_define_method(mRaylib_cVector4, "atan", erl_Vector4_atan, 0);

    rb_define_method(mRaylib_cVector4, "degrees", erl_Vector4_degrees, 0);
    rb_define_method(mRaylib_cVector4, "radians", erl_Vector4_radians, 0);

    /**********************************************************/

    W(Vector4Zero, 0);
    W(Vector4One, 0);
    W(Vector4Add, 2);
    W(Vector4AddValue, 2);
    W(Vector4Subtract, 2);
    W(Vector4SubtractValue, 2);
    W(Vector4Length, 1);
    W(Vector4LengthSqr, 1);
    W(Vector4DotProduct, 2);
    W(Vector4Distance, 2);
    W(Vector4DistanceSqr, 2);
    W(Vector4Scale, 2);
    W(Vector4Multiply, 2);
    W(Vector4Negate, 1);
    W(Vector4Divide, 2);
    W(Vector4Normalize, 1);
    W(Vector4Min, 2);
    W(Vector4Max, 2);
    W(Vector4Lerp, 3);
    W(Vector4MoveTowards, 3);
    W(Vector4Invert, 1);
    W(Vector4Equals, 2);
}
