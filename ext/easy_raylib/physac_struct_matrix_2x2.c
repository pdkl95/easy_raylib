#include "easy_raylib.h"

VALUE mRaylib_cMatrix2x2;

ID erl_Matrix2x2_keyword_ids[4];

static VALUE erl_Matrix2x2_set_m00(VALUE self, VALUE newvalue);
static VALUE erl_Matrix2x2_set_m01(VALUE self, VALUE newvalue);
static VALUE erl_Matrix2x2_set_m10(VALUE self, VALUE newvalue);
static VALUE erl_Matrix2x2_set_m11(VALUE self, VALUE newvalue);

class_writer_func erl_Matrix2x2_writer_func[] = {
    erl_Matrix2x2_set_m00,
    erl_Matrix2x2_set_m01,
    erl_Matrix2x2_set_m10,
    erl_Matrix2x2_set_m11
};

const rb_data_type_t erl_Matrix2x2_type = {
    .wrap_struct_name = "Matrix2x2",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY
};

const rb_data_type_t erl_Matrix2x2_wraponly_type = {
    .wrap_struct_name = "Matrix2x2WrapOnly",
    .parent = &erl_Matrix2x2_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY
};

CLASS_TMPL_BASIC_FUNCTIONS(Matrix2x2);

bool has_Matrix2x2_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_m00_id)
        && rb_respond_to(obj, erl_m01_id)
        && rb_respond_to(obj, erl_m10_id)
        && rb_respond_to(obj, erl_m11_id);
}

static VALUE erl_Matrix2x2_initialize(int argc, VALUE *argv, VALUE self)
{
    Matrix2x2 *vself = VALUE2Matrix2x2(self);

    VALUE kwargs[4];
    VALUE m00 = Qnil;
    VALUE m01 = Qnil;
    VALUE m10 = Qnil;
    VALUE m11 = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "04:", &m00, &m01, &m10, &m11, &opt);

    if ((m01 == Qnil) && (m10 == Qnil) && (m11 == Qnil)) {
        if (!NIL_P(m00)) {
            VALUE in = m00;
            if (has_Matrix2x2_getters(in)) {
                m00 = rb_funcall(in, erl_m00_id, 0);
                m01 = rb_funcall(in, erl_m01_id, 0);
                m10 = rb_funcall(in, erl_m10_id, 0);
                m11 = rb_funcall(in, erl_m11_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 4) {
                    rb_raise(rb_eArgError, "array is too short - expected 4 Numeric entries (for m00, m01, m10, m11)");
                }

                m00 = rb_ary_entry(in, 0);
                m01 = rb_ary_entry(in, 1);
                m10 = rb_ary_entry(in, 2);
                m11 = rb_ary_entry(in, 3);
            } else {
                rb_raise(rb_eTypeError, "expected a 4-element array, an object with Matrix2x2 getters (m00, m01, m10, m11) or 4 Numeric (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Matrix2x2_keyword_ids, 0, 4, kwargs);
        if (kwargs[0] != Qundef) { m00 = kwargs[0]; }
        if (kwargs[1] != Qundef) { m01 = kwargs[1]; }
        if (kwargs[2] != Qundef) { m10 = kwargs[2]; }
        if (kwargs[3] != Qundef) { m11 = kwargs[3]; }
    }

    if (m00 == Qnil) {
        vself->m00 = 0.0f;
    } else {
        vself->m00 = (float)NUM2DBL(m00);
    }

    if (m01 == Qnil) {
        vself->m01 = 0.0f;
    } else {
        vself->m01 = (float)NUM2DBL(m01);
    }

    if (m10 == Qnil) {
        vself->m10 = 0.0f;
    } else {
        vself->m10 = (float)NUM2DBL(m10);
    }

    if (m11 == Qnil) {
        vself->m11 = 0.0f;
    } else {
        vself->m11 = (float)NUM2DBL(m11);
    }

    return self;
}

static VALUE erl_Matrix2x2_get_m00(VALUE self)
{
    Matrix2x2 *m = VALUE2Matrix2x2(self);
    return DBL2NUM((double)m->m00);
}

static VALUE erl_Matrix2x2_get_m01(VALUE self)
{
    Matrix2x2 *m = VALUE2Matrix2x2(self);
    return DBL2NUM((double)m->m01);
}

static VALUE erl_Matrix2x2_get_m10(VALUE self)
{
    Matrix2x2 *m = VALUE2Matrix2x2(self);
    return DBL2NUM((double)m->m10);
}

static VALUE erl_Matrix2x2_get_m11(VALUE self)
{
    Matrix2x2 *m = VALUE2Matrix2x2(self);
    return DBL2NUM((double)m->m11);
}

static VALUE erl_Matrix2x2_set_m00(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Matrix2x2 *m = VALUE2Matrix2x2(self);
    m->m00 = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)m->m00);
}

static VALUE erl_Matrix2x2_set_m01(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Matrix2x2 *m = VALUE2Matrix2x2(self);
    m->m01 = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)m->m01);
}

static VALUE erl_Matrix2x2_set_m10(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Matrix2x2 *m = VALUE2Matrix2x2(self);
    m->m10 = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)m->m10);
}

static VALUE erl_Matrix2x2_set_m11(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Matrix2x2 *m = VALUE2Matrix2x2(self);
    m->m11 = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)m->m11);
}

static int Matrix2x2Equals(Matrix2x2 p, Matrix2x2 q)
{
#if !defined(EPSILON)
    #define EPSILON 0.000001f
#endif

    int result =
        ((fabsf(p.m00 - q.m00)) <= (EPSILON*fmaxf(1.0f, fmaxf(fabsf(p.m00), fabsf(q.m00))))) &&
        ((fabsf(p.m01 - q.m01)) <= (EPSILON*fmaxf(1.0f, fmaxf(fabsf(p.m01), fabsf(q.m01))))) &&
        ((fabsf(p.m10 - q.m10)) <= (EPSILON*fmaxf(1.0f, fmaxf(fabsf(p.m10), fabsf(q.m10))))) &&
        ((fabsf(p.m11 - q.m11)) <= (EPSILON*fmaxf(1.0f, fmaxf(fabsf(p.m11), fabsf(q.m11)))));

    return result;
}

static VALUE erl_Matrix2x2_double_equals_operator(VALUE self, VALUE other)
{
    Matrix2x2 *mself  = VALUE2Matrix2x2(self);
    Matrix2x2 *mother = VALUE2Matrix2x2(other);
    if (Matrix2x2Equals(*mself, *mother)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

void Init_easy_raylib_physac_struct_matrix_2x2(void)
{
    erl_Matrix2x2_keyword_ids[0] = erl_m00_id;
    erl_Matrix2x2_keyword_ids[1] = erl_m01_id;
    erl_Matrix2x2_keyword_ids[2] = erl_m10_id;
    erl_Matrix2x2_keyword_ids[3] = erl_m11_id;

    CLASS_TMPL_BASIC_DEFS(Matrix2x2);

    rb_define_method(mRaylib_cMatrix2x2, "initialize", erl_Matrix2x2_initialize, -1);

    rb_define_method(mRaylib_cMatrix2x2, "m00", erl_Matrix2x2_get_m00, 0);
    rb_define_method(mRaylib_cMatrix2x2, "m01", erl_Matrix2x2_get_m01, 0);
    rb_define_method(mRaylib_cMatrix2x2, "m10", erl_Matrix2x2_get_m10, 0);
    rb_define_method(mRaylib_cMatrix2x2, "m11", erl_Matrix2x2_get_m11, 0);

    rb_define_method(mRaylib_cMatrix2x2, "m00=", erl_Matrix2x2_set_m00, 1);
    rb_define_method(mRaylib_cMatrix2x2, "m01=", erl_Matrix2x2_set_m01, 1);
    rb_define_method(mRaylib_cMatrix2x2, "m10=", erl_Matrix2x2_set_m10, 1);
    rb_define_method(mRaylib_cMatrix2x2, "m11=", erl_Matrix2x2_set_m11, 1);

    rb_define_method(mRaylib_cMatrix2x2, "==", erl_Matrix2x2_double_equals_operator, 1);
}
