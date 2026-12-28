#include "easy_raylib.h"

#define GATHER_FUNC(type, get_stmt, assign_stmt, carray_class, name)    \
    type *erl_gather_##type##_array2(                                   \
        VALUE list,                                                     \
        int *pcount,                                                    \
        bool infer_length)                                              \
    {                                                                   \
        int count = 0;                                                  \
                                                                        \
        switch (TYPE(list)) {                                           \
        case T_ARRAY:                                                   \
            list = CArray_##name##_class_create_from_array(carray_class, list); \
            /* fallthrough */                                           \
                                                                        \
        case T_DATA:                                                    \
            if (rb_obj_is_instance_of(list, carray_class)) {            \
                carray *ref = VALUE2##name##_carray(list);              \
                if (pcount) {                                           \
                    count = name##_carray_get_count(ref);               \
                    if (infer_length) {                                 \
                        *pcount = count;                                \
                    } else {                                            \
                        if (*pcount > count) {                          \
                            rb_raise(rb_eArgError,                      \
                                     "Requested count of %d items, but provided %"PRIsVALUE" has length %d", \
                                     *pcount,                           \
                                     carray_class,                      \
                                     count);                            \
                        }                                               \
                    }                                                   \
                }                                                       \
                type *p = name##_carray_get_pointer(ref);               \
                return p;                                               \
            }                                                           \
            /* else fallthrough */                                      \
        }                                                               \
                                                                        \
        rb_raise(mRaylib_eExpectedCArrayError,                         \
                 "Bad arg type %"PRIsVALUE" - expected Array[" #name "] or %"PRIsVALUE, \
                 rb_funcall(list, rb_intern("class"), 0),               \
                 carray_class);                                         \
    }

GATHER_FUNC(int,   (void)0, NUM2INT(entry), mRaylib_cCArray_cInt, Int);
GATHER_FUNC(uint,  (void)0, NUM2UINT(entry), mRaylib_cCArray_cUnsignedInt, UnsignedInt);
GATHER_FUNC(float, (void)0, (float)NUM2DBL(entry), mRaylib_cCArray_cFloat, Float);

#define GATHER(type) GATHER_FUNC(type, type *p = VALUE2##type(entry), *p, mRaylib_cCArray_c##type, type)

GATHER(Vector2);
GATHER(Vector3);
GATHER(Matrix);
GATHER(Color);
GATHER(Image);
GATHER(MaterialMap);
GATHER(ModelAnimation);
GATHER(AutomationEvent);

#undef GATHER
#undef GATHER_FUNC

