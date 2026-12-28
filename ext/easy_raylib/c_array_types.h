#ifndef EASY_RAYLIB_C_ARRAY_TYPES_H
#define EASY_RAYLIB_C_ARRAY_TYPES_H

struct carray;

typedef enum carray_type {
    /* Uninitialized struct NULL pointer */
    CARRAY_TYPE_UNINITIALIZED = 0,

    /* Wrapping an untyped void pointer.
       Individual element level access isn't possible.
       The element_size field must be 0 */
    CARRAY_TYPE_VOID,

    /* standad C-types */
    CARRAY_TYPE_INT,
    CARRAY_TYPE_SHORT,
    CARRAY_TYPE_FLOAT,
    CARRAY_TYPE_UNSIGNED_CHAR,
    CARRAY_TYPE_UNSIGNED_SHORT,
    CARRAY_TYPE_UNSIGNED_INT,

    /* raymath types */
    CARRAY_TYPE_VECTOR2,
    CARRAY_TYPE_VECTOR3,
    CARRAY_TYPE_VECTOR4,
    CARRAY_TYPE_MATRIX,
    CARRAY_TYPE_QUATERNION,

    /* raylib types */
    CARRAY_TYPE_COLOR,
    CARRAY_TYPE_IMAGE,
    CARRAY_TYPE_GLYPH_INFO,
    CARRAY_TYPE_BONE_INFO,
    CARRAY_TYPE_MESH,
    CARRAY_TYPE_MATERIAL,
    CARRAY_TYPE_MATERIAL_MAP,
    CARRAY_TYPE_MODEL_ANIMATION,
    CARRAY_TYPE_RECTANGLE,
    CARRAY_TYPE_TRANSFORM,
    CARRAY_TYPE_AUTOMATION_EVENT,

    /* rlgl types */
    CARRAY_TYPE_RL_VERTEX_BUFFER,
    CARRAY_TYPE_RL_DRAW_CALL
} carray_type;

typedef enum carray_flags {
    CARRAY_FLAG_DATA_VALID                 = 0x0001,
    CARRAY_FLAG_FREE_DATA_REQUIRED         = 0x0002,
    CARRAY_FLAG_DATA_IS_INDIRECT           = 0x0004,
    CARRAY_FLAG_COUNT_IS_SIGNED_INDIRECT   = 0x0008,
    CARRAY_FLAG_COUNT_IS_UNSIGNED_INDIRECT = 0x0010,
    CARRAY_FLAG_DISABLE_VALUE_CACHE        = 0x0020,
    CARRAY_FLAG_DERIVED_FROM_CARRAY        = 0x0040
} carray_flags;

typedef void (*carray_data_free_func)(struct carray *arr);

typedef struct carray {
    carray_type type;
    carray_flags flags;

    /*
     * when (element_size == 0),
     * no individual element access is possible
     */
    size_t element_size;

    /*
     * If _either_ CARRAY_FLAG_DATA_IS_INDIRECT
     *          or CARRAY_FLAG_COUNT_IS_INDIRECT
     * is set, indirevt_obj_ref _must_ be set to
     * the object that owns the memory. This is
     * required to prevent the GC from destroying
     * the owner of the memory and invalidating
     * the target of the _indirect pointer(s).
     *
     * If _both_ the DATA and COUNT indirect flags
     * are set, they MUST refer to memory owned
     * by the same ruby object. The indirect_obj_ref
     * field MUST be set to that object.
     */
    VALUE indirect_obj_ref;

    union {
        void  *data;
        void **data_indirect;
    };
    size_t data_buffer_size;
    carray_data_free_func data_free;

    union {
        int           count;
        int          *count_signed_indirect;
        unsigned int *count_unsigned_indirect;
    };
    int count_multiplier;

    /*
     * VALUE Cache of individual elements of the array.
     *
     * MUST NOT be touched if the flag
     * CARRAY_FLAG_DISABLE_VALUE_CACHE is set,
     */
    VALUE *values;
    size_t values_buffer_size;
} carray;

#define mkflag(funcname, constname) \
    static inline bool carray_is_##funcname(carray *arr)    \
    {                                                       \
        return arr->flags & CARRAY_FLAG_##constname;        \
    }                                                       \
    static inline bool carray_set_##funcname(carray *arr)   \
    {                                                       \
        return arr->flags |= CARRAY_FLAG_##constname;       \
    }                                                       \
    static inline bool carray_clear_##funcname(carray *arr) \
    {                                                       \
        return arr->flags &= ~CARRAY_FLAG_##constname;      \
    }

mkflag(data_valid, DATA_VALID);
mkflag(free_data_required, FREE_DATA_REQUIRED);
mkflag(data_indirect, DATA_IS_INDIRECT);
mkflag(count_signed_indirect, COUNT_IS_SIGNED_INDIRECT);
mkflag(count_unsigned_indirect, COUNT_IS_UNSIGNED_INDIRECT);
mkflag(derived_from_carray, DERIVED_FROM_CARRAY);

#undef mkflag

static inline bool carray_vc_skip(carray *arr)
{
    return arr->flags & CARRAY_FLAG_DISABLE_VALUE_CACHE;
}

#define CARRAY_VALIDATE_DATA

#ifdef CARRAY_VALIDATE_DATA
#define carray_require_data_valid(arr)                   \
    ( carray_is_data_valid(arr) ? arr :                  \
      (rb_fatal("%s:%d CArray data at %p is NOT valid!", \
               __FILE__, __LINE__, arr), NULL) )
#else
#define carray_require_data_valid(arr)
#endif

extern VALUE mRaylib_cCArray;
extern VALUE mRaylib_cCArray_cInt;
extern VALUE mRaylib_cCArray_cShort;
extern VALUE mRaylib_cCArray_cFloat;
extern VALUE mRaylib_cCArray_cUnsignedChar;
extern VALUE mRaylib_cCArray_cUnsignedShort;
extern VALUE mRaylib_cCArray_cUnsignedInt;
extern VALUE mRaylib_cCArray_cRectangle;
extern VALUE mRaylib_cCArray_cVector2;
extern VALUE mRaylib_cCArray_cVector3;
extern VALUE mRaylib_cCArray_cVector4;
extern VALUE mRaylib_cCArray_cMatrix;
extern VALUE mRaylib_cCArray_cQuaternion;
extern VALUE mRaylib_cCArray_cColor;
extern VALUE mRaylib_cCArray_cImage;
extern VALUE mRaylib_cCArray_cGlyphInfo;
extern VALUE mRaylib_cCArray_cBoneInfo;
extern VALUE mRaylib_cCArray_cMesh;
extern VALUE mRaylib_cCArray_cMaterial;
extern VALUE mRaylib_cCArray_cMaterialMap;
extern VALUE mRaylib_cCArray_cModelAnimation;
extern VALUE mRaylib_cCArray_cTransform;
extern VALUE mRaylib_cCArray_cAutomationEvent;
extern VALUE mRaylib_cCArray_crlVertexBuffer;
extern VALUE mRaylib_cCArray_crlDrawCall;

extern const rb_data_type_t erl_CArray_type;

void print_carray(carray *arr);
void carray_free_data(void *ptr);
VALUE carray_class(carray_type type);
const char *carray_class_name(carray_type type);

static inline carray *VALUE2carray_real(VALUE obj)
{
    carray *arr;
    TypedData_Get_Struct(obj, carray, &erl_CArray_type, arr);
    return arr;
}

#ifdef CARRAY_VALIDATE_DATA
#define VALUE2carray(obj) carray_require_data_valid(VALUE2carray_real(obj))
#else
#define VALUE2carray(obj) VALUE2carray_real(obj)
#endif

static inline carray *VALUE2carray_type(VALUE obj, carray_type type)
{
    carray *arr = VALUE2carray(obj);
    if (arr->type != type) {
        rb_raise(rb_eTypeError, "incompatable CArray subtype");
    }
    return arr;
}

VALUE carray2VALUE(carray arr);
void carray_transfer_ownership(carray *arr, void **new_owner_pointer);
void carray_nullify(carray *arr);

static inline int carray_get_count(carray *arr)
{
    if (carray_is_count_signed_indirect(arr)) {
        return *arr->count_signed_indirect * arr->count_multiplier;
    } else if (carray_is_count_unsigned_indirect(arr)) {
        unsigned int ucount = *arr->count_unsigned_indirect;
        int count = (int)ucount;
        return count * arr->count_multiplier;
    } else {
        return arr->count * arr->count_multiplier;
    }
}

static inline int carray_get_count_no_mult(carray *arr)
{
    if (carray_is_count_signed_indirect(arr)) {
        return *arr->count_signed_indirect;
    } else if (carray_is_count_unsigned_indirect(arr)) {
        unsigned int ucount = *arr->count_unsigned_indirect;
        int count = (int)ucount;
        return count;
    } else {
        return arr->count;
    }
}

static inline int carray_get_array_size(carray *arr)
{
    int count = carray_get_count(arr);
    return count * arr->element_size;
}

static inline void *carray_get_pointer(carray *arr)
{
    if (carray_is_data_indirect(arr)) {
        return *arr->data_indirect;
    } else {
        return arr->data;
    }
}

static inline bool is_carray(VALUE obj)
{
    return rb_obj_is_kind_of(obj, mRaylib_cCArray);
}

#define defctorproto(name, ctype, enumtype)                             \
    static inline int name##_carray_get_count(carray *arr)              \
    {                                                                   \
        if (carray_is_count_signed_indirect(arr)) {                     \
            return *arr->count_signed_indirect * arr->count_multiplier; \
        } else if (carray_is_count_unsigned_indirect(arr)) {            \
            unsigned int ucount = *arr->count_unsigned_indirect;        \
            int count = (int)ucount;                                    \
            return count * arr->count_multiplier;                       \
        } else {                                                        \
            return arr->count * arr->count_multiplier;                  \
        }                                                               \
    }                                                                   \
                                                                        \
    static inline int name##_carray_get_count_no_mult(carray *arr)      \
    {                                                                   \
        if (carray_is_count_signed_indirect(arr)) {                     \
            return *arr->count_signed_indirect;                         \
        } else if (carray_is_count_unsigned_indirect(arr)) {            \
            unsigned int ucount = *arr->count_unsigned_indirect;        \
            int count = (int)ucount;                                    \
            return count;                                               \
        } else {                                                        \
            return arr->count;                                          \
        }                                                               \
    }                                                                   \
                                                                        \
    static inline int name##_carray_get_array_size(carray *arr)         \
    {                                                                   \
        int count = name##_carray_get_count(arr);                       \
        return count * arr->element_size;                               \
    }                                                                   \
                                                                        \
    static inline ctype *name##_carray_get_pointer(carray *arr)         \
    {                                                                   \
        return carray_get_pointer(arr);                                 \
    }                                                                   \
                                                                        \
    static inline bool CArray_##name##_is_valid_array(VALUE obj)        \
    {                                                                   \
        VALUE ret = rb_funcall(mRaylib_cCArray_c##name,                 \
                               erl_valid_array_qmark_id,                \
                               1,                                       \
                               obj);                                    \
        return RTEST(ret);                                              \
    }                                                                   \
                                                                        \
    carray *VALUE2##name##_carray(VALUE obj);                           \
                                                                        \
    bool is_carray_##name(VALUE obj);                                   \
                                                                        \
    VALUE CArray_##name##_create(VALUE param);                          \
    VALUE CArray_##name##_class_create_from_array(VALUE klass, VALUE array); \
                                                                        \
    VALUE CArray_##name##_wrap_indirect_count_indirect(ctype **pointer, int *count, VALUE parent); \
    VALUE CArray_##name##_wrap_indirect_count_indirect_mult(ctype **pointer, int *count, int mult, VALUE parent); \
    VALUE CArray_##name##_wrap_indirect_count_unsigned_indirect(ctype **pointer, unsigned int *count, VALUE parent); \
    VALUE CArray_##name##_wrap_indirect_count_unsigned_indirect_mult(ctype **pointer, unsigned int *count, int mult, VALUE parent); \
    VALUE CArray_##name##_wrap_indirect(ctype **pointer, int count, VALUE parent); \
    VALUE CArray_##name##_wrap_indirect_mult(ctype **pointer, int count, int mult, VALUE parent); \
                                                                        \
    VALUE CArray_##name##_wrap(ctype *pointer, int count, VALUE parent); \
    VALUE CArray_##name##_wrap_mult(ctype *pointer, int count, int mult, VALUE parent); \
                                                                        \
    VALUE CArray_##name##_acquire(ctype *pointer, int count); \
    VALUE CArray_##name##_acquire_with_free_func(ctype *pointer_data, int count, carray_data_free_func data_free); \
                                                                        \
    VALUE CArray_##name##_copy(ctype *pointer, int count); \
    VALUE CArray_##name##_copy_with_free_func(ctype *pointer, int count, carray_data_free_func data_free); \
                                                                        \
    VALUE CArray_##name##_assign_pointer(VALUE newvalue, ctype **pointer, int mult, carray_type type, VALUE parent); \
    VALUE CArray_##name##_bracket_operator_set(VALUE self, VALUE index, VALUE newvalue);

defctorproto(Int, int, INT);
defctorproto(Short, short, SHORT);
defctorproto(Float, float, FLOAT);
defctorproto(UnsignedChar, unsigned char, UNSIGNED_CHAR);
defctorproto(UnsignedShort, unsigned short, UNSIGNED_SHORT);
defctorproto(UnsignedInt, unsigned int, UNSIGNED_INT);

#define defctorprotoptr(name, enumtype) defctorproto(name, name, enumtype)

defctorprotoptr(Rectangle, RECTANGLE);
defctorprotoptr(Vector2, VECTOR2);
defctorprotoptr(Vector3, VECTOR2);
defctorprotoptr(Vector4, VECTOR2);
defctorprotoptr(Matrix, MATRIX);
defctorprotoptr(Quaternion, QUATERNION);
defctorprotoptr(Color, COLOR);
defctorprotoptr(Image, IMAGE);
defctorprotoptr(GlyphInfo, GLYPH_INFO);
defctorprotoptr(BoneInfo, BONE_INFO);
defctorprotoptr(Mesh, MESH);
defctorprotoptr(Material, MATERIAL);
defctorprotoptr(MaterialMap, MATERIAL_MAP);
defctorprotoptr(ModelAnimation, MODEL_ANIMATION);
defctorprotoptr(Transform, TRANSFORM);
defctorprotoptr(AutomationEvent, AUTOMATION_EVENT);
defctorprotoptr(rlVertexBuffer, RL_VERTEX_BUFFER);
defctorprotoptr(rlDrawCall, RL_DRAW_CALL);

#undef defctorprotoptr
#undef defctorproto

#include "c_array_void.h"

#endif /*EASY_RAYLIB_C_ARRAY_TYPES_H*/
