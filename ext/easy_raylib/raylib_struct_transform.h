#ifndef EASY_RAYLIB_RAYLIB_STRUCT_TRAMSFORM_H
#define EASY_RAYLIB_RAYLIB_STRUCT_TRAMSFORM_H

extern VALUE mRaylib_cTransform;
extern const rb_data_type_t erl_Transform_type;

typedef struct TransformWrap {
    Transform *transform;
    VALUE translation;
    VALUE rotation;
    VALUE scale;
} TransformWrap;

static inline TransformWrap *VALUE2TransformWrap(VALUE transform)
{
    TransformWrap *wrap;
    TypedData_Get_Struct(transform,
                         TransformWrap,
                         &erl_Transform_type,
                         wrap);
    return wrap;
}

static inline Transform *VALUE2Transform(VALUE transform)
{
    TransformWrap *wrap = VALUE2TransformWrap(transform);
    return wrap->transform;
}

VALUE TransformWrapVALUE(Transform *transform);

VALUE Transform2VALUE(Transform transform);

void Init_easy_raylib_raylib_struct_transform(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_TRAMSFORM_H*/
