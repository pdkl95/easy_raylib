#include "easy_raylib.h"
#include "raymath_structs.h"

#define RAYMATH_STATIC_INLINE
#include "raylib/raymath.h"

VALUE mRaylib_cVector2;

ID erl_Vector2_keyword_ids[2];

static VALUE erl_Vector2_set_x(VALUE self, VALUE newvalue);
static VALUE erl_Vector2_set_y(VALUE self, VALUE newvalue);
static VALUE erl_Vector2_set_z(VALUE self, VALUE newvalue);

class_writer_func erl_Vector2_writer_func[] = {
    erl_Vector2_set_x,
    erl_Vector2_set_y
};

const rb_data_type_t erl_Vector2_type = {
    .wrap_struct_name = "Vector2",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
#ifdef EMBED_RAYMATH_VECTOR2
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED | RUBY_TYPED_EMBEDDABLE
#else
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
#endif
};

const rb_data_type_t erl_Vector2_wraponly_type = {
    .wrap_struct_name = "Vector2WrapOnly",
    .parent = &erl_Vector2_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(Vector2);

bool has_Vector2_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_x_id)
        && rb_respond_to(obj, erl_y_id);
}

static VALUE erl_Vector2_initialize(int argc, VALUE *argv, VALUE self)
{
    Vector2 *pself = VALUE2Vector2(self);

    VALUE kwargs[2];
    VALUE x = Qnil;
    VALUE y = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "02:", &x, &y, &opt);

    if ((y == Qnil)) {
        if (!NIL_P(x)) {
            VALUE in = x;
            if (has_Vector2_getters(in)) {
                x = rb_funcall(in, erl_x_id, 0);
                y = rb_funcall(in, erl_y_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 2) {
                    rb_raise(rb_eArgError, "array is too short - expected 2 entries (x, y)");
                }

                x = rb_ary_entry(in, 0);
                y = rb_ary_entry(in, 1);
            } else {
                rb_raise(rb_eTypeError, "expected a 2-element array, an object with Vector2 getters (x, y) or 2 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Vector2_keyword_ids, 0, 2, kwargs);
        if (kwargs[0] != Qundef) { x = kwargs[0]; }
        if (kwargs[1] != Qundef) { y = kwargs[1]; }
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

    return self;
}

static VALUE erl_Vector2_class_zero(VALUE klass)
{
    Vector2 *vobj;
    VALUE obj = TypedData_Make_Struct(mRaylib_cVector2, Vector2, &erl_Vector2_type, vobj);
    *vobj = Vector2Zero();
    return obj;
}

static VALUE erl_Vector2_class_one(VALUE klass)
{
    Vector2 *vobj;
    VALUE obj = TypedData_Make_Struct(mRaylib_cVector2, Vector2, &erl_Vector2_type, vobj);
    *vobj = Vector2One();
    return obj;
}

static VALUE erl_Vector2_get_x(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    return DBL2NUM((double)vself->x);
}

static VALUE erl_Vector2_set_x(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    vself->x = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)vself->x);
}

static VALUE erl_Vector2_get_y(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    return DBL2NUM((double)vself->y);
}

static VALUE erl_Vector2_set_y(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    vself->y = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)vself->y);
}

static VALUE erl_Vector2_bracket_operator_get(VALUE self, VALUE index)
{
    Vector2 *vself = VALUE2Vector2(self);
    int i = NUM2INT(index);
    float ret;
    switch (i) {
    case 0:
        ret = vself->x;
        break;

    case 1:
        ret = vself->y;
        break;

    default:
        rb_raise(rb_eRangeError, "index %d not in 0...2", i);
    }
    return DBL2NUM((double)ret);
}

static VALUE erl_Vector2_bracket_operator_set(VALUE self, VALUE index, VALUE newvalue)
{
    erl_check_frozen(self);
    Vector2 *vself = VALUE2Vector2(self);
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

    default:
        rb_raise(rb_eRangeError, "index %d not in 0...2", i);
    }
    return DBL2NUM((double)ret);
}

static VALUE erl_Vector2_to_a(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    VALUE arr = rb_ary_new_capa(2);
    rb_ary_store(arr, 0, DBL2NUM((double)vself->x));
    rb_ary_store(arr, 1, DBL2NUM((double)vself->y));
    return arr;
}

static VALUE erl_Vector2_add(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    return Vector22VALUE(Vector2Add(*vself, *vother));
}

static VALUE erl_Vector2_add_value(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    return Vector22VALUE(Vector2AddValue(*vself, (float)NUM2DBL(rb_Float(other))));
}

static VALUE erl_Vector2_add_operator(VALUE self, VALUE other)
{
    switch (TYPE(other)) {
    case T_FLOAT:    /* fallthrough */
    case T_FIXNUM:   /* fallthrough */
    case T_BIGNUM:   /* fallthrough */
    case T_RATIONAL:
        return erl_Vector2_add_value(self, other);
    default:
        if (has_Vector2_getters(other)) {
            return erl_Vector2_add(self, other);
        } else {
            rb_p(other);
            rb_p(rb_obj_class(other));
            rb_raise(rb_eTypeError, "Vector2 can only be added to a Float or an object with Vector2 getters (x, y)");
        }
    }
}

static VALUE erl_Vector2_subtract(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    return Vector22VALUE(Vector2Subtract(*vself, *vother));
}

static VALUE erl_Vector2_subtract_value(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    return Vector22VALUE(Vector2SubtractValue(*vself, (float)NUM2DBL(rb_Float(other))));
}

static VALUE erl_Vector2_subtract_operator(VALUE self, VALUE other)
{
    switch (TYPE(other)) {
    case T_FLOAT:    /* fallthrough */
    case T_FIXNUM:   /* fallthrough */
    case T_BIGNUM:   /* fallthrough */
    case T_RATIONAL:
        return erl_Vector2_subtract_value(self, other);
    default:
        if (has_Vector2_getters(other)) {
            return erl_Vector2_subtract(self, other);
        } else {
            rb_raise(rb_eTypeError, "Vector2 can only be subtracted from by a Float or an object with Vector2 getters (x, y)");
        }
    }
}

static VALUE erl_Vector2_add_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    *vself = Vector2Add(*vself, *vother);
    return self;
}

static VALUE erl_Vector2_add_value_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    *vself = Vector2AddValue(*vself, (float)NUM2DBL(rb_Float(other)));
    return self;
}

static VALUE erl_Vector2_subtract_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    *vself = Vector2Subtract(*vself, *vother);
    return self;
}

static VALUE erl_Vector2_subtract_value_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    *vself = Vector2SubtractValue(*vself, (float)NUM2DBL(rb_Float(other)));
    return self;
}

static VALUE erl_Vector2_length(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    float len = Vector2Length(*vself);
    return rb_float_new(len);
}

static VALUE erl_Vector2_length_sqr(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    float len_sqr = Vector2LengthSqr(*vself);
    return rb_float_new(len_sqr);
}

static VALUE erl_Vector2_dot_product(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    float ret = Vector2DotProduct(*vself, *vother);
    return rb_float_new(ret);
}

static VALUE erl_Vector2_cross_product(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    float ret = Vector2CrossProduct(*vself, *vother);
    return rb_float_new(ret);
}

static VALUE erl_Vector2_distance(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    float ret = Vector2Distance(*vself, *vother);
    return rb_float_new(ret);
}

static VALUE erl_Vector2_distance_sqr(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    float ret = Vector2DistanceSqr(*vself, *vother);
    return rb_float_new(ret);
}

static VALUE erl_Vector2_angle(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    float ret = Vector2Angle(*vself, *vother);
    return rb_float_new(ret);
}

static VALUE erl_Vector2_line_angle(VALUE self, VALUE end)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 *vend  = VALUE2Vector2(end);
    float ret = Vector2LineAngle(*vself, *vend);
    return rb_float_new(ret);
}

static VALUE erl_Vector2_scale(VALUE self, VALUE scale)
{
    Vector2 *vself  = VALUE2Vector2(self);
    return Vector22VALUE(Vector2Scale(*vself, (float)NUM2DBL(rb_Float(scale))));
}

static VALUE erl_Vector2_multiply(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    return Vector22VALUE(Vector2Multiply(*vself, *vother));
}

static VALUE erl_Vector2_multiply_operator(VALUE self, VALUE other)
{
    switch (TYPE(other)) {
    case T_FLOAT:    /* fallthrough */
    case T_FIXNUM:   /* fallthrough */
    case T_BIGNUM:   /* fallthrough */
    case T_RATIONAL:
        return erl_Vector2_scale(self, other);
    default:
        if (has_Vector2_getters(other)) {
            return erl_Vector2_multiply(self, other);
        } else {
            rb_raise(rb_eTypeError, "Vector2 can only be multiplied by a Float or an object with Vector2 getters (x, y)");
        }
    }
}

static VALUE erl_Vector2_invert(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    return Vector22VALUE(Vector2Invert(*vself));
}

static VALUE erl_Vector2_negate(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    return Vector22VALUE(Vector2Negate(*vself));
}

static VALUE erl_Vector2_invert_bang(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 newvec = Vector2Invert(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_negate_bang(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 newvec =  Vector2Negate(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_divide(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    return Vector22VALUE(Vector2Divide(*vself, *vother));
}

static VALUE erl_Vector2_divide_operator(VALUE self, VALUE other)
{ 
    switch (TYPE(other)) {
    case T_FLOAT:    /* fallthrough */
    case T_FIXNUM:   /* fallthrough */
    case T_BIGNUM:   /* fallthrough */
    case T_RATIONAL:
        double invscale = NUM2DBL(rb_Float(other));
        double scale = 1.0 / invscale;
        return erl_Vector2_scale(self, rb_float_new(scale));

    default:
        if (has_Vector2_getters(other)) {
            return erl_Vector2_divide(self, other);
        } else {
            rb_raise(rb_eTypeError, "Vector2 can only be divided by a Float or an object with Vector2 getters (x, y)");
        }
    }
}

static VALUE erl_Vector2_scale_bang(VALUE self, VALUE scale)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    *vself = Vector2Scale(*vself, (float)NUM2DBL(rb_Float(scale)));
    return self;
}

static VALUE erl_Vector2_multiply_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    *vself = Vector2Multiply(*vself, *vother);
    return self;
}

static VALUE erl_Vector2_divide_bang(VALUE self, VALUE other)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    *vself = Vector2Divide(*vself, *vother);
    return self;
}

static VALUE erl_Vector2_normalize(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    return Vector22VALUE(Vector2Normalize(*vself));
}

static VALUE erl_Vector2_normalize_bang(VALUE self)
{
    erl_check_frozen(self);
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 newvec = Vector2Normalize(*vself);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_transform(VALUE self, VALUE mat)
{
    Vector2 *vself = VALUE2Vector2(self);
    Matrix  *mmat  = VALUE2Matrix(mat);
    return Vector22VALUE(Vector2Transform(*vself, *mmat));
}

static VALUE erl_Vector2_transform_bang(VALUE self, VALUE mat)
{
    Vector2 *vself = VALUE2Vector2(self);
    Matrix  *mmat  = VALUE2Matrix(mat);
    Vector2 newvec = Vector2Transform(*vself, *mmat);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_lerp(VALUE self, VALUE other, VALUE amount)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    return Vector22VALUE(Vector2Lerp(*vself, *vother, (float)NUM2DBL(amount)));
}

static VALUE erl_Vector2_lerp_bang(VALUE self, VALUE other, VALUE amount)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    Vector2 newvec = Vector2Lerp(*vself, *vother, (float)NUM2DBL(amount));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_reflect(VALUE self, VALUE normal)
{
    Vector2 *vself   = VALUE2Vector2(self);
    Vector2 *vnormal = VALUE2Vector2(normal);
    return Vector22VALUE(Vector2Reflect(*vself, *vnormal));
}

static VALUE erl_Vector2_reflect_bang(VALUE self, VALUE normal)
{
    Vector2 *vself   = VALUE2Vector2(self);
    Vector2 *vnormal = VALUE2Vector2(normal);
    Vector2 newvec = Vector2Reflect(*vself, *vnormal);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_refract(VALUE self, VALUE n, VALUE r)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 *vn    = VALUE2Vector2(n);
    return Vector22VALUE(Vector2Refract(*vself, *vn, (float)NUM2DBL(r)));
}

static VALUE erl_Vector2_refract_bang(VALUE self, VALUE n, VALUE r)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 *vn    = VALUE2Vector2(n);
    Vector2 newvec = Vector2Refract(*vself, *vn, (float)NUM2DBL(r));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_rotate(VALUE self, VALUE angle)
{
    Vector2 *vself  = VALUE2Vector2(self);
    return Vector22VALUE(Vector2Rotate(*vself, (float)NUM2DBL(angle)));
}

static VALUE erl_Vector2_rotate_bang(VALUE self, VALUE angle)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 newvec = Vector2Rotate(*vself, (float)NUM2DBL(angle));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_rotateCW90(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 ret = { .x = vself->y, .y = -vself->x };
    return Vector22VALUE(ret);
}

static VALUE erl_Vector2_rotateCCW90(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 ret = { .x = -vself->y, .y = vself->x };
    return Vector22VALUE(ret);
}

static VALUE erl_Vector2_rotateCW90_bang(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 newvec = { .x = vself->y, .y = -vself->x };
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_rotateCCW90_bang(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 newvec = { .x = -vself->y, .y = vself->x };
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_rotate_around(VALUE self, VALUE angle, VALUE center)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vcenter  = VALUE2Vector2(center);
    Vector2 self_recentered = Vector2Subtract(*vself, *vcenter);
    Vector2 rotated = Vector2Rotate(self_recentered, (float)NUM2DBL(angle));
    Vector2 ret = Vector2Add(rotated, *vcenter);
    return Vector22VALUE(ret);
}

static VALUE erl_Vector2_rotate_around_bang(VALUE self, VALUE angle, VALUE center)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vcenter  = VALUE2Vector2(center);
    Vector2 self_recentered = Vector2Subtract(*vself, *vcenter);
    Vector2 rotated = Vector2Rotate(self_recentered, (float)NUM2DBL(angle));
    *vself = Vector2Add(rotated, *vcenter);
    return self;
}

static VALUE erl_Vector2_min(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    return Vector22VALUE(Vector2Min(*vself, *vother));
}

static VALUE erl_Vector2_max(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    return Vector22VALUE(Vector2Max(*vself, *vother));
}

static VALUE erl_Vector2_move_towards(VALUE self, VALUE target, VALUE maxDistance)
{
    Vector2 *vself   = VALUE2Vector2(self);
    Vector2 *vtarget = VALUE2Vector2(target);
    return Vector22VALUE(Vector2MoveTowards(*vself, *vtarget, (float)NUM2DBL(maxDistance)));
}

static VALUE erl_Vector2_move_towards_bang(VALUE self, VALUE target, VALUE maxDistance)
{
    Vector2 *vself   = VALUE2Vector2(self);
    Vector2 *vtarget = VALUE2Vector2(target);
    Vector2 newvec = Vector2MoveTowards(*vself, *vtarget, (float)NUM2DBL(maxDistance));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_clamp_float(VALUE self, VALUE min, VALUE max)
{
    Vector2 *vself = VALUE2Vector2(self);
    return Vector22VALUE(Vector2ClampValue(*vself, (float)NUM2DBL(min), (float)NUM2DBL(max)));
}

static VALUE erl_Vector2_clamp_Vector2(VALUE self, VALUE min, VALUE max)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 vmin = {
        .x = rb_funcall(min, erl_x_id, 0),
        .y = rb_funcall(min, erl_y_id, 0)
    };
    Vector2 vmax = {
        .x = rb_funcall(max, erl_x_id, 0),
        .y = rb_funcall(max, erl_y_id, 0)
    };
    return Vector22VALUE(Vector2Clamp(*vself, vmin, vmax));
}

static VALUE erl_Vector2_clamp(VALUE self, VALUE min, VALUE max)
{
    if ((TYPE(min) == T_FLOAT) && (TYPE(max) == T_FLOAT)) {
        return erl_Vector2_clamp_float(self, min, max);
    } else if (has_Vector2_getters(min) && has_Vector2_getters(max)) {
        return erl_Vector2_clamp_Vector2(self, min, max);
    } else {
        rb_raise(rb_eTypeError, "Vector2#clamp requires both min and max to be Float or both be an object with Vector2 getters (x, y)");
    }    
}

static VALUE erl_Vector2_clamp_float_bang(VALUE self, VALUE min, VALUE max)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 newvec = Vector2ClampValue(*vself, (float)NUM2DBL(min), (float)NUM2DBL(max));
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_clamp_Vector2_bang(VALUE self, VALUE min, VALUE max)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 vmin = {
        .x = rb_funcall(min, erl_x_id, 0),
        .y = rb_funcall(min, erl_y_id, 0)
    };
    Vector2 vmax = {
        .x = rb_funcall(max, erl_x_id, 0),
        .y = rb_funcall(max, erl_y_id, 0)
    };
    Vector2 newvec = Vector2Clamp(*vself, vmin, vmax);
    *vself = newvec;
    return self;
}

static VALUE erl_Vector2_clamp_bang(VALUE self, VALUE min, VALUE max)
{
    if ((TYPE(min) == T_FLOAT) && (TYPE(max) == T_FLOAT)) {
        return erl_Vector2_clamp_float_bang(self, min, max);
    } else if (has_Vector2_getters(min) && has_Vector2_getters(max)) {
        return erl_Vector2_clamp_Vector2_bang(self, min, max);
    } else {
        rb_raise(rb_eTypeError, "Vector2#clamp! requires both min and max to be Float or both be an object with Vector2 getters (x, y)");
    }
}

static VALUE erl_Vector2_almost_equal_qmark(VALUE self, VALUE other)
{
    if (NIL_P(other)) {
        return Qfalse;
    }

    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);

    if (Vector2Equals(*vself, *vother)) {
        return RUBY_Qtrue;
    } else {
        return RUBY_Qfalse;
    }
}

static VALUE erl_Vector2_hypot(VALUE self)
{
    Vector2 *vself  = VALUE2Vector2(self);
    double x = (double)vself->x;
    double y = (double)vself->y;
    double xx = x * x;
    double yy = y * y;
    double hy = sqrt(xx + yy);
    return DBL2NUM(hy);
}

static VALUE erl_Vector2_midpoint(VALUE self, VALUE other)
{
    Vector2 *vself  = VALUE2Vector2(self);
    Vector2 *vother = VALUE2Vector2(other);
    Vector2 mid = Vector2Scale(Vector2Add(*vself, *vother), 0.5);
    return Vector22VALUE(mid);
}

static VALUE erl_Vector2_sin(VALUE self)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 newvec = {
        .x = sinf(vself->x),
        .y = sinf(vself->y)
    };
    return Vector22VALUE(newvec);
}

static VALUE erl_Vector2_cos(VALUE self)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 newvec = {
        .x = cosf(vself->x),
        .y = cosf(vself->y)
    };
    return Vector22VALUE(newvec);
}

static VALUE erl_Vector2_tan(VALUE self)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 newvec = {
        .x = tanf(vself->x),
        .y = tanf(vself->y)
    };
    return Vector22VALUE(newvec);
}

static VALUE erl_Vector2_asin(VALUE self)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 newvec = {
        .x = asinf(vself->x),
        .y = asinf(vself->y)
    };
    return Vector22VALUE(newvec);
}

static VALUE erl_Vector2_acos(VALUE self)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 newvec = {
        .x = acosf(vself->x),
        .y = acosf(vself->y)
    };
    return Vector22VALUE(newvec);
}

static VALUE erl_Vector2_atan(VALUE self)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 newvec = {
        .x = atanf(vself->x),
        .y = atanf(vself->y)
    };
    return Vector22VALUE(newvec);
}

static VALUE erl_Vector2_degrees(VALUE self)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 newvec = {
        .x = RAD2DEG * vself->x,
        .y = RAD2DEG * vself->y
    };
    return Vector22VALUE(newvec);
}

static VALUE erl_Vector2_radians(VALUE self)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 newvec = {
        .x = DEG2RAD * vself->x,
        .y = DEG2RAD * vself->y
    };
    return Vector22VALUE(newvec);
}

static VALUE erl_Vector2_project(VALUE self, VALUE vproj)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 *vvproj = VALUE2Vector2(vproj);
    float dotprod = Vector2DotProduct(*vself, *vvproj);
    Vector2 ret = Vector2Scale(*vvproj, dotprod);
    return Vector22VALUE(ret);
}

static VALUE erl_Vector2_project_bang(VALUE self, VALUE vproj)
{
    Vector2 *vself = VALUE2Vector2(self);
    Vector2 *vvproj = VALUE2Vector2(vproj);
    float dotprod = Vector2DotProduct(*vself, *vvproj);
    Vector2 newvec = Vector2Scale(*vvproj, dotprod);
    *vself = newvec;
    return self;
}


/**********************************************/

static VALUE erl_Vector2Zero(VALUE self)
{
    return Vector22VALUE(Vector2Zero());
}

static VALUE erl_Vector2One(VALUE self)
{
    return Vector22VALUE(Vector2One());
}

static VALUE erl_Vector2Add(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return Vector22VALUE(Vector2Add(*vv1, *vv2));
}

static VALUE erl_Vector2AddValue(VALUE self, VALUE v, VALUE add)
{
    Vector2 *vv = VALUE2Vector2(v);
    return Vector22VALUE(Vector2AddValue(*vv, (float)NUM2DBL(add)));
}

static VALUE erl_Vector2Subtract(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return Vector22VALUE(Vector2Subtract(*vv1, *vv2));
}

static VALUE erl_Vector2SubtractValue(VALUE self, VALUE v, VALUE sub)
{
    Vector2 *vv = VALUE2Vector2(v);
    return Vector22VALUE(Vector2SubtractValue(*vv, (float)NUM2DBL(sub)));
}

static VALUE erl_Vector2Length(VALUE self, VALUE v)
{
    Vector2 *vv = VALUE2Vector2(v);
    return DBL2NUM((double)Vector2Length(*vv));
}

static VALUE erl_Vector2LengthSqr(VALUE self, VALUE v)
{
    Vector2 *vv = VALUE2Vector2(v);
    return DBL2NUM((double)Vector2LengthSqr(*vv));
}

static VALUE erl_Vector2DotProduct(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return DBL2NUM((double)Vector2DotProduct(*vv1, *vv2));
}

static VALUE erl_Vector2CrossProduct(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return DBL2NUM((double)Vector2CrossProduct(*vv1, *vv2));
}

static VALUE erl_Vector2Distance(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return DBL2NUM((double)Vector2Distance(*vv1, *vv2));
}

static VALUE erl_Vector2DistanceSqr(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return DBL2NUM((double)Vector2DistanceSqr(*vv1, *vv2));
}

static VALUE erl_Vector2Angle(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return DBL2NUM((double)Vector2Angle(*vv1, *vv2));
}

static VALUE erl_Vector2LineAngle(VALUE self, VALUE start, VALUE end)
{
    Vector2 *vstart = VALUE2Vector2(start);
    Vector2 *vend   = VALUE2Vector2(end);
    return DBL2NUM((double)Vector2LineAngle(*vstart, *vend));
}

static VALUE erl_Vector2Scale(VALUE self, VALUE v, VALUE scale)
{
    Vector2 *vv = VALUE2Vector2(v);
    return Vector22VALUE(Vector2Scale(*vv, (float)NUM2DBL(scale)));
}

static VALUE erl_Vector2Multiply(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return Vector22VALUE(Vector2Multiply(*vv1, *vv2));
}

static VALUE erl_Vector2Negate(VALUE self, VALUE v)
{
    Vector2 *vv = VALUE2Vector2(v);
    return Vector22VALUE(Vector2Negate(*vv));
}

static VALUE erl_Vector2Divide(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return Vector22VALUE(Vector2Divide(*vv1, *vv2));
}

static VALUE erl_Vector2Normalize(VALUE self, VALUE v)
{
    Vector2 *vv = VALUE2Vector2(v);
    return Vector22VALUE(Vector2Normalize(*vv));
}

static VALUE erl_Vector2Transform(VALUE self, VALUE v, VALUE mat)
{
    Vector2 *vv = VALUE2Vector2(v);
    Matrix *mmat = VALUE2Matrix(mat);
    return Vector22VALUE(Vector2Transform(*vv, *mmat));
}

static VALUE erl_Vector2Lerp(VALUE self, VALUE v1, VALUE v2, VALUE amount)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return Vector22VALUE(Vector2Lerp(*vv1, *vv2, (float)NUM2DBL(amount)));
}

static VALUE erl_Vector2Reflect(VALUE self, VALUE v, VALUE normal)
{
    Vector2 *vv = VALUE2Vector2(v);
    Vector2 *vnormal = VALUE2Vector2(normal);
    return Vector22VALUE(Vector2Reflect(*vv, *vnormal));
}

static VALUE erl_Vector2Min(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return Vector22VALUE(Vector2Min(*vv1, *vv2));
}

static VALUE erl_Vector2Max(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    return Vector22VALUE(Vector2Max(*vv1, *vv2));
}

static VALUE erl_Vector2Rotate(VALUE self, VALUE v, VALUE angle)
{
    Vector2 *vv = VALUE2Vector2(v);
    return Vector22VALUE(Vector2Rotate(*vv, (float)NUM2DBL(angle)));
}

static VALUE erl_Vector2MoveTowards(VALUE self, VALUE v, VALUE target, VALUE maxDistance)
{
    Vector2 *vv = VALUE2Vector2(v);
    Vector2 *vtarget = VALUE2Vector2(target);
    return Vector22VALUE(Vector2MoveTowards(*vv, *vtarget, (float)NUM2DBL(maxDistance)));
}

static VALUE erl_Vector2Invert(VALUE self, VALUE v)
{
    Vector2 *vv = VALUE2Vector2(v);
    return Vector22VALUE(Vector2Invert(*vv));
}

static VALUE erl_Vector2Clamp(VALUE self, VALUE v, VALUE min, VALUE max)
{
    Vector2 *vv = VALUE2Vector2(v);
    Vector2 *vmin = VALUE2Vector2(min);
    Vector2 *vmax = VALUE2Vector2(max);
    return Vector22VALUE(Vector2Clamp(*vv, *vmin, *vmax));
}

static VALUE erl_Vector2ClampValue(VALUE self, VALUE v, VALUE min, VALUE max)
{
    Vector2 *vv = VALUE2Vector2(v);
    return Vector22VALUE(Vector2ClampValue(*vv, (float)NUM2DBL(min), (float)NUM2DBL(max)));
}

static VALUE erl_Vector2Equals(VALUE self, VALUE p, VALUE q)
{
    Vector2 *vp = VALUE2Vector2(p);
    Vector2 *vq = VALUE2Vector2(q);
    if (Vector2Equals(*vp, *vq)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Vector2Refract(VALUE self, VALUE v, VALUE n, VALUE f)
{
    Vector2 *vv = VALUE2Vector2(v);
    Vector2 *vn = VALUE2Vector2(n);
    return Vector22VALUE(Vector2Refract(*vv, *vn, (float)NUM2DBL(f)));
}

static VALUE erl_Vector2Project(VALUE self, VALUE v1, VALUE v2)
{
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    float dotprod = Vector2DotProduct(*vv1, *vv2);
    Vector2 ret = Vector2Scale(*vv2, dotprod);
    return Vector22VALUE(ret);
}

void Init_easy_raylib_raymath_struct_vector2(void)
{
    erl_Vector2_keyword_ids[0] = erl_x_id;
    erl_Vector2_keyword_ids[1] = erl_y_id;

    CLASS_TMPL_BASIC_DEFS(Vector2);

    rb_define_method(mRaylib_cVector2, "initialize", erl_Vector2_initialize, -1);

    rb_define_singleton_method(mRaylib_cVector2, "zero", erl_Vector2_class_zero, 0);
    rb_define_singleton_method(mRaylib_cVector2, "one", erl_Vector2_class_one, 0);

    rb_define_method(mRaylib_cVector2, "x", erl_Vector2_get_x, 0);
    rb_define_method(mRaylib_cVector2, "y", erl_Vector2_get_y, 0);

    rb_define_method(mRaylib_cVector2, "x=", erl_Vector2_set_x, 1);
    rb_define_method(mRaylib_cVector2, "y=", erl_Vector2_set_y, 1);

    rb_define_method(mRaylib_cVector2, "[]",  erl_Vector2_bracket_operator_get, 1);
    rb_define_method(mRaylib_cVector2, "[]=", erl_Vector2_bracket_operator_set, 2);

    rb_define_method(mRaylib_cVector2, "to_a", erl_Vector2_to_a, 0);
    rb_define_alias(mRaylib_cVector2, "to_ary", "to_a");

    rb_define_method(mRaylib_cVector2, "add", erl_Vector2_add, 1);
    rb_define_method(mRaylib_cVector2, "add_value", erl_Vector2_add_value, 1);
    rb_define_method(mRaylib_cVector2, "+", erl_Vector2_add_operator, 1);
    rb_define_method(mRaylib_cVector2, "subtract", erl_Vector2_subtract, 1);
    rb_define_method(mRaylib_cVector2, "subtract_value", erl_Vector2_subtract_value, 1);
    rb_define_method(mRaylib_cVector2, "-", erl_Vector2_subtract_operator, 1);

    rb_define_method(mRaylib_cVector2, "add!", erl_Vector2_add_bang, 1);
    rb_define_method(mRaylib_cVector2, "add_value!", erl_Vector2_add_value_bang, 1);
    rb_define_method(mRaylib_cVector2, "subtract!", erl_Vector2_subtract_bang, 1);
    rb_define_method(mRaylib_cVector2, "subtract_value!", erl_Vector2_subtract_value_bang, 1);

    rb_define_method(mRaylib_cVector2, "length", erl_Vector2_length, 0);
    rb_define_method(mRaylib_cVector2, "length_sqr", erl_Vector2_length_sqr, 0);

    rb_define_method(mRaylib_cVector2, "dot_product", erl_Vector2_dot_product, 1);
    rb_define_method(mRaylib_cVector2, "cross_product", erl_Vector2_cross_product, 1);
    rb_define_alias(mRaylib_cVector2, "dot", "dot_product");
    rb_define_alias(mRaylib_cVector2, "cross", "cross_product");

    rb_define_method(mRaylib_cVector2, "distance", erl_Vector2_distance, 1);
    rb_define_method(mRaylib_cVector2, "distance_sqr", erl_Vector2_distance_sqr, 1);

    rb_define_method(mRaylib_cVector2, "angle", erl_Vector2_angle, 1);
    rb_define_method(mRaylib_cVector2, "line_angle", erl_Vector2_line_angle, 1);

    rb_define_method(mRaylib_cVector2, "scale", erl_Vector2_scale, 1);
    rb_define_method(mRaylib_cVector2, "multiply", erl_Vector2_multiply, 1);
    rb_define_method(mRaylib_cVector2, "*", erl_Vector2_multiply_operator, 1);

    rb_define_method(mRaylib_cVector2, "invert", erl_Vector2_invert, 0);
    rb_define_method(mRaylib_cVector2, "negate", erl_Vector2_negate, 0);
    rb_define_method(mRaylib_cVector2, "invert!", erl_Vector2_invert_bang, 0);
    rb_define_method(mRaylib_cVector2, "negate!", erl_Vector2_negate_bang, 0);
    rb_define_alias(mRaylib_cVector2, "-@", "negate");

    rb_define_method(mRaylib_cVector2, "divide", erl_Vector2_divide, 1);
    rb_define_method(mRaylib_cVector2, "/", erl_Vector2_divide_operator, 1);

    rb_define_method(mRaylib_cVector2, "scale!", erl_Vector2_scale_bang, 1);
    rb_define_method(mRaylib_cVector2, "multiply!", erl_Vector2_multiply_bang, 1);
    rb_define_method(mRaylib_cVector2, "divide!", erl_Vector2_divide_bang, 1);

    rb_define_method(mRaylib_cVector2, "normalize", erl_Vector2_normalize, 0);
    rb_define_method(mRaylib_cVector2, "normalize!", erl_Vector2_normalize_bang, 0);
    rb_define_method(mRaylib_cVector2, "transform", erl_Vector2_transform, 1);
    rb_define_method(mRaylib_cVector2, "transform!", erl_Vector2_transform_bang, 1);

    rb_define_method(mRaylib_cVector2, "lerp", erl_Vector2_lerp, 2);
    rb_define_method(mRaylib_cVector2, "reflect", erl_Vector2_reflect, 1);
    rb_define_method(mRaylib_cVector2, "refract", erl_Vector2_refract, 2);

    rb_define_method(mRaylib_cVector2, "lerp!", erl_Vector2_lerp_bang, 2);
    rb_define_method(mRaylib_cVector2, "reflect!", erl_Vector2_reflect_bang, 1);
    rb_define_method(mRaylib_cVector2, "refract!", erl_Vector2_refract_bang, 2);

    rb_define_method(mRaylib_cVector2, "rotate", erl_Vector2_rotate, 1);
    rb_define_method(mRaylib_cVector2, "rotate!", erl_Vector2_rotate_bang, 1);
    rb_define_method(mRaylib_cVector2, "rotateCW90", erl_Vector2_rotateCW90, 0);
    rb_define_method(mRaylib_cVector2, "rotateCCW90", erl_Vector2_rotateCCW90, 0);
    rb_define_method(mRaylib_cVector2, "rotateCW90!", erl_Vector2_rotateCW90_bang, 0);
    rb_define_method(mRaylib_cVector2, "rotateCCW90!", erl_Vector2_rotateCCW90_bang, 0);
    rb_define_method(mRaylib_cVector2, "rotate_around", erl_Vector2_rotate_around, 2);
    rb_define_method(mRaylib_cVector2, "rotate_around!", erl_Vector2_rotate_around_bang, 2);

    rb_define_method(mRaylib_cVector2, "min", erl_Vector2_min, 1);
    rb_define_method(mRaylib_cVector2, "max", erl_Vector2_max, 1);

    rb_define_method(mRaylib_cVector2, "move_towards", erl_Vector2_move_towards, 2);
    rb_define_method(mRaylib_cVector2, "move_towards!", erl_Vector2_move_towards_bang, 2);
    rb_define_method(mRaylib_cVector2, "clamp", erl_Vector2_clamp, 2);
    rb_define_method(mRaylib_cVector2, "clamp!", erl_Vector2_clamp_bang, 2);

    rb_define_method(mRaylib_cVector2, "almost_equal?", erl_Vector2_almost_equal_qmark, 1);
    rb_define_alias(mRaylib_cVector2, "==", "almost_equal?");

    rb_define_method(mRaylib_cVector2, "hypot", erl_Vector2_hypot, 0);
    rb_define_method(mRaylib_cVector2, "midpoint", erl_Vector2_midpoint, 1);

    rb_define_method(mRaylib_cVector2, "sin", erl_Vector2_sin, 0);
    rb_define_method(mRaylib_cVector2, "cos", erl_Vector2_cos, 0);
    rb_define_method(mRaylib_cVector2, "tan", erl_Vector2_tan, 0);

    rb_define_method(mRaylib_cVector2, "asin", erl_Vector2_asin, 0);
    rb_define_method(mRaylib_cVector2, "acos", erl_Vector2_acos, 0);
    rb_define_method(mRaylib_cVector2, "atan", erl_Vector2_atan, 0);

    rb_define_method(mRaylib_cVector2, "degrees", erl_Vector2_degrees, 0);
    rb_define_method(mRaylib_cVector2, "radians", erl_Vector2_radians, 0);

    rb_define_method(mRaylib_cVector2, "project", erl_Vector2_project, 1);
    rb_define_method(mRaylib_cVector2, "project!", erl_Vector2_project_bang, 1);

    /**********************************************/

    W(Vector2Zero, 0);
    W(Vector2One, 0);
    W(Vector2Add, 2);
    W(Vector2AddValue, 2);
    W(Vector2Subtract, 2);
    W(Vector2SubtractValue, 2);
    W(Vector2Length, 1);
    W(Vector2LengthSqr, 1);
    W(Vector2DotProduct, 2);
    W(Vector2CrossProduct, 2);
    W(Vector2Distance, 2);
    W(Vector2DistanceSqr, 2);
    W(Vector2Angle, 2);
    W(Vector2LineAngle, 2);
    W(Vector2Scale, 2);
    W(Vector2Multiply, 2);
    W(Vector2Negate, 1);
    W(Vector2Divide, 2);
    W(Vector2Normalize, 1);
    W(Vector2Transform, 2);
    W(Vector2Lerp, 3);
    W(Vector2Reflect, 2);
    W(Vector2Min, 2);
    W(Vector2Max, 2);
    W(Vector2Rotate, 2);
    W(Vector2MoveTowards, 3);
    W(Vector2Invert, 1);
    W(Vector2Clamp, 3);
    W(Vector2ClampValue, 3);
    W(Vector2Equals, 2);
    W(Vector2Refract, 3);

    W(Vector2Project, 2);
}
