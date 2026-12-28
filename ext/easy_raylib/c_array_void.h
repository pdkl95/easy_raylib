#ifndef EASY_RAYLIB_C_ARRAY_VOID_H
#define EASY_RAYLIB_C_ARRAY_VOID_H

extern VALUE mRaylib_cCArray_cVoid;

static inline int Void_carray_get_array_size(carray *arr)
{
    return arr->element_size;
}

static inline void *Void_carray_get_pointer(carray *arr)
{
    return carray_get_pointer(arr);
}

carray *VALUE2Void_carray(VALUE ref);
bool is_carray_Void(VALUE obj);

VALUE CArray_Void_wrap(void *pointer, size_t size, VALUE parent);
VALUE CArray_Void_copy(void *pointer, size_t size);

#endif /* EASY_RAYLIB_C_ARRAY_VOID_H */
