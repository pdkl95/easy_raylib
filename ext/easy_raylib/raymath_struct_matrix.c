#include "easy_raylib.h"
#include "raymath_structs.h"

#define RAYMATH_STATIC_INLINE
#include "raylib/raymath.h"

VALUE mRaylib_cMatrix;

ID erl_Matrix_keyword_ids[16];

#define M16 m(0) m(1) m(2) m(3) m(4) m(5) m(6) m(7) m(8) m(9) m(10) m(11) m(12) m(13) m(14) m(15)

#define m(n)                                                  \
    static VALUE erl_Matrix_set_m##n(VALUE self, VALUE newvalue);
M16;
#undef m

class_writer_func erl_Matrix_writer_func[] = {
#define m(n) erl_Matrix_set_m##n,
    M16
#undef m
};

const rb_data_type_t erl_Matrix_type = {
    .wrap_struct_name = "Matrix",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_Matrix_wraponly_type = {
    .wrap_struct_name = "MatrixWrapOnly",
    .parent = &erl_Matrix_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(Matrix);

#define m(n)                                                  \
static VALUE erl_Matrix_get_m##n(VALUE self)                  \
{                                                             \
    Matrix *m;                                                \
    TypedData_Get_Struct(self, Matrix, &erl_Matrix_type, m);  \
    return DBL2NUM((double)m->m##n);                          \
}                                                             \
                                                              \
static VALUE erl_Matrix_set_m##n(VALUE self, VALUE newvalue)  \
{                                                             \
    erl_check_frozen(self);                                   \
    Matrix *m;                                                \
    TypedData_Get_Struct(self, Matrix, &erl_Matrix_type, m);  \
    float val = (float)NUM2DBL(newvalue);                     \
    m->m##n = val;                                            \
    return DBL2NUM((double)m->m##n);                          \
}
M16;
#undef m

static int find_Matrix_index(int argc, VALUE *argv)
{
    switch (argc) {
    case 1:
        Check_Type(argv[0], T_FIXNUM);
        return FIX2INT(argv[0]);

    case 2:
        Check_Type(argv[0], T_FIXNUM);
        int x = FIX2INT(argv[0]);
        int y = FIX2INT(argv[1]);
        return (4 * x) + y;

    default:
        rb_raise(rb_eTypeError, "expected 1 or 2 Fixnum indices");
    }
}

static VALUE erl_Matrix_bracket_operator_get(int argc, VALUE *argv, VALUE self)
{
    int index = find_Matrix_index(argc, argv);

    Matrix *m;
    TypedData_Get_Struct(self, Matrix, &erl_Matrix_type, m);

    float ret = 0.0f;
    switch (index) {
    case  0: ret = m->m0;  break;
    case  1: ret = m->m1;  break;
    case  2: ret = m->m2;  break;
    case  3: ret = m->m3;  break;
    case  4: ret = m->m4;  break;
    case  5: ret = m->m5;  break;
    case  6: ret = m->m6;  break;
    case  7: ret = m->m7;  break;
    case  8: ret = m->m8;  break;
    case  9: ret = m->m9;  break;
    case 10: ret = m->m10; break;
    case 11: ret = m->m11; break;
    case 12: ret = m->m12; break;
    case 13: ret = m->m13; break;
    case 14: ret = m->m14; break;
    case 15: ret = m->m15; break;
    default:
        rb_raise(rb_eArgError, "index out of range");
    }

    return INT2FIX(ret);
}

static VALUE erl_Matrix_bracket_operator_set(int argc, VALUE *argv, VALUE self)
{
    erl_check_frozen(self);

    int index = find_Matrix_index(argc - 1, argv);

    VALUE new_value = argv[argc - 1];

    float val = 0.0f;

    switch (TYPE(new_value)) {
    case T_FIXNUM:
        val = (float)FIX2INT(new_value);
        break;
    case T_FLOAT:
        val = (float)NUM2DBL(new_value);
        break;
    default:
        rb_raise(rb_eTypeError, "values assigned to Matrix elements must be Float or Fixnum");
    }

    Matrix *m;
    TypedData_Get_Struct(self, Matrix, &erl_Matrix_type, m);

    switch (index)  {
    case  0: m->m0  = val; break;
    case  1: m->m1  = val; break;
    case  2: m->m5  = val; break;
    case  3: m->m6  = val; break;
    case  4: m->m7  = val; break;
    case  5: m->m8  = val; break;
    case  6: m->m9  = val; break;
    case  7: m->m7  = val; break;
    case  8: m->m8  = val; break;
    case  9: m->m9  = val; break;
    case 10: m->m10 = val; break;
    case 11: m->m11 = val; break;
    case 12: m->m12 = val; break;
    case 13: m->m13 = val; break;
    case 14: m->m14 = val; break;
    case 15: m->m15 = val; break;
    default:
        rb_raise(rb_eArgError, "index out of range");
    }

    return DBL2NUM((double)val);
}

static VALUE erl_Matrix_double_equals_operator(VALUE self, VALUE other)
{
    Matrix *mself  = VALUE2Matrix(self);
    Matrix *mother = VALUE2Matrix(other);
    if (MatrixEquals(mself, mother)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Matrix_to_a(VALUE self)
{
    Matrix *vself  = VALUE2Matrix(self);
    VALUE arr = rb_ary_new_capa(16);
    rb_ary_store(arr,  0, DBL2NUM((double)vself->m0));
    rb_ary_store(arr,  1, DBL2NUM((double)vself->m1));
    rb_ary_store(arr,  2, DBL2NUM((double)vself->m2));
    rb_ary_store(arr,  3, DBL2NUM((double)vself->m3));

    rb_ary_store(arr,  4, DBL2NUM((double)vself->m4));
    rb_ary_store(arr,  5, DBL2NUM((double)vself->m5));
    rb_ary_store(arr,  6, DBL2NUM((double)vself->m6));
    rb_ary_store(arr,  7, DBL2NUM((double)vself->m7));

    rb_ary_store(arr,  8, DBL2NUM((double)vself->m8));
    rb_ary_store(arr,  9, DBL2NUM((double)vself->m9));
    rb_ary_store(arr, 10, DBL2NUM((double)vself->m10));
    rb_ary_store(arr, 11, DBL2NUM((double)vself->m11));

    rb_ary_store(arr, 12, DBL2NUM((double)vself->m12));
    rb_ary_store(arr, 13, DBL2NUM((double)vself->m13));
    rb_ary_store(arr, 14, DBL2NUM((double)vself->m14));
    rb_ary_store(arr, 15, DBL2NUM((double)vself->m15));
    return arr;
}

static VALUE erl_Matrix_determinant(VALUE self)
{
    Matrix *mself  = VALUE2Matrix(self);
    float ret = MatrixDeterminant(*mself);
    return rb_float_new((double)ret);
}

static VALUE erl_Matrix_trace(VALUE self)
{
    Matrix *mself  = VALUE2Matrix(self);
    float ret = MatrixTrace(*mself);
    return rb_float_new((double)ret);
}

static VALUE erl_Matrix_transpose(VALUE self)
{
    Matrix *mself  = VALUE2Matrix(self);
    return Matrix2VALUE(MatrixTranspose(*mself));
}

static VALUE erl_Matrix_invert(VALUE self)
{
    Matrix *mself  = VALUE2Matrix(self);
    return Matrix2VALUE(MatrixInvert(*mself));
}

static VALUE erl_Matrix_add(VALUE self, VALUE other)
{
    Matrix *mself  = VALUE2Matrix(self);
    Matrix *mother = VALUE2Matrix(other);
    return Matrix2VALUE(MatrixAdd(*mself, *mother));
}

static VALUE erl_Matrix_subtract(VALUE self, VALUE other)
{
    Matrix *mself  = VALUE2Matrix(self);
    Matrix *mother = VALUE2Matrix(other);
    return Matrix2VALUE(MatrixSubtract(*mself, *mother));
}

static VALUE erl_Matrix_multiply_value(VALUE self, VALUE scalar)
{
    Matrix *mself  = VALUE2Matrix(self);
    return Matrix2VALUE(MatrixMultiplyValue(*mself, (float)NUM2DBL(scalar)));
}

static VALUE erl_Matrix_multiply(VALUE self, VALUE other)
{
    Matrix *mself  = VALUE2Matrix(self);
    Matrix *mother = VALUE2Matrix(other);
    return Matrix2VALUE(MatrixMultiply(*mself, *mother));
}

static VALUE erl_Matrix_multiply_operator(VALUE self, VALUE other)
{
    if (TYPE(other) == T_FLOAT) {
        return erl_Matrix_multiply_value(self, other);
    } else {
        return erl_Matrix_multiply(self, other);
    }
}

static VALUE erl_Matrix_class_identity(VALUE klass)
{
    return Matrix2VALUE(MatrixIdentity());
}

static VALUE erl_Matrix_class_translate(VALUE klass, VALUE x, VALUE y, VALUE z)
{
    return Matrix2VALUE(MatrixTranslate((float)NUM2DBL(x), (float)NUM2DBL(y), (float)NUM2DBL(z)));
}

static VALUE erl_Matrix_class_rotate(VALUE klass, VALUE axis, VALUE angle)
{
    Vector3 *vaxis = VALUE2Vector3(axis);;
    return Matrix2VALUE(MatrixRotate(*vaxis, (float)NUM2DBL(angle)));
}

static VALUE erl_Matrix_class_rotateX(VALUE klass, VALUE angle)
{
    return Matrix2VALUE(MatrixRotateX((float)NUM2DBL(angle)));
}

static VALUE erl_Matrix_class_rotateY(VALUE klass, VALUE angle)
{
    return Matrix2VALUE(MatrixRotateY((float)NUM2DBL(angle)));
}

static VALUE erl_Matrix_class_rotateZ(VALUE klass, VALUE angle)
{
    return Matrix2VALUE(MatrixRotateZ((float)NUM2DBL(angle)));
}

static VALUE erl_Matrix_class_rotateXYZ(VALUE klass, VALUE angle)
{
    Vector3 *vangle = VALUE2Vector3(angle);;
    return Matrix2VALUE(MatrixRotateXYZ(*vangle));
}

static VALUE erl_Matrix_class_rotateZYX(VALUE klass, VALUE angle)
{
    Vector3 *vangle = VALUE2Vector3(angle);;
    return Matrix2VALUE(MatrixRotateZYX(*vangle));
}

static VALUE erl_Matrix_class_scale(VALUE klass, VALUE x, VALUE y, VALUE z)
{
    return Matrix2VALUE(MatrixScale((float)NUM2DBL(x), (float)NUM2DBL(y), (float)NUM2DBL(z)));
}

static VALUE erl_Matrix_class_frustum(VALUE klass, VALUE left, VALUE right, VALUE bottom, VALUE top, VALUE nearPlane, VALUE farPlane)
{
    return Matrix2VALUE(MatrixFrustum(NUM2DBL(left),
                                      NUM2DBL(right),
                                      NUM2DBL(bottom),
                                      NUM2DBL(top),
                                      NUM2DBL(nearPlane),
                                      NUM2DBL(farPlane)));
}

static VALUE erl_Matrix_class_ortho(VALUE klass, VALUE left, VALUE right, VALUE bottom, VALUE top, VALUE nearPlane, VALUE farPlane)
{
    return Matrix2VALUE(MatrixOrtho(NUM2DBL(left),
                                    NUM2DBL(right),
                                    NUM2DBL(bottom),
                                    NUM2DBL(top),
                                    NUM2DBL(nearPlane),
                                    NUM2DBL(farPlane)));
}

static VALUE erl_Matrix_class_perspective(VALUE klass, VALUE fovY, VALUE aspect, VALUE nearPlane, VALUE farPlane)
{
    return Matrix2VALUE(MatrixPerspective(NUM2DBL(fovY),
                                          NUM2DBL(aspect),
                                          NUM2DBL(nearPlane),
                                          NUM2DBL(farPlane)));
}

static VALUE erl_Matrix_class_look_at(VALUE klass, VALUE eye, VALUE target, VALUE up)
{
    Vector3 *veye    = VALUE2Vector3(eye);
    Vector3 *vtarget = VALUE2Vector3(target);
    Vector3 *vup     = VALUE2Vector3(up);
    return Matrix2VALUE(MatrixLookAt(*veye, *vtarget, *vup));
}

/**********************************************************/

static VALUE erl_MatrixDeterminant(VALUE self, VALUE mat)
{
    Matrix *mmat = VALUE2Matrix(mat);
    return DBL2NUM((double)MatrixDeterminant(*mmat));
}

static VALUE erl_MatrixTrace(VALUE self, VALUE mat)
{
    Matrix *mmat = VALUE2Matrix(mat);
    return DBL2NUM((double)MatrixTrace(*mmat));
}

static VALUE erl_MatrixTranspose(VALUE self, VALUE mat)
{
    Matrix *mmat = VALUE2Matrix(mat);
    return Matrix2VALUE(MatrixTranspose(*mmat));
}

static VALUE erl_MatrixInvert(VALUE self, VALUE mat)
{
    Matrix *mmat = VALUE2Matrix(mat);
    return Matrix2VALUE(MatrixInvert(*mmat));
}

static VALUE erl_MatrixIdentity(VALUE self)
{
    return Matrix2VALUE(MatrixIdentity());
}

static VALUE erl_MatrixAdd(VALUE self, VALUE left, VALUE right)
{
    Matrix *mleft = VALUE2Matrix(left);
    Matrix *mright = VALUE2Matrix(right);
    return Matrix2VALUE(MatrixAdd(*mleft, *mright));
}

static VALUE erl_MatrixSubtract(VALUE self, VALUE left, VALUE right)
{
    Matrix *mleft = VALUE2Matrix(left);
    Matrix *mright = VALUE2Matrix(right);
    return Matrix2VALUE(MatrixSubtract(*mleft, *mright));
}

static VALUE erl_MatrixMultiply(VALUE self, VALUE left, VALUE right)
{
    Matrix *mleft = VALUE2Matrix(left);
    Matrix *mright = VALUE2Matrix(right);
    return Matrix2VALUE(MatrixMultiply(*mleft, *mright));
}

static VALUE erl_MatrixMultiplyValue(VALUE self, VALUE left, VALUE value)
{
    Matrix *mleft = VALUE2Matrix(left);
    return Matrix2VALUE(MatrixMultiplyValue(*mleft, (float)NUM2DBL(value)));
}

static VALUE erl_MatrixTranslate(VALUE self, VALUE x, VALUE y, VALUE z)
{
    return Matrix2VALUE(MatrixTranslate((float)NUM2DBL(x),
                                        (float)NUM2DBL(y),
                                        (float)NUM2DBL(z)));
}

static VALUE erl_MatrixRotate(VALUE self, VALUE axis, VALUE angle)
{
    Vector3 *vaxis = VALUE2Vector3(axis);
    return Matrix2VALUE(MatrixRotate(*vaxis, (float)NUM2DBL(angle)));
}

static VALUE erl_MatrixRotateX(VALUE self, VALUE angle)
{
    return Matrix2VALUE(MatrixRotateX((float)NUM2DBL(angle)));
}

static VALUE erl_MatrixRotateY(VALUE self, VALUE angle)
{
    return Matrix2VALUE(MatrixRotateY((float)NUM2DBL(angle)));
}

static VALUE erl_MatrixRotateZ(VALUE self, VALUE angle)
{
    return Matrix2VALUE(MatrixRotateZ((float)NUM2DBL(angle)));
}

static VALUE erl_MatrixRotateXYZ(VALUE self, VALUE angle)
{
    Vector3 *vangle = VALUE2Vector3(angle);
    return Matrix2VALUE(MatrixRotateXYZ(*vangle));
}

static VALUE erl_MatrixRotateZYX(VALUE self, VALUE angle)
{
    Vector3 *vangle = VALUE2Vector3(angle);
    return Matrix2VALUE(MatrixRotateZYX(*vangle));
}

static VALUE erl_MatrixScale(VALUE self, VALUE x, VALUE y, VALUE z)
{
    return Matrix2VALUE(MatrixScale((float)NUM2DBL(x),
                                    (float)NUM2DBL(y),
                                    (float)NUM2DBL(z)));
}

static VALUE erl_MatrixFrustum(VALUE self, VALUE left, VALUE right, VALUE bottom, VALUE top, VALUE nearPlane, VALUE farPlane)
{
    return Matrix2VALUE(MatrixFrustum(NUM2DBL(left),
                                      NUM2DBL(right),
                                      NUM2DBL(bottom),
                                      NUM2DBL(top),
                                      NUM2DBL(nearPlane),
                                      NUM2DBL(farPlane)));
}

static VALUE erl_MatrixPerspective(VALUE self, VALUE fovY, VALUE aspect, VALUE nearPlane, VALUE farPlane)
{
    return Matrix2VALUE(MatrixPerspective(NUM2DBL(fovY),
                                          NUM2DBL(aspect),
                                          NUM2DBL(nearPlane),
                                          NUM2DBL(farPlane)));
}

static VALUE erl_MatrixOrtho(VALUE self, VALUE left, VALUE right, VALUE bottom, VALUE top, VALUE nearPlane, VALUE farPlane)
{
    return Matrix2VALUE(MatrixOrtho(NUM2DBL(left),
                                    NUM2DBL(right),
                                    NUM2DBL(bottom),
                                    NUM2DBL(top),
                                    NUM2DBL(nearPlane),
                                    NUM2DBL(farPlane)));
}

static VALUE erl_MatrixLookAt(VALUE self, VALUE eye, VALUE target, VALUE up)
{
    Vector3 *veye = VALUE2Vector3(eye);
    Vector3 *vtarget = VALUE2Vector3(target);
    Vector3 *vup = VALUE2Vector3(up);
    return Matrix2VALUE(MatrixLookAt(*veye, *vtarget, *vup));
}

static VALUE erl_MatrixToFloatV(VALUE self, VALUE mat)
{
    Matrix *mmat = VALUE2Matrix(mat);
    float *f16 = MatrixToFloat(*mmat);
    float *p = ERL_MALLOC(16 * sizeof(float));
    memcpy(p, f16, 16 * sizeof(float));
    return CArray_Float_acquire(p, 16);
}

static VALUE erl_MatrixCompose(VALUE self, VALUE translation, VALUE rotation, VALUE scale)
{
    Vector3 *vtranslation = VALUE2Vector3(translation);
    Quaternion *qrotation = VALUE2Quaternion(rotation);
    Vector3 *vscale = VALUE2Vector3(scale);
    return Matrix2VALUE(MatrixCompose(*vtranslation, *qrotation, *vscale));
}

static VALUE erl_MatrixDecompose(VALUE self, VALUE mat, VALUE translation, VALUE rotation, VALUE scale)
{
    Matrix *mmat = VALUE2Matrix(mat);
    Vector3 *vtranslation = VALUE2Vector3(translation);
    Quaternion *qrotation = VALUE2Quaternion(rotation);
    Vector3 *vscale = VALUE2Vector3(scale);
    MatrixDecompose(*mmat, vtranslation, qrotation, vscale);
    return Qnil;
}

int MatrixEquals(Matrix *p, Matrix *q)
{
#if !defined(EPSILON)
    #define EPSILON 0.000001f
#endif

    int result = 1;

#define m(n) \
    result = result && \
        ( (fabsf(p->m##n - q->m##n)) <= \
          (EPSILON*fmaxf(1.0f, fmaxf(fabsf(p->m##n), fabsf(q->m##n)))) );
    M16;
#undef m

    return result;
}

VALUE erl_MatrixEquals(VALUE self, VALUE p, VALUE q)
{
    Matrix *mp = VALUE2Matrix(p);
    Matrix *mq = VALUE2Matrix(q);
    if (MatrixEquals(mp, mq)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

void Init_easy_raylib_raymath_struct_matrix(void)
{
#define m(n) erl_Matrix_keyword_ids[n] = rb_intern("m" #n);
    M16;
#undef m

    CLASS_TMPL_BASIC_DEFS(Matrix);

#define m(n)                                                            \
    rb_define_method(mRaylib_cMatrix, "m" #n, erl_Matrix_get_m##n, 0); \
    rb_define_method(mRaylib_cMatrix, "m" #n "=", erl_Matrix_set_m##n, 1);
    M16;
#undef m

    rb_define_method(mRaylib_cMatrix, "[]", erl_Matrix_bracket_operator_get, -1);
    rb_define_method(mRaylib_cMatrix, "[]=", erl_Matrix_bracket_operator_set, -1);

    rb_define_method(mRaylib_cMatrix, "==", erl_Matrix_double_equals_operator, 1);

    rb_define_method(mRaylib_cMatrix, "to_a", erl_Matrix_to_a, 0);
    rb_define_alias(mRaylib_cMatrix, "to_ary", "to_a");

    rb_define_method(mRaylib_cMatrix, "determinant", erl_Matrix_determinant, 0);
    rb_define_method(mRaylib_cMatrix, "trace", erl_Matrix_trace, 0);
    rb_define_method(mRaylib_cMatrix, "transpose", erl_Matrix_transpose, 0);
    rb_define_method(mRaylib_cMatrix, "invert", erl_Matrix_invert, 0);

    rb_define_method(mRaylib_cMatrix, "add", erl_Matrix_add, 1);
    rb_define_method(mRaylib_cMatrix, "subtract", erl_Matrix_subtract, 1);
    rb_define_alias(mRaylib_cMatrix, "+", "add");
    rb_define_alias(mRaylib_cMatrix, "-", "subtract");

    rb_define_method(mRaylib_cMatrix, "multiply", erl_Matrix_multiply, 1);
    rb_define_method(mRaylib_cMatrix, "multiply_value", erl_Matrix_multiply_value, 1);
    rb_define_method(mRaylib_cMatrix, "*", erl_Matrix_multiply_operator, 1);

    rb_define_singleton_method(mRaylib_cMatrix, "identity", erl_Matrix_class_identity, 0);
    rb_define_singleton_method(mRaylib_cMatrix, "translate", erl_Matrix_class_translate, 3);
    rb_define_singleton_method(mRaylib_cMatrix, "rotate", erl_Matrix_class_rotate, 2);
    rb_define_singleton_method(mRaylib_cMatrix, "rotateX", erl_Matrix_class_rotateX, 1);
    rb_define_singleton_method(mRaylib_cMatrix, "rotateY", erl_Matrix_class_rotateY, 1);
    rb_define_singleton_method(mRaylib_cMatrix, "rotateZ", erl_Matrix_class_rotateZ, 1);
    rb_define_singleton_method(mRaylib_cMatrix, "rotateXYZ", erl_Matrix_class_rotateXYZ, 1);
    rb_define_singleton_method(mRaylib_cMatrix, "rotateZYX", erl_Matrix_class_rotateZYX, 1);
    rb_define_singleton_method(mRaylib_cMatrix, "scale", erl_Matrix_class_scale, 3);
    rb_define_singleton_method(mRaylib_cMatrix, "frustum", erl_Matrix_class_frustum, 6);
    rb_define_singleton_method(mRaylib_cMatrix, "perspective", erl_Matrix_class_perspective, 4);
    rb_define_singleton_method(mRaylib_cMatrix, "ortho", erl_Matrix_class_ortho, 6);
    rb_define_singleton_method(mRaylib_cMatrix, "look_at", erl_Matrix_class_look_at, 3);

    /**********************************************************/

    W(MatrixDeterminant, 1);
    W(MatrixTrace, 1);
    W(MatrixTranspose, 1);
    W(MatrixInvert, 1);
    W(MatrixIdentity, 0);
    W(MatrixAdd, 2);
    W(MatrixSubtract, 2);
    W(MatrixMultiply, 2);
    W(MatrixMultiplyValue, 2);
    W(MatrixTranslate, 3);
    W(MatrixRotate, 2);
    W(MatrixRotateX, 1);
    W(MatrixRotateY, 1);
    W(MatrixRotateZ, 1);
    W(MatrixRotateXYZ, 1);
    W(MatrixRotateZYX, 1);
    W(MatrixScale, 3);
    W(MatrixFrustum, 6);
    W(MatrixPerspective, 4);
    W(MatrixOrtho, 6);
    W(MatrixLookAt, 3);
    W(MatrixToFloatV, 1);
    rb_define_alias(mRaylib, "MatrixToFloat", "MatrixToFloatV");
    W(MatrixCompose, 3);
    W(MatrixDecompose, 4);
    W(MatrixEquals, 2);
}
