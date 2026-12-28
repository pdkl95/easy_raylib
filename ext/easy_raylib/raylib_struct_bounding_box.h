#ifndef EASY_RAYLIB_RAYLIB_STRUCT_BOUNDING_BOX_H
#define EASY_RAYLIB_RAYLIB_STRUCT_BOUNDING_BOX_H

extern VALUE mRaylib_cBoundingBox;
extern const rb_data_type_t erl_BoundingBox_type;

typedef struct BoundingBoxWrap {
    BoundingBox bbox;
    VALUE min;
    VALUE max;
} BoundingBoxWrap;

static inline BoundingBoxWrap *VALUE2BoundingBoxWrap(VALUE bbox)
{
    BoundingBoxWrap *wrap;
    TypedData_Get_Struct(bbox,
                         BoundingBoxWrap,
                         &erl_BoundingBox_type,
                         wrap);
    return wrap;
}

static inline BoundingBox *VALUE2BoundingBox(VALUE bbox)
{
    BoundingBoxWrap *wrap = VALUE2BoundingBoxWrap(bbox);
    return &wrap->bbox;
}

VALUE BoundingBox2VALUE(BoundingBox bbox);

void Init_easy_raylib_raylib_struct_bounding_box(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_BOUNDING_BOX_H*/
