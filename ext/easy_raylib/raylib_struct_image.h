#ifndef EASY_RAYLIB_RAYLIB_STRUCT_IMAGE_H
#define EASY_RAYLIB_RAYLIB_STRUCT_IMAGE_H

extern VALUE mRaylib_cImage;
extern const rb_data_type_t erl_Image_type;

typedef struct ImageWrap {
    Image *image;
    int data_size;
    int frames;
} ImageWrap;

static inline ImageWrap *VALUE2ImageWrap(VALUE image)
{
    ImageWrap *wrap;
    TypedData_Get_Struct(image,
                         ImageWrap,
                         &erl_Image_type,
                         wrap);
    return wrap;
}

static inline Image *VALUE2Image(VALUE image)
{
    ImageWrap *wrap = VALUE2ImageWrap(image);
    return wrap->image;
}

VALUE ImageWrapVALUE(Image *image);

VALUE Image2VALUE(Image image);
VALUE Image2VALUE_multiple_frames(Image img, int frames);

void Init_easy_raylib_raylib_struct_image(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_IMAGE_H*/
