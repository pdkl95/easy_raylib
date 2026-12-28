#include "easy_raylib.h"
\
VALUE mRaylib_cCArray_cVoid;


carray *VALUE2Void_carray(VALUE obj)
{
    carray *arr = VALUE2carray(obj);
    if (arr->type != CARRAY_TYPE_VOID) {
        rb_raise(rb_eTypeError,
                 "Expected Raylib::CArray::Void");
    }
    return arr;
}

bool is_carray_Void(VALUE obj)
{
    if (!is_carray(obj)) {
        return false;
    }
    carray *arr = VALUE2carray(obj);
    return arr->type == CARRAY_TYPE_VOID;
}

VALUE CArray_Void_wrap(void *pointer, size_t size, VALUE parent)
{
    carray arr = {
        .type = CARRAY_TYPE_VOID,
        .flags = 0,
        .element_size = size,
        .data = pointer,
        .count = 1,
        .count_multiplier = 1,
        .indirect_obj_ref = parent
    };
    return carray2VALUE(arr);
}

VALUE CArray_Void_copy(void *pointer, size_t size)
{
    if (!pointer) { return Qnil; }
    carray arr = {
        .type = CARRAY_TYPE_VOID,
        .flags = CARRAY_FLAG_FREE_DATA_REQUIRED,
        .element_size = size,
        .data = pointer,
        .data_buffer_size = size,
        .count = 1,
        .count_multiplier = 1
    };
    return carray2VALUE(arr);
}

static VALUE erl_CArray_Void_inspect(VALUE self)
{
    carray *arr = VALUE2carray(self);
    VALUE klass = carray_class(arr->type);

    return rb_sprintf("#<%"PRIsVALUE" size=>%ld", klass, arr->element_size);
}


static VALUE erl_CArray_Void_class_create_from_binary_string(VALUE self, VALUE binstr)
{
    Check_Type(binstr, T_STRING);
    char *binstrptr = NULL;
    long binstrlen = 0;
    RSTRING_GETMEM(binstr, binstrptr, binstrlen);

    void *p = ERL_MALLOC(binstrlen);
    memcpy(p, binstrptr, binstrlen);

    carray arr = {
        .type = CARRAY_TYPE_VOID,
        .flags = CARRAY_FLAG_FREE_DATA_REQUIRED,
        .element_size = binstrlen,
        .data = p,
        .data_buffer_size = binstrlen,
        .count = 1,
        .count_multiplier = 1,
    };
    return carray2VALUE(arr);
}

void Init_easy_raylib_c_array_void(void)
{
    mRaylib_cCArray_cVoid = rb_define_class_under(mRaylib_cCArray, "Void", mRaylib_cCArray);

    rb_define_singleton_method(mRaylib_cCArray_cVoid, "create_from_binary_string", erl_CArray_Void_class_create_from_binary_string, 1);

    rb_undef_method(mRaylib_cCArray_cVoid, "to_a");
    rb_undef_method(mRaylib_cCArray_cVoid, "count_no_mult");
    rb_undef_method(mRaylib_cCArray_cVoid, "each");
    rb_undef_method(mRaylib_cCArray_cVoid, "copy_elements");
    rb_undef_method(mRaylib_cCArray_cVoid, "slice");

    rb_define_method(mRaylib_cCArray_cVoid, "inspect", erl_CArray_Void_inspect, 0);
    rb_define_method(mRaylib_cCArray_cVoid, "to_s", erl_CArray_Void_inspect, 0);
}
