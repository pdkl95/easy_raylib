#include "easy_raylib.h"
#include "uniform.h"

int get_uniform_multiplier(int type)
{
    switch (type) {
    case SHADER_UNIFORM_SAMPLER2D:
        /* fallthrough */
    case SHADER_UNIFORM_FLOAT:
        /* fallthrough */
    case SHADER_UNIFORM_INT:
        /* fallthrough */
    case SHADER_UNIFORM_UINT:
        return 1;

    case SHADER_UNIFORM_VEC2:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC2:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC2:
        return 2;

    case SHADER_UNIFORM_VEC3:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC3:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC3:
        return 3;

    case SHADER_UNIFORM_VEC4:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC4:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC4:
        return 4;

    default:
        rb_raise(rb_eTypeError, "invalid uniform type %d when calling get_uniform_multiplier()", type);
    }
}

uniform_scalar_type get_uniform_scalar_type(int type)
{
    switch (type) {
    case SHADER_UNIFORM_SAMPLER2D:
        /* fallthrough */
    case SHADER_UNIFORM_INT:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC2:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC3:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC4:
        return UNIFORM_SCALAR_TYPE_INT;

    case SHADER_UNIFORM_FLOAT:
        /* fallthrough */
    case SHADER_UNIFORM_VEC2:
        /* fallthrough */
    case SHADER_UNIFORM_VEC3:
        /* fallthrough */
    case SHADER_UNIFORM_VEC4:
        return UNIFORM_SCALAR_TYPE_FLOAT;

    case SHADER_UNIFORM_UINT:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC2:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC3:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC4:
        return UNIFORM_SCALAR_TYPE_UINT;

    default:
        rb_raise(rb_eTypeError, "invalid uniform type %d when calling get_uniform_scalar_type()", type);
    }
}

int get_uniform_size(int type)
{
    switch (type) {
    case SHADER_UNIFORM_SAMPLER2D:
        /* fallthrough */
    case SHADER_UNIFORM_INT:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC2:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC3:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC4:
        return sizeof(UNIFORM_INT_TYPE);

    case SHADER_UNIFORM_FLOAT:
        /* fallthrough */
    case SHADER_UNIFORM_VEC2:
        /* fallthrough */
    case SHADER_UNIFORM_VEC3:
        /* fallthrough */
    case SHADER_UNIFORM_VEC4:
        return sizeof(UNIFORM_FLOAT_TYPE);

    case SHADER_UNIFORM_UINT:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC2:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC3:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC4:
        return sizeof(UNIFORM_UINT_TYPE);

    default:
        rb_raise(rb_eTypeError, "invalid uniform type %d when calling get_uniform_sizee()", type);
    }
}

/*******************************************************************
 * FLOAT
 */

void get_uniform_float_pointer(VALUE value, int type, float *fbuf)
{
    switch (type) {
    case SHADER_UNIFORM_FLOAT:
        fbuf[0] = (float)NUM2DBL(value);
        break;

    case SHADER_UNIFORM_VEC2:
        if (has_Vector2_getters(value)) {
            fbuf[0] = (float)NUM2DBL(rb_funcall(value, erl_x_id, 0));
            fbuf[1] = (float)NUM2DBL(rb_funcall(value, erl_y_id, 0));
        } else if (is_carray_Float(value)) {
            carray *ref = VALUE2Float_carray(value);
            if (Float_carray_get_count(ref) < 2) {
                rb_raise(rb_eArgError, "CArray::Float is too short - expected 2 Float entries");
            }
            float *p = Float_carray_get_pointer(ref);
            fbuf[0] = p[0];
            fbuf[1] = p[1];
        } else if (TYPE(value) == T_ARRAY) {
            if (RARRAY_LEN(value) < 2) {
                rb_raise(rb_eArgError, "array is too short - expected 2 Numeric entries");
            }
            fbuf[0] = (float)NUM2DBL(rb_ary_entry(value, 0));
            fbuf[1] = (float)NUM2DBL(rb_ary_entry(value, 1));
        } else {
            rb_raise(rb_eTypeError, "invalid VEC2 uniform type");
        }
        break;

    case SHADER_UNIFORM_VEC3:
        if (has_Vector3_getters(value)) {
            fbuf[0] = (float)NUM2DBL(rb_funcall(value, erl_x_id, 0));
            fbuf[1] = (float)NUM2DBL(rb_funcall(value, erl_y_id, 0));
            fbuf[2] = (float)NUM2DBL(rb_funcall(value, erl_z_id, 0));
        } else if (is_carray_Float(value)) {
            carray *ref = VALUE2Float_carray(value);
            if (Float_carray_get_count(ref) < 3) {
                rb_raise(rb_eArgError, "CArray::Float is too short - expected 3 Float entries");
            }
            float *p = Float_carray_get_pointer(ref);
            fbuf[0] = p[0];
            fbuf[1] = p[1];
            fbuf[2] = p[2];
        } else if (TYPE(value) == T_ARRAY) {
            if (RARRAY_LEN(value) < 3) {
                rb_raise(rb_eArgError, "array is too short - expected 3 Numeric entries");
            }
            fbuf[0] = (float)NUM2DBL(rb_ary_entry(value, 0));
            fbuf[1] = (float)NUM2DBL(rb_ary_entry(value, 1));
            fbuf[2] = (float)NUM2DBL(rb_ary_entry(value, 2));
        } else {
            rb_raise(rb_eTypeError, "invalid VEC3 uniform type");
        }
        break;

    case SHADER_UNIFORM_VEC4:
        if (has_Vector4_getters(value)) {
            fbuf[0] = (float)NUM2DBL(rb_funcall(value, erl_x_id, 0));
            fbuf[1] = (float)NUM2DBL(rb_funcall(value, erl_y_id, 0));
            fbuf[2] = (float)NUM2DBL(rb_funcall(value, erl_z_id, 0));
            fbuf[3] = (float)NUM2DBL(rb_funcall(value, erl_w_id, 0));
        } else if (is_carray_Float(value)) {
            carray *ref = VALUE2Float_carray(value);
            if (Float_carray_get_count(ref) < 4) {
                rb_raise(rb_eArgError, "CArray::Float is too short - expected 4 Float entries");
            }
            float *p = Float_carray_get_pointer(ref);
            fbuf[0] = p[0];
            fbuf[1] = p[1];
            fbuf[2] = p[2];
            fbuf[3] = p[3];
        } else if (TYPE(value) == T_ARRAY) {
            if (RARRAY_LEN(value) < 4) {
                rb_raise(rb_eArgError, "array is too short - expected 4 Numeric entries");
            }
            fbuf[0] = (float)NUM2DBL(rb_ary_entry(value, 0));
            fbuf[1] = (float)NUM2DBL(rb_ary_entry(value, 1));
            fbuf[2] = (float)NUM2DBL(rb_ary_entry(value, 2));
            fbuf[3] = (float)NUM2DBL(rb_ary_entry(value, 3));
        } else {
            rb_raise(rb_eTypeError, "invalid VEC4 uniform type");
        }
        break;

    default:
        rb_raise(rb_eTypeError, "invalid uniform type %d (expected a FLOAT)", type);
    }
}

/*******************************************************************
 * INT
 */

void get_uniform_int_pointer(VALUE value, int type, int *ibuf)
{
    switch (type) {
    case SHADER_UNIFORM_INT:
        ibuf[0] = NUM2INT(value);
        break;

    case SHADER_UNIFORM_IVEC2:
        if (has_Vector4_getters(value)) {
            ibuf[0] = NUM2INT(rb_funcall(value, erl_x_id, 0));
            ibuf[1] = NUM2INT(rb_funcall(value, erl_y_id, 0));
        } else if (is_carray_Int(value)) {
            carray *ref = VALUE2Int_carray(value);
            if (Int_carray_get_count(ref) < 2) {
                rb_raise(rb_eArgError, "CArray::Int is too short - expected 2 Int entries");
            }
            int *p = Int_carray_get_pointer(ref);
            ibuf[0] = p[0];
            ibuf[1] = p[1];
        } else if (TYPE(value) == T_ARRAY) {
            if (RARRAY_LEN(value) < 2) {
                rb_raise(rb_eArgError, "array is too short - expected 2 Numeric entries");
            }
            ibuf[0] = NUM2INT(rb_ary_entry(value, 0));
            ibuf[1] = NUM2INT(rb_ary_entry(value, 1));
        } else {
            rb_raise(rb_eTypeError, "invalid IVEC2 uniform type");
        }
        break;

    case SHADER_UNIFORM_IVEC3:
        if (has_Vector3_getters(value)) {
            ibuf[0] = NUM2INT(rb_funcall(value, erl_x_id, 0));
            ibuf[1] = NUM2INT(rb_funcall(value, erl_y_id, 0));
            ibuf[2] = NUM2INT(rb_funcall(value, erl_z_id, 0));
        } else if (is_carray_Int(value)) {
            carray *ref = VALUE2Int_carray(value);
            if (Int_carray_get_count(ref) < 3) {
                rb_raise(rb_eArgError, "CArray::Int is too short - expected 3 Int entries");
            }
            int *p = Int_carray_get_pointer(ref);
            ibuf[0] = p[0];
            ibuf[1] = p[1];
            ibuf[2] = p[2];
        } else if (TYPE(value) == T_ARRAY) {
            if (RARRAY_LEN(value) < 3) {
                rb_raise(rb_eArgError, "array is too short - expected 3 Numeric entries");
            }
            ibuf[0] = NUM2INT(rb_ary_entry(value, 0));
            ibuf[1] = NUM2INT(rb_ary_entry(value, 1));
            ibuf[2] = NUM2INT(rb_ary_entry(value, 2));
        } else {
            rb_raise(rb_eTypeError, "invalid IVEC3 uniform type");
        }
        break;

    case SHADER_UNIFORM_IVEC4:
        if (has_Vector4_getters(value)) {
            ibuf[0] = NUM2INT(rb_funcall(value, erl_x_id, 0));
            ibuf[1] = NUM2INT(rb_funcall(value, erl_y_id, 0));
            ibuf[2] = NUM2INT(rb_funcall(value, erl_z_id, 0));
            ibuf[3] = NUM2INT(rb_funcall(value, erl_w_id, 0));
        } else if (is_carray_Int(value)) {
            carray *ref = VALUE2Int_carray(value);
            if (Int_carray_get_count(ref) < 4) {
                rb_raise(rb_eArgError, "CArray::Int is too short - expected 4 Int entries");
            }
            int *p = Int_carray_get_pointer(ref);
            ibuf[0] = p[0];
            ibuf[1] = p[1];
            ibuf[2] = p[2];
            ibuf[3] = p[3];
        } else if (TYPE(value) == T_ARRAY) {
            if (RARRAY_LEN(value) < 4) {
                rb_raise(rb_eArgError, "array is too short - expected 4 Numeric entries");
            }
            ibuf[0] = NUM2INT(rb_ary_entry(value, 0));
            ibuf[1] = NUM2INT(rb_ary_entry(value, 1));
            ibuf[2] = NUM2INT(rb_ary_entry(value, 2));
            ibuf[3] = NUM2INT(rb_ary_entry(value, 3));
        } else {
            rb_raise(rb_eTypeError, "invalid IVEC4 uniform type");
        }
        break;

    case SHADER_UNIFORM_SAMPLER2D:
        ibuf[0] = NUM2INT(value);
        break;

    default:
        rb_raise(rb_eTypeError, "invalid uniform type %d (expected an INT)", type);
    }
}

/*******************************************************************
 * UINT
 */

void get_uniform_unsigned_int_pointer(VALUE value, int type, unsigned int *ubuf)
{
    switch (type) {
    case SHADER_UNIFORM_UINT:
        ubuf[0] = NUM2UINT(value);
        break;

    case SHADER_UNIFORM_UIVEC2:
        if (has_Vector4_getters(value)) {
            ubuf[0] = NUM2UINT(rb_funcall(value, erl_x_id, 0));
            ubuf[1] = NUM2UINT(rb_funcall(value, erl_y_id, 0));
        } else if (is_carray_UnsignedInt(value)) {
            carray *ref = VALUE2UnsignedInt_carray(value);
            if (UnsignedInt_carray_get_count(ref) < 2) {
                rb_raise(rb_eArgError, "CArray::UnsignedInt is too short - expected 2 UnsignedInt entries");
            }
            unsigned int *p = UnsignedInt_carray_get_pointer(ref);
            ubuf[0] = p[0];
            ubuf[1] = p[1];
        } else if (TYPE(value) == T_ARRAY) {
            if (RARRAY_LEN(value) < 2) {
                rb_raise(rb_eArgError, "array is too short - expected 2 Numeric entries");
            }
            ubuf[0] = NUM2UINT(rb_ary_entry(value, 0));
            ubuf[1] = NUM2UINT(rb_ary_entry(value, 1));
        } else {
            rb_raise(rb_eTypeError, "invalid UIVEC2 uniform type");
        }
        break;

    case SHADER_UNIFORM_UIVEC3:
        if (has_Vector4_getters(value)) {
            ubuf[0] = NUM2UINT(rb_funcall(value, erl_x_id, 0));
            ubuf[1] = NUM2UINT(rb_funcall(value, erl_y_id, 0));
            ubuf[2] = NUM2UINT(rb_funcall(value, erl_z_id, 0));
        } else if (is_carray_UnsignedInt(value)) {
            carray *ref = VALUE2UnsignedInt_carray(value);
            if (UnsignedInt_carray_get_count(ref) < 3) {
                rb_raise(rb_eArgError, "CArray::UnsignedInt is too short - expected 3 UnsignedInt entries");
            }
            unsigned int *p = UnsignedInt_carray_get_pointer(ref);
            ubuf[0] = p[0];
            ubuf[1] = p[1];
            ubuf[2] = p[2];
        } else if (TYPE(value) == T_ARRAY) {
            if (RARRAY_LEN(value) < 3) {
                rb_raise(rb_eArgError, "array is too short - expected 3 Numeric entries");
            }
            ubuf[0] = NUM2UINT(rb_ary_entry(value, 0));
            ubuf[1] = NUM2UINT(rb_ary_entry(value, 1));
            ubuf[2] = NUM2UINT(rb_ary_entry(value, 2));
        } else {
            rb_raise(rb_eTypeError, "invalid UIVEC3 uniform type");
        }
        break;

    case SHADER_UNIFORM_UIVEC4:
        if (has_Vector4_getters(value)) {
            ubuf[0] = NUM2UINT(rb_funcall(value, erl_x_id, 0));
            ubuf[1] = NUM2UINT(rb_funcall(value, erl_y_id, 0));
            ubuf[2] = NUM2UINT(rb_funcall(value, erl_z_id, 0));
            ubuf[3] = NUM2UINT(rb_funcall(value, erl_w_id, 0));
        } else if (is_carray_UnsignedInt(value)) {
            carray *ref = VALUE2UnsignedInt_carray(value);
            if (UnsignedInt_carray_get_count(ref) < 4) {
                rb_raise(rb_eArgError, "CArray::UnsignedInt is too short - expected 4 UnsignedInt entries");
            }
            unsigned int *p = UnsignedInt_carray_get_pointer(ref);
            ubuf[0] = p[0];
            ubuf[1] = p[1];
            ubuf[2] = p[2];
            ubuf[3] = p[3];
        } else if (TYPE(value) == T_ARRAY) {
            if (RARRAY_LEN(value) < 4) {
                rb_raise(rb_eArgError, "array is too short - expected 4 Numeric entries");
            }
            ubuf[0] = NUM2UINT(rb_ary_entry(value, 0));
            ubuf[1] = NUM2UINT(rb_ary_entry(value, 1));
            ubuf[2] = NUM2UINT(rb_ary_entry(value, 2));
            ubuf[3] = NUM2UINT(rb_ary_entry(value, 3));
        } else {
            rb_raise(rb_eTypeError, "invalid UIVEC4 uniform type");
        }
        break;;


    default:
        rb_raise(rb_eTypeError, "invalid uniform type %d (expected a UINT)", type);
    }
}

/******************************************************************/

void *get_uniform_pointer(VALUE value, VALUE uniformType)
{
    static char buffers[MAX_UNIFORM_STATIC_BUFFERS][MAX_UNIFORM_SIZE];
    static int current_buffer_index = 0;
    current_buffer_index++;
    if (current_buffer_index >= MAX_UNIFORM_STATIC_BUFFERS) {
        current_buffer_index = 0;
    }
    char *buf = buffers[current_buffer_index];

    int type = FIX2INT(uniformType);
    uniform_scalar_type scalar_type = get_uniform_scalar_type(type);

    switch (scalar_type) {
    case UNIFORM_SCALAR_TYPE_FLOAT:
        float *fbuf = (float *)buf;
        get_uniform_float_pointer(value, type, fbuf);
        return fbuf;

    case UNIFORM_SCALAR_TYPE_INT:
        int *ibuf = (int *)buf;
        get_uniform_int_pointer(value, type, ibuf);
        return ibuf;

    case UNIFORM_SCALAR_TYPE_UINT:
        unsigned int *ubuf = (unsigned int *)buf;
        get_uniform_unsigned_int_pointer(value, type, ubuf);
        return ubuf;

    case UNIFORM_SCALAR_TYPE_NULL:
        rb_raise(rb_eTypeError, "uniform scalar type should not be NULL");

    default:
        rb_raise(rb_eTypeError, "invalid uniform scalar type %d", scalar_type);
    }

    return NULL;
}
