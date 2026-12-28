#include "easy_raylib.h"

VALUE mRaylib_cImage;

ID erl_Image_keyword_ids[5];

static VALUE erl_Image_set_data(VALUE self, VALUE newvalue);
static VALUE erl_Image_set_width(VALUE self, VALUE newvalue);
static VALUE erl_Image_set_height(VALUE self, VALUE newvalue);
static VALUE erl_Image_set_mipmaps(VALUE self, VALUE newvalue);
static VALUE erl_Image_set_format(VALUE self, VALUE newvalue);

class_writer_func erl_Image_writer_func[] = {
    erl_Image_set_data,
    erl_Image_set_width,
    erl_Image_set_height,
    erl_Image_set_mipmaps,
    erl_Image_set_format
};

const rb_data_type_t erl_Image_type = {
    .wrap_struct_name = "Image",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY
};

const rb_data_type_t erl_Image_wraponly_type = {
    .wrap_struct_name = "ImageWrapOnly",
    .parent = &erl_Image_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = 0
};

/**************************************************************/

static inline int image_bytes_per_pixel(Image img)
{
    return GetPixelDataSize(1, 1, img.format);
}

static inline int image_pixels_per_image(Image img)
{
    return img.width * img.height;
}

static inline int image_frame_size(Image img)
{
    return image_bytes_per_pixel(img) * image_pixels_per_image(img);
}

static inline int image_data_size(ImageWrap *wrap)
{
    return image_frame_size(*wrap->image) * wrap->frames;
}

const char *pixel_format_name(int format)
{
    switch (format) {
    case PIXELFORMAT_UNCOMPRESSED_GRAYSCALE:    return "PIXELFORMAT_UNCOMPRESSED_GRAYSCALE";
    case PIXELFORMAT_UNCOMPRESSED_GRAY_ALPHA:   return "PIXELFORMAT_UNCOMPRESSED_GRAY_ALPHA";
    case PIXELFORMAT_UNCOMPRESSED_R5G6B5:       return "PIXELFORMAT_UNCOMPRESSED_R5G6B5";
    case PIXELFORMAT_UNCOMPRESSED_R8G8B8:       return "PIXELFORMAT_UNCOMPRESSED_R8G8B8";
    case PIXELFORMAT_UNCOMPRESSED_R5G5B5A1:     return "PIXELFORMAT_UNCOMPRESSED_R5G5B5A1";
    case PIXELFORMAT_UNCOMPRESSED_R4G4B4A4:     return "PIXELFORMAT_UNCOMPRESSED_R4G4B4A4";
    case PIXELFORMAT_UNCOMPRESSED_R8G8B8A8:     return "PIXELFORMAT_UNCOMPRESSED_R8G8B8A8";
    case PIXELFORMAT_UNCOMPRESSED_R32:          return "PIXELFORMAT_UNCOMPRESSED_R32";
    case PIXELFORMAT_UNCOMPRESSED_R32G32B32:    return "PIXELFORMAT_UNCOMPRESSED_R32G32B32";
    case PIXELFORMAT_UNCOMPRESSED_R32G32B32A32: return "PIXELFORMAT_UNCOMPRESSED_R32G32B32A32";
    case PIXELFORMAT_UNCOMPRESSED_R16:          return "PIXELFORMAT_UNCOMPRESSED_R16";
    case PIXELFORMAT_UNCOMPRESSED_R16G16B16:    return "PIXELFORMAT_UNCOMPRESSED_R16G16B16";
    case PIXELFORMAT_UNCOMPRESSED_R16G16B16A16: return "PIXELFORMAT_UNCOMPRESSED_R16G16B16A16";
    case PIXELFORMAT_COMPRESSED_DXT1_RGB:       return "PIXELFORMAT_COMPRESSED_DXT1_RGB";
    case PIXELFORMAT_COMPRESSED_DXT1_RGBA:      return "PIXELFORMAT_COMPRESSED_DXT1_RGBA";
    case PIXELFORMAT_COMPRESSED_DXT3_RGBA:      return "PIXELFORMAT_COMPRESSED_DXT3_RGBA";
    case PIXELFORMAT_COMPRESSED_DXT5_RGBA:      return "PIXELFORMAT_COMPRESSED_DXT5_RGBA";
    case PIXELFORMAT_COMPRESSED_ETC1_RGB:       return "PIXELFORMAT_COMPRESSED_ETC1_RGB";
    case PIXELFORMAT_COMPRESSED_ETC2_RGB:       return "PIXELFORMAT_COMPRESSED_ETC2_RGB";
    case PIXELFORMAT_COMPRESSED_ETC2_EAC_RGBA:  return "PIXELFORMAT_COMPRESSED_ETC2_EAC_RGBA";
    case PIXELFORMAT_COMPRESSED_PVRT_RGB:       return "PIXELFORMAT_COMPRESSED_PVRT_RGB";
    case PIXELFORMAT_COMPRESSED_PVRT_RGBA:      return "PIXELFORMAT_COMPRESSED_PVRT_RGBA";
    case PIXELFORMAT_COMPRESSED_ASTC_4x4_RGBA:  return "PIXELFORMAT_COMPRESSED_ASTC_8x8_RGBA";
    default:                                    return "(Unknown PixelFormat)";
    }
}

static VALUE pixel_data_to_carray_uncompressed(ImageWrap *wrap, VALUE self)
{
    void *p = wrap->image->data;
    int pixel_count = image_pixels_per_image(*wrap->image) * wrap->frames;

    switch (wrap->image->format) {
    case PIXELFORMAT_UNCOMPRESSED_GRAYSCALE:
        return CArray_UnsignedChar_wrap_indirect(p, pixel_count, self);

    case PIXELFORMAT_UNCOMPRESSED_GRAY_ALPHA:
        return CArray_UnsignedChar_wrap_indirect_mult(p, pixel_count, 2, self);

    case PIXELFORMAT_UNCOMPRESSED_R5G6B5:
        /* fallthrough */
    case PIXELFORMAT_UNCOMPRESSED_R5G5B5A1:
        /* fallthrough */
    case PIXELFORMAT_UNCOMPRESSED_R4G4B4A4:
        return CArray_UnsignedShort_wrap_indirect(p, pixel_count, self);

    case PIXELFORMAT_UNCOMPRESSED_R8G8B8A8:
        return CArray_UnsignedChar_wrap_mult(p, pixel_count, 4, self);

    case PIXELFORMAT_UNCOMPRESSED_R8G8B8:
        return CArray_UnsignedChar_wrap_indirect_mult(p, pixel_count, 3, self);

    case PIXELFORMAT_UNCOMPRESSED_R32:
        return CArray_Float_wrap_indirect(p, pixel_count, self);

    case PIXELFORMAT_UNCOMPRESSED_R32G32B32:
        return CArray_Float_wrap_indirect_mult(p, pixel_count, 3, self);

    case PIXELFORMAT_UNCOMPRESSED_R32G32B32A32:
        return CArray_Float_wrap_indirect_mult(p, pixel_count, 4, self);

    case PIXELFORMAT_UNCOMPRESSED_R16:
        return CArray_UnsignedShort_wrap_indirect(p, pixel_count, self);

    case PIXELFORMAT_UNCOMPRESSED_R16G16B16:
        return CArray_UnsignedShort_wrap_indirect_mult(p, pixel_count, 3, self);

    case PIXELFORMAT_UNCOMPRESSED_R16G16B16A16:
        return CArray_UnsignedShort_wrap_indirect_mult(p, pixel_count, 4, self);


    default:
        rb_raise(rb_eArgError,
                 "Pixel data is in an unsupported format %d",
                 wrap->image->format);
    }
}

static inline VALUE pixel_data_to_carray_compressed(ImageWrap *wrap, VALUE self)
{
    return CArray_Void_wrap(wrap->image->data,
                            image_data_size(wrap),
                            self);
}

static inline VALUE pixel_data_to_carray(ImageWrap *wrap, VALUE self)
{
    if (wrap->image->format >= PIXELFORMAT_COMPRESSED_DXT1_RGB) {
        return pixel_data_to_carray_compressed(wrap, self);
    } else {
        return pixel_data_to_carray_uncompressed(wrap, self);
    }
}

int image_get_format_from_carray(carray *arr)
{
    if (!NIL_P(arr->indirect_obj_ref) && rb_obj_is_kind_of(arr->indirect_obj_ref, mRaylib_cImage)) {
        Image *img = VALUE2Image(arr->indirect_obj_ref);
        return img->format;
    } else {
        rb_raise(rb_eTypeError,
                 "cannot interpret CArray::%s as pixel data; supported CArray types are: CArray::Color and [CArray::Float, CArray::UnsignedChar, CArray::UnsignedShort] from Image#data",
                 carray_class_name(arr->type));
    }
}

/**************************************************************/

static void Image_setup_internal_object_refs(ImageWrap *wrap, VALUE self)
{
    wrap->frames = 1;
    wrap->data_size = image_data_size(wrap);
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(Image, image);

VALUE Image2VALUE_multiple_frames(Image img, int frames)
{
    ImageWrap *wrap;
    VALUE obj = TypedData_Make_Struct(
        mRaylib_cImage,
        ImageWrap,
        &erl_Image_type,
        wrap);
    Image_create_struct(wrap, &img);
    Image_setup_internal_object_refs(wrap, obj);
    wrap->frames = frames;
    wrap->data_size = image_data_size(wrap);
    return obj; 
}

bool has_Image_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_data_id)
        && rb_respond_to(obj, erl_width_id)
        && rb_respond_to(obj, erl_height_id)
        && rb_respond_to(obj, erl_mipmaps_id)
        && rb_respond_to(obj, erl_format_id);
}

static VALUE erl_Image_initialize(int argc, VALUE *argv, VALUE self)
{
    Image *pself = VALUE2Image(self);

    VALUE kwargs[5];
    VALUE data = Qnil;
    VALUE width = Qnil;
    VALUE height = Qnil;
    VALUE mipmaps = Qnil;
    VALUE format = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "05:", &data, &width, &height, &mipmaps, &format, &opt);

    if ((width == Qnil) && (height == Qnil) && (mipmaps == Qnil) && (format == Qnil)) {
        if (!NIL_P(data)) {
            VALUE in = data;
            if (has_Image_getters(in)) {
                data    = rb_funcall(in, erl_data_id, 0);
                width   = rb_funcall(in, erl_width_id, 0);
                height  = rb_funcall(in, erl_height_id, 0);
                mipmaps = rb_funcall(in, erl_mipmaps_id, 0);
                format  = rb_funcall(in, erl_format_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 5) {
                    rb_raise(rb_eArgError, "array is too short - expected 5 entries (data, width, height, mipmaps, format)");
                }

                data    = rb_ary_entry(in, 0);
                width   = rb_ary_entry(in, 1);
                height  = rb_ary_entry(in, 2);
                mipmaps = rb_ary_entry(in, 3);
                format  = rb_ary_entry(in, 4);
            } else {
                rb_raise(rb_eTypeError, "expected a 5-element array, an object with Image getters (data, width, height, mipmaps, format) or 5 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Image_keyword_ids, 0, 5, kwargs);
        if (kwargs[0] != Qundef) { data    = kwargs[0]; }
        if (kwargs[1] != Qundef) { width   = kwargs[1]; }
        if (kwargs[2] != Qundef) { height  = kwargs[2]; }
        if (kwargs[3] != Qundef) { mipmaps = kwargs[3]; }
        if (kwargs[4] != Qundef) { format  = kwargs[4]; }
    }

    if (data == Qnil) {
        pself->data = NULL;
    } else {
        erl_Image_set_data(self, data);
    }

    if (width == Qnil) {
        pself->width = 0;
    } else {
        pself->width = NUM2INT(width);
    }

    if (height == Qnil) {
        pself->height = 0;
    } else {
        pself->height = NUM2INT(height);
    }

    if (mipmaps == Qnil) {
        pself->mipmaps = 0;
    } else {
        pself->mipmaps = NUM2INT(mipmaps);
    }

    if (format == Qnil) {
        pself->format = 0;
    } else {
        pself->format = NUM2INT(format);
    }

    return self;
}

static VALUE erl_Image_get_data(VALUE self)
{
    ImageWrap *wrap = VALUE2ImageWrap(self);
    Image *i = wrap->image;
    if (i->data) {
        return pixel_data_to_carray(wrap, self);
    } else {
        return Qnil;
    }
}

static VALUE erl_Image_get_width(VALUE self)
{
    Image *i = VALUE2Image(self);
    return INT2FIX(i->width);
}

static VALUE erl_Image_get_height(VALUE self)
{
    Image *i = VALUE2Image(self);
    return INT2FIX(i->height);
}

static VALUE erl_Image_get_mipmaps(VALUE self)
{
    Image *i = VALUE2Image(self);
    return INT2FIX(i->mipmaps);
}

static VALUE erl_Image_get_format(VALUE self)
{
    Image *i = VALUE2Image(self);
    return INT2FIX(i->format);
}

static VALUE erl_Image_set_data(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);

    ImageWrap *wrap = VALUE2ImageWrap(self);
    Image *i = wrap->image;
    int pixels = image_pixels_per_image(*i);
    int min_data_size = image_frame_size(*i);

    void *new_data = NULL;
    int new_data_size = min_data_size;

    int len = 0;
    int new_format = -1;
    
    if (NIL_P(newvalue)) {
        return Qnil;

    } else if (is_carray(newvalue)) {
        carray *arr = VALUE2carray(newvalue);
        switch (arr->type) {
        case CARRAY_TYPE_FLOAT:
            len = Float_carray_get_count_no_mult(arr);
            float *p_float = Float_carray_get_pointer(arr);
            if (len < pixels) {
                rb_raise(rb_eArgError, "image requires %d pixels, but given CArray::Color only has %d elements", pixels, len);
            }
            new_format = image_get_format_from_carray(arr);
            new_data_size = Float_carray_get_array_size(arr);
            new_data = MemAlloc(new_data_size);
            memcpy(new_data, p_float, new_data_size);
            i->format = new_format;
            break;

        case CARRAY_TYPE_UNSIGNED_CHAR:
            len = UnsignedChar_carray_get_count_no_mult(arr);
            unsigned char *p_uchar = UnsignedChar_carray_get_pointer(arr);
            if (len < pixels) {
                rb_raise(rb_eArgError, "image requires %d pixels, but given CArray::Color only has %d elements", pixels, len);
            }
            new_format = image_get_format_from_carray(arr);
            new_data_size = UnsignedChar_carray_get_array_size(arr);
            new_data = MemAlloc(new_data_size);
            memcpy(new_data, p_uchar, new_data_size);
            i->format = new_format;
            break;

        case CARRAY_TYPE_UNSIGNED_SHORT:
            len = UnsignedShort_carray_get_count_no_mult(arr);
            unsigned short *p_ushort = UnsignedShort_carray_get_pointer(arr);
            if (len < pixels) {
                rb_raise(rb_eArgError, "image requires %d pixels, but given CArray::Color only has %d elements", pixels, len);
            }
            new_format = image_get_format_from_carray(arr);
            new_data_size = UnsignedShort_carray_get_array_size(arr);
            new_data = MemAlloc(new_data_size);
            memcpy(new_data, p_ushort, new_data_size);
            i->format = new_format;
            break;

        case CARRAY_TYPE_COLOR:
            int len = Color_carray_get_count(arr);
            Color *p = Color_carray_get_pointer(arr);
            if (len < pixels) {
                rb_raise(rb_eArgError, "image requires %d pixels, but given CArray::Color only has %d elements", pixels, len);
            }
            new_data = MemAlloc(min_data_size);
            memcpy(new_data, p, min_data_size);
            break;

        default:
            rb_raise(rb_eTypeError, "cannot interpret %+"PRIsVALUE" as pixel data; supported CArray types are: CArray::Color and [CArray::Float, CArray::UnsignedChar, CArray::UnsignedShort] from Image#data", newvalue);
        }

    } else {
        switch (TYPE(newvalue)) {
        case T_ARRAY:
            if (CArray_Color_is_valid_array(newvalue)) {
                int alen = RARRAY_LEN(newvalue);
                if (alen < pixels) {
                    rb_raise(rb_eArgError, "image requires %d pixels, but given Array only has %d colors", pixels, alen);
                }
                new_data = MemAlloc(min_data_size);
                wrap->data_size = min_data_size;
                Color *color_data = (Color *)new_data;
                for (int i=0; i<pixels; i++) {
                    VALUE entry = rb_ary_entry(newvalue, i);
                    Color *c = VALUE2Color(entry);
                    color_data[i] = *c;
                }
            } else {
                goto cannot_interpret_error;
            }
            break;

        case T_STRING:
            new_data_size = RSTRING_LEN(newvalue);
            new_data = MemAlloc(new_data_size);
            memcpy(new_data, RSTRING_PTR(newvalue), new_data_size);
            break;

        default:
        cannot_interpret_error:
            rb_raise(rb_eTypeError, "cannot interpret %+"PRIsVALUE" as pixel data; expected CArray::Color, any of [CArray::Float, CArray::UnsignedChar, CArray::UnsignedShort] from Image#data, or Array[Color]", newvalue);
        }
    }

    if (i->data) {
        MemFree(i->data);
    }

    i->data = new_data;
    wrap->data_size = new_data_size;
    
    return newvalue;
}

static VALUE erl_Image_set_width(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    i->width = FIX2INT(newvalue);
    return INT2FIX(i->width);
}

static VALUE erl_Image_set_height(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    i->height = FIX2INT(newvalue);
    return INT2FIX(i->height);
}

static VALUE erl_Image_set_mipmaps(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    i->mipmaps = FIX2INT(newvalue);
    return INT2FIX(i->mipmaps);
}

static VALUE erl_Image_set_format(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    i->format = FIX2INT(newvalue);
    return INT2FIX(i->format);
}

static VALUE erl_Image_format_name(VALUE self)
{
    Image *i = VALUE2Image(self);
    return rb_sprintf("%s", pixel_format_name(i->format));
}

static VALUE erl_Image_frames(VALUE self)
{
    ImageWrap *wrap = VALUE2ImageWrap(self);
    return INT2FIX(wrap->frames);
}

static VALUE erl_Image_frame_data(VALUE self, VALUE frame)
{
    ImageWrap *wrap = VALUE2ImageWrap(self);
    int iframe = NUM2INT(frame);
    if ((iframe + 1) > wrap->frames) {
        rb_raise(rb_eArgError, "Requested frame %d, but image only has %d %s",
                 iframe, wrap->frames, (wrap->frames > 1) ? "frames" : "frame");
    }

    int frame_size = image_frame_size(*wrap->image);

    void *origdata = wrap->image->data;
    wrap->image->data = ((unsigned char *)(wrap->image->data)) + (frame_size * iframe);
    VALUE ret = pixel_data_to_carray(wrap, self);
    wrap->image->data = origdata;
    return ret;
}

static VALUE erl_Image_valid_qmark(VALUE self)
{
    Image *i = VALUE2Image(self);
    if (IsImageValid(*i)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Image_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    UnloadImage(*i);
    return self;
}

static VALUE erl_Image_to_rectangle(VALUE self)
{
    Image *i = VALUE2Image(self);
    Rectangle rec = {
        .x = 0,
        .y = 0,
        .width  = i->width,
        .height = i->height
    };
    return Rectangle2VALUE(rec);
}

static VALUE erl_Image_export(VALUE self, VALUE filename)
{
    Image *i = VALUE2Image(self);
    char *fname = StringValueCStr(filename);
    if (ExportImage(*i, fname)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Image_change_data_format_bang(VALUE self, VALUE newFormat)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageFormat(i, NUM2INT(newFormat));
    return self;
}

static VALUE erl_Image_to_pot_bang(VALUE self, VALUE fill)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    Color *cfill = VALUE2Color(fill);
    ImageToPOT(i, *cfill);
    return self;
}

static VALUE erl_Image_crop_bang(VALUE self, VALUE crop)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    Rectangle *rcrop = VALUE2Rectangle(crop);
    ImageCrop(i, *rcrop);
    return self;
}

static VALUE erl_Image_clear_background_bang(VALUE self, VALUE color)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    Color *c = VALUE2Color(color);
    ImageClearBackground(i, *c);
    return self;
}

static VALUE erl_Image_alpha_crop_bang(VALUE self, VALUE threshold)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageAlphaCrop(i, (float)NUM2DBL(threshold));
    return self;
}

static VALUE erl_Image_alpha_clear_bang(VALUE self, VALUE color, VALUE threshold)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    Color *c = VALUE2Color(color);
    ImageAlphaClear(i, *c, (float)NUM2DBL(threshold));
    return self;
}

static VALUE erl_Image_alpha_mask_bang(VALUE self, VALUE alphaMask)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    Image *m = VALUE2Image(alphaMask);
    ImageAlphaMask(i, *m);
    return self;
}

static VALUE erl_Image_alpha_premultiply_bang(VALUE self)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageAlphaPremultiply(i);
    return self;
}

static VALUE erl_Image_blur_gaussian_bang(VALUE self, VALUE blurResize)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageBlurGaussian(i, NUM2INT(blurResize));
    return self;
}

#if 0
static VALUE erl_Image_kernel_convolution_bang(VALUE self, VALUE )
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageKernelConvolution(i, );
    return self;
}
#endif

static VALUE erl_Image_resize_bang(VALUE self, VALUE newWidth, VALUE newHeight)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageResize(i, NUM2INT(newWidth), NUM2INT(newHeight));
    return self;
}

static VALUE erl_Image_resizeNN_bang(VALUE self, VALUE newWidth, VALUE newHeight)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageResizeNN(i, NUM2INT(newWidth), NUM2INT(newHeight));
    return self;
}

static VALUE erl_Image_resize_canvas_bang(VALUE self, VALUE newWidth, VALUE newHeight, VALUE offsetX, VALUE offsetY, VALUE fill)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    Color *cfill = VALUE2Color(fill);
    ImageResizeCanvas(i,
                      NUM2INT(newWidth),
                      NUM2INT(newHeight),
                      NUM2INT(offsetX),
                      NUM2INT(offsetY),
                      *cfill);
    return self;
}

static VALUE erl_Image_mipmaps_bang(VALUE self)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageMipmaps(i);
    return self;
}

static VALUE erl_Image_dither_bang(VALUE self, VALUE rBpp, VALUE gBpp, VALUE bBpp, VALUE aBpp)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageDither(i,
                NUM2INT(rBpp),
                NUM2INT(gBpp),
                NUM2INT(bBpp),
                NUM2INT(aBpp));
    return self;
}

static VALUE erl_Image_flip_vertical_bang(VALUE self)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageFlipVertical(i);
    return self;
}

static VALUE erl_Image_flip_horizontal_bang(VALUE self)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageFlipHorizontal(i);
    return self;
}

static VALUE erl_Image_rotate_bang(VALUE self, VALUE degrees)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageRotate(i, NUM2INT(degrees));
    return self;
}

static VALUE erl_Image_rotateCW_bang(VALUE self)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageRotateCW(i);
    return self;
}

static VALUE erl_Image_rotateCCW_bang(VALUE self)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageRotateCCW(i);
    return self;
}

static VALUE erl_Image_color_tint_bang(VALUE self, VALUE color)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    Color *c = VALUE2Color(color);
    ImageColorTint(i, *c);
    return self;
}

static VALUE erl_Image_color_invert_bang(VALUE self)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageColorInvert(i);
    return self;
}

static VALUE erl_Image_color_grayscale_bang(VALUE self)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageColorGrayscale(i);
    return self;
}

static VALUE erl_Image_color_contrast_bang(VALUE self, VALUE contrast)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageColorContrast(i, (float)NUM2DBL(contrast));
    return self;
}

static VALUE erl_Image_color_brightness_bang(VALUE self, VALUE brightness)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    ImageColorBrightness(i, NUM2INT(brightness));
    return self;
}

static VALUE erl_Image_color_replace_bang(VALUE self, VALUE color, VALUE replace)
{
    erl_check_frozen(self);
    Image *i = VALUE2Image(self);
    Color *c = VALUE2Color(color);
    Color *r = VALUE2Color(replace);
    ImageColorReplace(i, *c, *r);
    return self;
}

static VALUE erl_Image_get_image_alpha_border_bang(VALUE self, VALUE threshold)
{
    Image *i = VALUE2Image(self);
    GetImageAlphaBorder(*i, (float)NUM2DBL(threshold));
    return self;
}

static VALUE erl_Image_get_color(int argc, VALUE *argv, VALUE self)
{
    Image *i = VALUE2Image(self);
    int x = 0;
    int y = 0;

    switch (argc) {
    case 1:
        VALUE obj = argv[0];
        if (rb_respond_to(obj, erl_x_id) &&
            rb_respond_to(obj, erl_y_id)
        ) {
            VALUE xv = rb_funcall(obj, erl_x_id, 0);
            VALUE yv = rb_funcall(obj, erl_y_id, 0);
            x = NUM2INT(xv);
            y = NUM2INT(yv);
        } else {
            rb_raise(rb_eArgError, "expected single given objec does not respond to :x and :y");
        }
        break;

    case 2:
        x = NUM2INT(argv[0]);
        y = NUM2INT(argv[1]);
        break;

    default:
        rb_raise(rb_eArgError, "wrong number of args (expected 1 or 2)");
        break;
    }

    return Color2VALUE(GetImageColor(*i, x, y));
}

static VALUE erl_Image_class_load(VALUE klass, VALUE filename)
{
    return Image2VALUE(LoadImage(StringValueCStr(filename)));
}

static VALUE erl_Image_class_load_raw(VALUE klass, VALUE filename, VALUE width, VALUE height, VALUE format, VALUE headerSize)
{
    return Image2VALUE(LoadImageRaw(StringValueCStr(filename),
                                    NUM2INT(width),
                                    NUM2INT(height),
                                    NUM2INT(format),
                                    NUM2INT(headerSize)));
}

static VALUE erl_Image_class_load_from_texture(VALUE klass, VALUE texture)
{
    Texture2D *tex = VALUE2Texture2D(texture);
    return Image2VALUE(LoadImageFromTexture(*tex));
}

static VALUE erl_Image_class_load_from_screen(VALUE klass)
{
    return Image2VALUE(LoadImageFromScreen());
}

static VALUE erl_Image_class_load_anim(VALUE klass, VALUE fileName, VALUE frames)
{
    int iframes = GET_MutableInteger(frames);
    Image img = LoadImageAnim(StringValueCStr(fileName), &iframes);
    SET_MutableInteger(frames, iframes);
    return Image2VALUE_multiple_frames(img, iframes);
}


static VALUE erl_Image_class_load_anim_from_memory(VALUE self, VALUE fileType, VALUE fileData, VALUE fileSize, VALUE frames)
{
    int dsize = 0;
    unsigned char *ptr = get_data_pointer_from_value(fileData, fileSize, &dsize);
    int iframes = GET_MutableInteger(frames);
    Image img = LoadImageAnimFromMemory(StringValueCStr(fileType), ptr, dsize, &iframes);
    SET_MutableInteger(frames, iframes);
    return Image2VALUE(img);
}

void Init_easy_raylib_raylib_struct_image(void)
{
    erl_Image_keyword_ids[0] = erl_data_id;
    erl_Image_keyword_ids[1] = erl_width_id;
    erl_Image_keyword_ids[2] = erl_height_id;
    erl_Image_keyword_ids[3] = erl_mipmaps_id;
    erl_Image_keyword_ids[4] = erl_format_id;

    CLASS_TMPL_BASIC_DEFS(Image);

    rb_define_singleton_method(mRaylib_cImage, "load", erl_Image_class_load, 1);
    rb_define_singleton_method(mRaylib_cImage, "load_raw", erl_Image_class_load_raw, 5);
    rb_define_singleton_method(mRaylib_cImage, "load_from_texture", erl_Image_class_load_from_texture, 1);
    rb_define_singleton_method(mRaylib_cImage, "load_from_screen", erl_Image_class_load_from_screen, 0);
    rb_define_singleton_method(mRaylib_cImage, "load_anim", erl_Image_class_load_anim, 2);
    rb_define_singleton_method(mRaylib_cImage, "load_anim_from_memory", erl_Image_class_load_anim_from_memory, 4);

    rb_define_method(mRaylib_cImage, "initialize", erl_Image_initialize, -1);

    rb_define_method(mRaylib_cImage, "data",    erl_Image_get_data, 0);
    rb_define_method(mRaylib_cImage, "width",   erl_Image_get_width, 0);
    rb_define_method(mRaylib_cImage, "height",  erl_Image_get_height, 0);
    rb_define_method(mRaylib_cImage, "mipmaps", erl_Image_get_mipmaps, 0);
    rb_define_method(mRaylib_cImage, "format",  erl_Image_get_format, 0);

    rb_define_method(mRaylib_cImage, "data=",    erl_Image_set_data, 1);
    rb_define_method(mRaylib_cImage, "width=",   erl_Image_set_width, 1);
    rb_define_method(mRaylib_cImage, "height=",  erl_Image_set_height, 1);
    rb_define_method(mRaylib_cImage, "mipmaps=", erl_Image_set_mipmaps, 1);
    rb_define_method(mRaylib_cImage, "format=",  erl_Image_set_format, 1);

    rb_define_method(mRaylib_cImage, "format_name",  erl_Image_format_name, 0);
    rb_define_method(mRaylib_cImage, "frames",  erl_Image_frames, 0);
    rb_define_method(mRaylib_cImage, "frame_data",  erl_Image_frame_data, 1);

    rb_define_method(mRaylib_cImage, "valid?", erl_Image_valid_qmark, 0);
    rb_define_method(mRaylib_cImage, "unload!", erl_Image_unload_bang, 0);
    rb_define_method(mRaylib_cImage, "export", erl_Image_export, 1);

    rb_define_method(mRaylib_cImage, "to_rectangle", erl_Image_to_rectangle, 0);

    rb_define_method(mRaylib_cImage, "clear_background!", erl_Image_clear_background_bang, 1);

    rb_define_method(mRaylib_cImage, "change_data_format!", erl_Image_change_data_format_bang, 1);
    rb_define_method(mRaylib_cImage, "to_pot!", erl_Image_to_pot_bang, 1);
    rb_define_method(mRaylib_cImage, "crop!", erl_Image_crop_bang, 1);
    rb_define_method(mRaylib_cImage, "alpha_crop!", erl_Image_alpha_crop_bang, 1);
    rb_define_method(mRaylib_cImage, "alpha_clear!", erl_Image_alpha_clear_bang, 2);
    rb_define_method(mRaylib_cImage, "alpha_premultiply!", erl_Image_alpha_premultiply_bang, 0);

    rb_define_method(mRaylib_cImage, "blur_gaussian!", erl_Image_blur_gaussian_bang, 1);
    //rb_define_method(mRaylib_cImage, "kernel_convolution!", erl_Image_kernel_convolution_bang, 1);
    rb_define_method(mRaylib_cImage, "resize!", erl_Image_resize_bang, 2);
    rb_define_method(mRaylib_cImage, "resizeNN!", erl_Image_resizeNN_bang, 2);
    rb_define_method(mRaylib_cImage, "resize_canvas!", erl_Image_resize_canvas_bang, 5);

    rb_define_method(mRaylib_cImage, "mipmaps!", erl_Image_mipmaps_bang, 0);
    rb_define_method(mRaylib_cImage, "dither!", erl_Image_dither_bang, 4);

    rb_define_method(mRaylib_cImage, "flip_vertical!", erl_Image_flip_vertical_bang, 0);
    rb_define_method(mRaylib_cImage, "flip_horizontal!", erl_Image_flip_horizontal_bang, 0);
    rb_define_method(mRaylib_cImage, "rotate!", erl_Image_rotate_bang, 1);
    rb_define_method(mRaylib_cImage, "rotateCW!", erl_Image_rotateCW_bang, 0);
    rb_define_method(mRaylib_cImage, "rotateCCW!", erl_Image_rotateCCW_bang, 0);

    rb_define_method(mRaylib_cImage, "color_tint!", erl_Image_color_tint_bang, 1);
    rb_define_method(mRaylib_cImage, "color_invert!", erl_Image_color_invert_bang, 0);
    rb_define_method(mRaylib_cImage, "color_grayscale!", erl_Image_color_grayscale_bang, 0);
    rb_define_method(mRaylib_cImage, "color_contrast!", erl_Image_color_contrast_bang, 1);
    rb_define_method(mRaylib_cImage, "color_brightness!", erl_Image_color_contrast_bang, 1);
    rb_define_method(mRaylib_cImage, "color_replace!", erl_Image_color_replace_bang, 2);

    rb_define_method(mRaylib_cImage, "get_image_alpha_border!", erl_Image_get_image_alpha_border_bang, 1);
    rb_define_method(mRaylib_cImage, "get_color", erl_Image_get_color, -1);
}
