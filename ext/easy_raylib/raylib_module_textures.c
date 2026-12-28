#include "easy_raylib.h"

/*****************
 * Image loading *
 *****************/

static VALUE erl_LoadImage(VALUE self, VALUE fileName)
{
    Image img = LoadImage(StringValueCStr(fileName));
    return Image2VALUE(img);
}

static VALUE erl_LoadImageRaw(VALUE self, VALUE fileName, VALUE width, VALUE height, VALUE format, VALUE headerSize)
{
    Image img = LoadImageRaw(StringValueCStr(fileName),
                             FIX2INT(width),
                             FIX2INT(height),
                             FIX2INT(format),
                             FIX2INT(headerSize));
    return Image2VALUE(img);
}

static VALUE erl_LoadImageAnim(VALUE self, VALUE fileName, VALUE frames)
{
    int iframes = GET_MutableInteger(frames);
    Image img = LoadImageAnim(StringValueCStr(fileName), &iframes);
    SET_MutableInteger(frames, iframes);
    return Image2VALUE_multiple_frames(img, iframes);
}

static VALUE erl_LoadImageAnimFromMemory(VALUE self, VALUE fileType, VALUE fileData, VALUE fileSize, VALUE frames)
{
    int dsize = 0;
    unsigned char *ptr = get_data_pointer_from_value(fileData, fileSize, &dsize);
    int iframes = GET_MutableInteger(frames);
    Image img = LoadImageAnimFromMemory(StringValueCStr(fileType), ptr, dsize, &iframes);
    SET_MutableInteger(frames, iframes);
    return Image2VALUE(img);
}

static VALUE erl_LoadImageFromMemory(VALUE self, VALUE fileType, VALUE fileData, VALUE fileSize)
{
    int dsize = 0;
    unsigned char *ptr = get_data_pointer_from_value(fileData, fileSize, &dsize);
    Image img = LoadImageFromMemory(StringValueCStr(fileType), ptr, dsize);
    return Image2VALUE(img);
}

static VALUE erl_LoadImageFromTexture(VALUE self, VALUE texture)
{
    Texture *tex = VALUE2Texture2D(texture);
    Image img = LoadImageFromTexture(*tex);
    return Image2VALUE(img);
}

static VALUE erl_LoadImageFromScreen(VALUE self)
{

    Image img = LoadImageFromScreen();
    return Image2VALUE(img);
}

static VALUE erl_IsImageValid(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    if (IsImageValid(*img)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_UnloadImage(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    UnloadImage(*img);
    return Qnil;
}

static VALUE erl_ExportImage(VALUE self, VALUE image, VALUE fileName)
{
    Image *img = VALUE2Image(image);
    if (ExportImage(*img, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_ExportImageToMemory(VALUE self, VALUE image, VALUE fileType, VALUE fileSize)
{
    Image *img = VALUE2Image(image);
    int ifileSize = GET_MutableInteger(fileSize);
    unsigned char *imgmem = ExportImageToMemory(*img, StringValueCStr(fileType), &ifileSize);
    SET_MutableInteger(fileSize, ifileSize);
    VALUE ret = rb_str_new((const char *)imgmem, ifileSize);
    MemFree(imgmem);
    return ret;
}

static VALUE erl_ExportImageAsCode(VALUE self, VALUE image, VALUE fileName)
{
    Image *img = VALUE2Image(image);
    if (ExportImageAsCode(*img, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}


/********************
 * Image generation *
 ********************/

static VALUE erl_GenImageColor(VALUE self, VALUE width, VALUE height, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image img = GenImageColor(FIX2INT(width),
                              FIX2INT(height),
                              *pcolor);
    return Image2VALUE(img);
}

static VALUE erl_GenImageGradientLinear(VALUE self, VALUE width, VALUE height, VALUE direction, VALUE start, VALUE end)
{
    Color *pstart = VALUE2Color(start);
    Color *pend   = VALUE2Color(end);
    Image img = GenImageGradientLinear(FIX2INT(width),
                                       FIX2INT(height),
                                       FIX2INT(direction),
                                       *pstart,
                                       *pend);
    return Image2VALUE(img);
}

static VALUE erl_GenImageGradientRadial(VALUE self, VALUE width, VALUE height, VALUE density, VALUE inner, VALUE outer)
{
    Color *pinner = VALUE2Color(inner);
    Color *pouter = VALUE2Color(outer);
    Image img = GenImageGradientRadial(FIX2INT(width),
                                       FIX2INT(height),
                                       (float)NUM2DBL(density),
                                       *pinner,
                                       *pouter);
    return Image2VALUE(img);
}

static VALUE erl_GenImageGradientSquare(VALUE self, VALUE width, VALUE height, VALUE density, VALUE inner, VALUE outer)
{
    Color *pinner = VALUE2Color(inner);
    Color *pouter = VALUE2Color(outer);
    Image img = GenImageGradientSquare(FIX2INT(width),
                                       FIX2INT(height),
                                       (float)NUM2DBL(density),
                                       *pinner,
                                       *pouter);
    return Image2VALUE(img);
}

static VALUE erl_GenImageChecked(VALUE self, VALUE width, VALUE height, VALUE checksX, VALUE checksY, VALUE col1, VALUE col2)
{
    Color *pcol1 = VALUE2Color(col1);
    Color *pcol2 = VALUE2Color(col2);
    Image img = GenImageChecked(FIX2INT(width),
                                FIX2INT(height),
                                FIX2INT(checksX),
                                FIX2INT(checksY),
                                *pcol1,
                                *pcol2);
    return Image2VALUE(img);
}

static VALUE erl_GenImageWhiteNoise(VALUE self, VALUE width, VALUE height, VALUE factor)
{
    Image img = GenImageWhiteNoise(FIX2INT(width),
                                   FIX2INT(height),
                                   (float)NUM2DBL(factor));
    return Image2VALUE(img);
}

static VALUE erl_GenImagePerlinNoise(VALUE self, VALUE width, VALUE height, VALUE offsetX, VALUE offsetY, VALUE scale)
{
    Image img = GenImagePerlinNoise(FIX2INT(width),
                                    FIX2INT(height),
                                    FIX2INT(offsetX),
                                    FIX2INT(offsetY),
                                    (float)NUM2DBL(scale));
    return Image2VALUE(img);
}

static VALUE erl_GenImageCellular(VALUE self, VALUE width, VALUE height, VALUE tileSize)
{
    Image img = GenImageCellular(FIX2INT(width),
                                 FIX2INT(height),
                                 FIX2INT(tileSize));
    return Image2VALUE(img);
}

static VALUE erl_GenImageText(VALUE self, VALUE width, VALUE height, VALUE text)
{
    Image img = GenImageText(FIX2INT(width),
                             FIX2INT(height),
                             StringValueCStr(text));
    return Image2VALUE(img);
}

/**********************
 * Image manipulation *
 **********************/

static VALUE erl_ImageCopy(VALUE self, VALUE image)
{
    Image *in = VALUE2Image(image);
    Image out = ImageCopy(*in);
    return Image2VALUE(out);
}

static VALUE erl_ImageFromImage(VALUE self, VALUE image, VALUE rec)
{
    Rectangle *rrec = VALUE2Rectangle(rec);
    Image *in = VALUE2Image(image);
    Image out = ImageFromImage(*in, *rrec);
    return Image2VALUE(out);
}

static VALUE erl_ImageFromChannel(VALUE self, VALUE image, VALUE selectedChannel)
{
    Image *in = VALUE2Image(image);
    Image out = ImageFromChannel(*in, FIX2INT(selectedChannel));
    return Image2VALUE(out);
}

static VALUE erl_ImageText(VALUE self, VALUE text, VALUE fontSize, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image out = ImageText(StringValueCStr(text),
                          (float)NUM2DBL(fontSize),
                          *pcolor);
    return Image2VALUE(out);
}

static VALUE erl_ImageTextEx(VALUE self, VALUE font, VALUE text, VALUE fontSize, VALUE spacing, VALUE tint)
{
    Font *pfont = VALUE2Font(font);
    Color *ptint = VALUE2Color(tint);
    Image out = ImageTextEx(*pfont,
                            StringValueCStr(text),
                            (float)NUM2DBL(fontSize),
                            (float)NUM2DBL(spacing),
                            *ptint);
    return Image2VALUE(out);
}

static VALUE erl_ImageFormat(VALUE self, VALUE image, VALUE newFormat)
{
    Image *img = VALUE2Image(image);
    ImageFormat(img, FIX2INT(newFormat));
    return Qnil;
}

static VALUE erl_ImageToPOT(VALUE self, VALUE image, VALUE fill)
{
    Color *pfill = VALUE2Color(fill);
    Image *img = VALUE2Image(image);
    ImageToPOT(img, *pfill);
    return Qnil;
}

static VALUE erl_ImageCrop(VALUE self, VALUE image, VALUE crop)
{
    Rectangle *rcrop = VALUE2Rectangle(crop);
    Image *img = VALUE2Image(image);
    ImageCrop(img, *rcrop);
    return Qnil;
}

static VALUE erl_ImageAlphaCrop(VALUE self, VALUE image, VALUE threshold)
{
    Image *img = VALUE2Image(image);
    ImageAlphaCrop(img, (float)NUM2DBL(threshold));
    return Qnil;
}

static VALUE erl_ImageAlphaClear(VALUE self, VALUE image, VALUE color, VALUE threshold)
{
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(image);
    ImageAlphaClear(img, *pcolor, (float)NUM2DBL(threshold));
    return Qnil;
}

static VALUE erl_ImageAlphaMask(VALUE self, VALUE image, VALUE alphaMask)
{
    Image *img = VALUE2Image(image);
    Image *mask = VALUE2Image(alphaMask);
    ImageAlphaMask(img, *mask);
    return Qnil;
}

static VALUE erl_ImageAlphaPremultiply(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    ImageAlphaPremultiply(img);
    return Qnil;
}

static VALUE erl_ImageBlurGaussian(VALUE self, VALUE image, VALUE blurSize)
{
    Image *img = VALUE2Image(image);
    ImageBlurGaussian(img, NUM2INT(blurSize));
    return Qnil;
}

static VALUE erl_ImageKernelConvolution(VALUE self, VALUE image, VALUE kernel, VALUE kernelSize)
{
    Image *img = VALUE2Image(image);
    int ksize = NUM2INT(kernelSize);
    Check_Type(kernel, T_ARRAY);
    int vcount = RARRAY_LEN(kernel);

    if (ksize < 1) {
        rb_raise(rb_eArgError, "kernelSize must be greater than 0");
    }

    if (vcount < ksize) {
        rb_raise(rb_eArgError, "requested kernelSize is %d, but kernel array only has %d elements", ksize, vcount);
    }

    int req_buf_size = ksize * sizeof(float);

    static int buf_size = 0;
    static int buf_alloc_size = 0;
    static float *buf = NULL;
    if (buf_size < req_buf_size) {
        buf_size = req_buf_size;
        buf_alloc_size = buf_size + 1;
        buf = ERL_REALLOC(buf, sizeof(char) * buf_alloc_size);
    }

    for (int i=0; i<ksize; i++) {
        VALUE entry = rb_ary_entry(kernel, i);
        buf[i] = (float)NUM2DBL(entry);
    }

    ImageKernelConvolution(img, buf, ksize);

    return self;
}

static VALUE erl_ImageResize(VALUE self, VALUE image, VALUE newWidth, VALUE newHeight)
{
    Image *img = VALUE2Image(image);
    ImageResize(img, NUM2INT(newWidth), NUM2INT(newHeight));
    return Qnil;
}

static VALUE erl_ImageResizeNN(VALUE self, VALUE image, VALUE newWidth, VALUE newHeight)
{
    Image *img = VALUE2Image(image);
    ImageResizeNN(img, NUM2INT(newWidth), NUM2INT(newHeight));
    return Qnil;
}

static VALUE erl_ImageResizeCanvas(VALUE self, VALUE image, VALUE newWidth, VALUE newHeight, VALUE offsetX, VALUE offsetY, VALUE fill)
{
    Color *pfill = VALUE2Color(fill);
    Image *img = VALUE2Image(image);
    ImageResizeCanvas(img,
                      NUM2INT(newWidth), NUM2INT(newHeight),
                      NUM2INT(offsetX), NUM2INT(offsetY),
                      *pfill);
    return Qnil;
}

static VALUE erl_ImageMipmaps(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    ImageMipmaps(img);
    return Qnil;
}

static VALUE erl_ImageDither(VALUE self, VALUE image, VALUE rBpp, VALUE gBpp, VALUE bBpp, VALUE aBpp)
{
    Image *img = VALUE2Image(image);
    ImageDither(img,
                NUM2INT(rBpp),
                NUM2INT(gBpp),
                NUM2INT(bBpp),
                NUM2INT(aBpp));
    return Qnil;
}

static VALUE erl_ImageFlipVertical(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    ImageFlipVertical(img);
    return Qnil;
}

static VALUE erl_ImageFlipHorizontal(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    ImageFlipHorizontal(img);
    return Qnil;
}

static VALUE erl_ImageRotate(VALUE self, VALUE image, VALUE degrees)
{
    Image *img = VALUE2Image(image);
    ImageRotate(img, NUM2INT(degrees));
    return Qnil;
}

static VALUE erl_ImageRotateCW(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    ImageRotateCW(img);
    return Qnil;
}

static VALUE erl_ImageRotateCCW(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    ImageRotateCCW(img);
    return Qnil;
}

static VALUE erl_ImageColorTint(VALUE self, VALUE image, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(image);
    ImageColorTint(img, *pcolor);
    return Qnil;
}

static VALUE erl_ImageColorInvert(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    ImageColorInvert(img);
    return Qnil;
}

static VALUE erl_ImageColorGrayscale(VALUE self, VALUE image){
    Image *img = VALUE2Image(image);
    ImageColorGrayscale(img);
    return Qnil;
}

static VALUE erl_ImageColorContrast(VALUE self, VALUE image, VALUE contrast)
{
    Image *img = VALUE2Image(image);
    ImageColorContrast(img, NUM2INT(contrast));
    return Qnil;
}

static VALUE erl_ImageColorBrightness(VALUE self, VALUE image, VALUE brightness)
{
    Image *img = VALUE2Image(image);
    ImageColorBrightness(img, NUM2INT(brightness));
    return Qnil;
}

static VALUE erl_ImageColorReplace(VALUE self, VALUE image, VALUE color, VALUE replace)
{
    Color *pcolor = VALUE2Color(color);
    Color *preplace = VALUE2Color(replace);
    Image *img = VALUE2Image(image);
    ImageColorReplace(img, *pcolor, *preplace);
    return Qnil;
}

static void data_free_UnloadImageColors(struct carray *arr)
{
    UnloadImageColors((Color *)arr->data);
}

static VALUE erl_LoadImageColors(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    int count = img->width * img->height;
    Color *colors = LoadImageColors(*img);
    return CArray_Color_acquire_with_free_func(colors, count, &data_free_UnloadImageColors);
}

static VALUE erl_UnloadImageColors(VALUE self, VALUE colors)
{
    /* do nothing - LoadImageColors() setup GC to call UnloadImageColors() */
    WARN_NOOP_FUNC(UnloadImageColors);
    return Qnil;
}

static void data_free_UnloadImagePalette(struct carray *arr)
{
    UnloadImagePalette((Color *)arr->data);
}

static VALUE erl_LoadImagePalette(VALUE self, VALUE image, VALUE maxPaletteSize, VALUE colorCount)
{
    Image *img = VALUE2Image(image);
    int icolorCount = GET_MutableInteger(colorCount);
    Color *colors = LoadImagePalette(*img, NUM2INT(maxPaletteSize), &icolorCount);
    SET_MutableInteger(colorCount, icolorCount);
    return CArray_Color_acquire_with_free_func(colors, icolorCount, &data_free_UnloadImagePalette);
}

static VALUE erl_UnloadImagePalette(VALUE self, VALUE palette)
{
    /* do nothing - LoadImagePalette() setup GC to call UnloadImagePalette() */
    WARN_NOOP_FUNC(UnloadImagePalette);
    return Qnil;
}

static VALUE erl_GetImageAlphaBorder(VALUE self, VALUE image, VALUE threshold)
{
    Image *in = VALUE2Image(image);
    Rectangle out = GetImageAlphaBorder(*in, (float)NUM2DBL(threshold));
    return Rectangle2VALUE(out);
}

static VALUE erl_GetImageColor(VALUE self, VALUE image, VALUE x, VALUE y)
{
    Image *in = VALUE2Image(image);
    int ix = NUM2INT(x);
    int iy = NUM2INT(y);
    Color out = GetImageColor(*in, ix, iy);
    return Color2VALUE(out);
}

/*****************
 * Image drawing *
 *****************/

static VALUE erl_ImageClearBackground(VALUE self, VALUE image, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(image);
    ImageClearBackground(img, *pcolor);
    return Qnil;
}

/* Pixel */

static VALUE erl_ImageDrawPixel(VALUE self, VALUE image, VALUE posX, VALUE posY, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(image);
    ImageDrawPixel(img, NUM2INT(posX), NUM2INT(posY), *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawPixelV(VALUE self, VALUE image, VALUE position, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Vector2 *vposition = VALUE2Vector2(position);
    Image *img = VALUE2Image(image);
    ImageDrawPixelV(img, *vposition, *pcolor);
    return Qnil;
}

/* Line */

static VALUE erl_ImageDrawLine(VALUE self, VALUE image, VALUE startPosX, VALUE startPosY, VALUE endPosX, VALUE endPosY, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(image);
    ImageDrawLine(img,
                  NUM2INT(startPosX), NUM2INT(startPosY),
                  NUM2INT(endPosX),   NUM2INT(endPosY),
                  *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawLineV(VALUE self, VALUE image, VALUE start, VALUE end, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Vector2 *vstart = VALUE2Vector2(start);
    Vector2 *vend   = VALUE2Vector2(end);
    Image *img = VALUE2Image(image);
    ImageDrawLineV(img, *vstart, *vend, *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawLineEx(VALUE self, VALUE image, VALUE start, VALUE end, VALUE thick, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Vector2 *vstart = VALUE2Vector2(start);
    Vector2 *vend   = VALUE2Vector2(end);
    Image *img = VALUE2Image(image);
    ImageDrawLineEx(img, *vstart, *vend, NUM2INT(thick), *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawLineStrip(VALUE self, VALUE dst, VALUE points, VALUE pointCount, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *idst = VALUE2Image(dst);
    int required_pointCount = NUM2INT(pointCount);
    int given_pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &given_pointCount);
    if (given_pointCount < required_pointCount) {
        rb_raise(rb_eArgError, "required %d pointCount, but points list pnly has %d entries", required_pointCount, given_pointCount);
    }
    ImageDrawLineStrip(idst, pbuf, required_pointCount, *pcolor);
    return Qnil;
}

/* Circle */

static VALUE erl_ImageDrawCircle(VALUE self, VALUE image, VALUE circleX, VALUE circleY, VALUE radius, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(image);
    ImageDrawCircle(img, NUM2INT(circleX), NUM2INT(circleY), NUM2INT(radius), *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawCircleV(VALUE self, VALUE image, VALUE center, VALUE radius, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Vector2 *vcenter = VALUE2Vector2(center);
    Image *img = VALUE2Image(image);
    ImageDrawCircleV(img, *vcenter, NUM2INT(radius), *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawCircleLines(VALUE self, VALUE image, VALUE circleX, VALUE circleY, VALUE radius, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(image);
    ImageDrawCircleLines(img, NUM2INT(circleX), NUM2INT(circleY), NUM2INT(radius), *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawCircleLinesV(VALUE self, VALUE image, VALUE center, VALUE radius, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Vector2 *vcenter = VALUE2Vector2(center);
    Image *img = VALUE2Image(image);
    ImageDrawCircleLinesV(img, *vcenter, NUM2INT(radius), *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawCircleGradient(VALUE self, VALUE dst, VALUE center, VALUE radius, VALUE inner, VALUE outer)
{
    Color *cinner = VALUE2Color(inner);
    Color *couter = VALUE2Color(outer);
    Vector2 *vcenter = VALUE2Vector2(center);
    Image *idst = VALUE2Image(dst);
    ImageDrawCircleGradient(idst, *vcenter, NUM2INT(radius), *cinner, *couter);
    return Qnil;
}

/* Rectangle */

static VALUE erl_ImageDrawRectangle(VALUE self, VALUE dst, VALUE posX, VALUE posY, VALUE width, VALUE height, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *idst = VALUE2Image(dst);
    ImageDrawRectangle(idst,
                       NUM2INT(posX),  NUM2INT(posY),
                       NUM2INT(width), NUM2INT(height),
                       *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawRectangleV(VALUE self, VALUE dst, VALUE position, VALUE size, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Vector2 *vposition = VALUE2Vector2(position);
    Vector2 *vsize     = VALUE2Vector2(size);
    Image *idst = VALUE2Image(dst);
    ImageDrawRectangleV(idst, *vposition, *vsize, *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawRectangleRec(VALUE self, VALUE dst, VALUE rec, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Rectangle *rrec = VALUE2Rectangle(rec);
    Image *idst = VALUE2Image(dst);
    ImageDrawRectangleRec(idst, *rrec, *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawRectanglePro(VALUE self, VALUE dst, VALUE rec, VALUE origin, VALUE rotation, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Rectangle *rrec = VALUE2Rectangle(rec);
    Vector2 *vorigin = VALUE2Vector2(origin);
    Image *idst = VALUE2Image(dst);
    ImageDrawRectanglePro(idst, *rrec, *vorigin, (float)NUM2DBL(rotation), *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawRectangleLines(VALUE self, VALUE dst, VALUE posX, VALUE posY, VALUE width, VALUE height, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(dst);
    ImageDrawRectangleLines(img,
                            NUM2INT(posX),  NUM2INT(posY),
                            NUM2INT(width), NUM2INT(height),
                            *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawRectangleLinesEx(VALUE self, VALUE dst, VALUE rec, VALUE thick, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Rectangle *rrec = VALUE2Rectangle(rec);
    Image *idst = VALUE2Image(dst);
    ImageDrawRectangleLinesEx(idst, *rrec, NUM2INT(thick), *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawRectangleGradientEx(VALUE self, VALUE dst, VALUE rec, VALUE col1, VALUE col2, VALUE col3, VALUE col4)
{
    Color *pcol1 = VALUE2Color(col1);
    Color *pcol2 = VALUE2Color(col2);
    Color *pcol3 = VALUE2Color(col3);
    Color *pcol4 = VALUE2Color(col4);
    Rectangle *rrec = VALUE2Rectangle(rec);
    Image *idst = VALUE2Image(dst);
    ImageDrawRectangleGradientEx(idst, *rrec, *pcol1, *pcol2, *pcol3, *pcol4);
    return Qnil;
}

/* Triangle */

static VALUE erl_ImageDrawTriangle(VALUE self, VALUE image, VALUE v1, VALUE v2, VALUE v3, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    Vector2 *vv3 = VALUE2Vector2(v3);
    Image *img = VALUE2Image(image);
    ImageDrawTriangle(img, *vv1, *vv2, *vv3, *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawTriangleGradient(VALUE self, VALUE image, VALUE v1, VALUE v2, VALUE v3, VALUE c1, VALUE c2, VALUE c3)
{
    Color *pc1 = VALUE2Color(c1);
    Color *pc2 = VALUE2Color(c2);
    Color *pc3 = VALUE2Color(c3);
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    Vector2 *vv3 = VALUE2Vector2(v3);
    Image *img = VALUE2Image(image);
    ImageDrawTriangleGradient(img, *vv1, *vv2, *vv3, *pc1, *pc2, *pc3);
    return Qnil;
}

static VALUE erl_ImageDrawTriangleLines(VALUE self, VALUE image, VALUE v1, VALUE v2, VALUE v3, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Vector2 *vv1 = VALUE2Vector2(v1);
    Vector2 *vv2 = VALUE2Vector2(v2);
    Vector2 *vv3 = VALUE2Vector2(v3);
    Image *img = VALUE2Image(image);
    ImageDrawTriangleLines(img, *vv1, *vv2, *vv3, *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawTriangleFan(VALUE self, VALUE image, VALUE points, VALUE color)
{
    int pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &pointCount);
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(image);
    ImageDrawTriangleFan(img, pbuf, pointCount, *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawTriangleStrip(VALUE self, VALUE image, VALUE points, VALUE color)
{
    int pointCount;
    Vector2 *pbuf = erl_gather_Vector2_array(points, &pointCount);
    Color *pcolor = VALUE2Color(color);
    Image *img = VALUE2Image(image);
    ImageDrawTriangleStrip(img, pbuf, pointCount, *pcolor);
    return Qnil;
}

/* misc */

static VALUE erl_ImageDrawImage(VALUE self, VALUE dst, VALUE src, VALUE posX, VALUE posY, VALUE tint)
{
    Image *pdst = VALUE2Image(dst);
    Image *psrc = VALUE2Image(src);
    Color *ptint = VALUE2Color(tint);
    ImageDrawImage(pdst, *psrc, (float)NUM2DBL(posX), (float)NUM2DBL(posY), *ptint);
    return Qnil;
}

static VALUE erl_ImageDrawImageEx(VALUE self, VALUE dst, VALUE src, VALUE position, VALUE rotation, VALUE scale, VALUE tint)
{
    Image *pdst = VALUE2Image(dst);
    Image *psrc = VALUE2Image(src);
    Vector2 *vposition = VALUE2Vector2(position);
    Color *ptint = VALUE2Color(tint);
    ImageDrawImageEx(pdst, *psrc, *vposition, (float)NUM2DBL(rotation), (float)NUM2DBL(scale), *ptint);
    return Qnil;
}

static VALUE erl_ImageDrawImageRec(VALUE self, VALUE dst, VALUE src, VALUE srcRect, VALUE position, VALUE tint)
{
    Image *pdst = VALUE2Image(dst);
    Image *psrc = VALUE2Image(src);
    Rectangle *rsrcRect = VALUE2Rectangle(srcRect);
    Vector2 *vposition = VALUE2Vector2(position);
    Color *ptint = VALUE2Color(tint);
    ImageDrawImageRec(pdst, *psrc, *rsrcRect, *vposition, *ptint);
    return Qnil;
}

static VALUE erl_ImageDrawImagePro(VALUE self, VALUE dst, VALUE src, VALUE srcRect, VALUE dstRect, VALUE origin, VALUE rotation, VALUE tint)
{
    Image *pdst = VALUE2Image(dst);
    Image *psrc = VALUE2Image(src);
    Rectangle *rsrcRect = VALUE2Rectangle(srcRect);
    Rectangle *rdstRect = VALUE2Rectangle(dstRect);
    Vector2 *vorigin = VALUE2Vector2(origin);
    Color *ptint = VALUE2Color(tint);
    ImageDrawImagePro(pdst, *psrc, *rsrcRect, *rdstRect, *vorigin, (float)NUM2DBL(rotation), *ptint);
    return Qnil;
}

static VALUE erl_ImageDrawText(VALUE self, VALUE dst, VALUE text, VALUE posX, VALUE posY, VALUE fontSize, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Image *pdst = VALUE2Image(dst);
    ImageDrawText(pdst,
                  StringValueCStr(text),
                  NUM2INT(posX),
                  NUM2INT(posY),
                  NUM2INT(fontSize),
                  *pcolor);
    return Qnil;
}

static VALUE erl_ImageDrawTextEx(VALUE self, VALUE dst, VALUE font, VALUE text, VALUE position, VALUE fontSize, VALUE spacing, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Font *pfont = VALUE2Font(font);
    Vector2 *vposition = VALUE2Vector2(position);
    Image *pdst = VALUE2Image(dst);
    ImageDrawTextEx(pdst,
                    *pfont,
                    StringValueCStr(text),
                    *vposition,
                    (float)NUM2DBL(fontSize),
                    (float)NUM2DBL(spacing),
                    *pcolor);
    return Qnil;
}

/*******************
 * Texture loading *
 *******************/

static VALUE erl_LoadTexture(VALUE self, VALUE fileName)
{
    Texture2D tex = LoadTexture(StringValueCStr(fileName));
    return Texture2D2VALUE(tex);
}

static VALUE erl_LoadTextureFromImage(VALUE self, VALUE image)
{
    Image *img = VALUE2Image(image);
    Texture2D tex = LoadTextureFromImage(*img);
    return Texture2D2VALUE(tex);
}

static VALUE erl_LoadTextureCubemap(VALUE self, VALUE image, VALUE layout)
{
    Image *img = VALUE2Image(image);
    Texture2D tex = LoadTextureCubemap(*img, FIX2INT(layout));
    return Texture2D2VALUE(tex);
}

static VALUE erl_LoadRenderTexture(VALUE self, VALUE width, VALUE height)
{
    RenderTexture2D rt = LoadRenderTexture(NUM2INT(width), NUM2INT(height));
    return RenderTexture2D2VALUE(rt);
}

static VALUE erl_LoadRenderTextureEx(VALUE self, VALUE width, VALUE height, VALUE format)
{
    RenderTexture2D rt = LoadRenderTextureEx(NUM2INT(width), NUM2INT(height), NUM2INT(format));
    return RenderTexture2D2VALUE(rt);
}

static VALUE erl_IsTextureValid(VALUE self, VALUE texture)
{
    Texture2D *tex = VALUE2Texture2D(texture);;
    if (IsTextureValid(*tex)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_UnloadTexture(VALUE self, VALUE texture)
{
    Texture2D *tex = VALUE2Texture2D(texture);
    UnloadTexture(*tex);
    return Qnil;
}

static VALUE erl_IsRenderTextureValid(VALUE self, VALUE target)
{
    RenderTexture2D *ptarget = VALUE2RenderTexture2D(target);;
    if (IsRenderTextureValid(*ptarget)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_UnloadRenderTexture(VALUE self, VALUE target)
{
    RenderTexture2D *t = VALUE2RenderTexture2D(target);
    UnloadRenderTexture(*t);
    return Qnil;
}

static VALUE erl_UpdateTexture(VALUE self, VALUE texture, VALUE pixels)
{
    Texture2D *tex = VALUE2Texture2D(texture);
    Color *c = (Color *)get_data_pointer_from_value(pixels, -1, NULL);
    if (!c) {
        if (TYPE(pixels) == T_ARRAY) {
            c = erl_gather_Color_array(pixels, NULL);
        } else {
            rb_raise(rb_eTypeError, "invalid type for %+"PRIsVALUE"; expected CArray, Array[Color], or binary String", pixels);
        }
    }
    UpdateTexture(*tex, c);
    return Qnil;
}

static VALUE erl_UpdateTextureRec(VALUE self, VALUE texture, VALUE rec, VALUE pixels)
{
    Texture2D *tex = VALUE2Texture2D(texture);
    Rectangle *rrec = VALUE2Rectangle(rec);
    Color *c = (Color *)get_data_pointer_from_value(pixels, -1, NULL);
    if (!c) {
        if (TYPE(pixels) == T_ARRAY) {
            c = erl_gather_Color_array(pixels, NULL);
        } else {
            rb_raise(rb_eTypeError, "invalid type for %+"PRIsVALUE"; expected CArray, Array[Color], or binary String", pixels);
        }
    }
    UpdateTextureRec(*tex, *rrec, c);
    return Qnil;
}

/*************************
 * Texture configuration *
 *************************/

static VALUE erl_GenTextureMipmaps(VALUE self, VALUE texture)
{
    Texture2D *tex = VALUE2Texture2D(texture);;
    GenTextureMipmaps(tex);
    return Qnil;
}

static VALUE erl_SetTextureFilter(VALUE self, VALUE texture, VALUE filter)
{
    Texture2D *tex = VALUE2Texture2D(texture);;
    SetTextureFilter(*tex, FIX2INT(filter));
    return Qnil;
}

static VALUE erl_SetTextureWrap(VALUE self, VALUE texture, VALUE wrap)
{
    Texture2D *tex = VALUE2Texture2D(texture);;
    SetTextureWrap(*tex, FIX2INT(wrap));
    return Qnil;
}

/*******************
 * Texture drawing *
 *******************/

static VALUE erl_DrawTexture(VALUE self, VALUE texture, VALUE posX, VALUE posY, VALUE color)
{
    Color *pcolor = VALUE2Color(color);
    Texture2D *tex = VALUE2Texture2D(texture);;
    DrawTexture(*tex,
                FIX2INT(posX),
                FIX2INT(posY),
                *pcolor);
    return Qnil;
}

static VALUE erl_DrawTextureV(VALUE self, VALUE texture, VALUE position, VALUE color)
{
    Vector2 *vposition = VALUE2Vector2(position);
    Color *pcolor = VALUE2Color(color);
    Texture2D *tex = VALUE2Texture2D(texture);;
    DrawTextureV(*tex,
                 *vposition,
                 *pcolor);
    return Qnil;
}

static VALUE erl_DrawTextureEx(VALUE self, VALUE texture, VALUE position, VALUE rotation, VALUE scale, VALUE tint)
{
    Vector2 *vposition = VALUE2Vector2(position);
    Color *ptint = VALUE2Color(tint);
    Texture2D *tex = VALUE2Texture2D(texture);;
    DrawTextureEx(*tex,
                  *vposition,
                  (float)NUM2DBL(rotation),
                  (float)NUM2DBL(scale),
                  *ptint);
    return Qnil;
}

static VALUE erl_DrawTextureRec(VALUE self, VALUE texture, VALUE source, VALUE position, VALUE tint)
{
    Rectangle *rsource = VALUE2Rectangle(source);
    Vector2 *vposition = VALUE2Vector2(position);
    Color *ptint = VALUE2Color(tint);
    Texture2D *tex = VALUE2Texture2D(texture);;
    DrawTextureRec(*tex,
                   *rsource,
                   *vposition,
                   *ptint);
    return Qnil;
}

static VALUE erl_DrawTexturePro(VALUE self, VALUE texture, VALUE source, VALUE dest, VALUE origin, VALUE rotation, VALUE tint)
{
    Rectangle *rsource = VALUE2Rectangle(source);
    Rectangle *rdest = VALUE2Rectangle(dest);
    Vector2 *vorigin = VALUE2Vector2(origin);
    Color *ptint = VALUE2Color(tint);
    Texture2D *tex = VALUE2Texture2D(texture);;
    DrawTexturePro(*tex,
                   *rsource,
                   *rdest,
                   *vorigin,
                   (float)NUM2DBL(rotation),
                   *ptint);
    return Qnil;
}

static VALUE erl_DrawTextureNPatch(VALUE self, VALUE texture, VALUE nPatchInfo, VALUE dest, VALUE origin, VALUE rotation, VALUE tint)
{
    NPatchInfo *npi = VALUE2NPatchInfo(nPatchInfo);
    Rectangle *rdest = VALUE2Rectangle(dest);
    Vector2 *vorigin = VALUE2Vector2(origin);
    Color *ptint = VALUE2Color(tint);
    Texture2D *tex = VALUE2Texture2D(texture);;
    DrawTextureNPatch(*tex,
                      *npi,
                      *rdest,
                      *vorigin,
                      NUM2DBL(rotation),
                      *ptint);
    return Qnil;
}

/***************
 * Color/pixel *
 ***************/

static VALUE erl_ColorIsEqual(VALUE self, VALUE col1, VALUE col2)
{
    Color *pcol1 = VALUE2Color(col1);
    Color *pcol2 = VALUE2Color(col2);
    if (ColorIsEqual(*pcol1, *pcol2)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Fade(VALUE self, VALUE color, VALUE alpha)
{
    Color *in = VALUE2Color(color);
    Color out = Fade(*in, (float)NUM2DBL(alpha));
    return Color2VALUE(out);
}

static VALUE erl_ColorToInt(VALUE self, VALUE color)
{
    Color *in = VALUE2Color(color);
    int out = ColorToInt(*in);
    return INT2NUM(out);
}

static VALUE erl_ColorNormalize(VALUE self, VALUE color)
{
    Color *in = VALUE2Color(color);
    Vector4 out = ColorNormalize(*in);
    return Vector42VALUE(out);
}

static VALUE erl_ColorFromNormalized(VALUE self, VALUE normalized)
{
    Vector4 *in = VALUE2Vector4(normalized);
    Color out = ColorFromNormalized(*in);
    return Color2VALUE(out);
}

static VALUE erl_ColorToHSV(VALUE self, VALUE color)
{
    Color *in = VALUE2Color(color);
    Vector3 out = ColorToHSV(*in);
    return Vector32VALUE(out);
}

static VALUE erl_ColorFromHSV(VALUE self, VALUE hue, VALUE saturation, VALUE value)
{
    Color out = ColorFromHSV((float)NUM2DBL(hue),
                             (float)NUM2DBL(saturation),
                             (float)NUM2DBL(value));
    return Color2VALUE(out);
}

static VALUE erl_ColorTint(VALUE self, VALUE color, VALUE tint)
{
    Color *pcolor = VALUE2Color(color);
    Color *ptint = VALUE2Color(tint);
    Color out = ColorTint(*pcolor, *ptint);
    return Color2VALUE(out);
}

static VALUE erl_ColorBrightness(VALUE self, VALUE color, VALUE factor)
{
    Color *in = VALUE2Color(color);
    Color out = ColorBrightness(*in, (float)NUM2DBL(factor));
    return Color2VALUE(out);
}

static VALUE erl_ColorContrast(VALUE self, VALUE color, VALUE contrast)
{
    Color *in = VALUE2Color(color);
    Color out = ColorContrast(*in, NUM2INT(contrast));
    return Color2VALUE(out);
}

static VALUE erl_ColorAlpha(VALUE self, VALUE color, VALUE alpha)
{
    Color *in = VALUE2Color(color);
    Color out = ColorAlpha(*in, (float)NUM2DBL(alpha));
    return Color2VALUE(out);
}

static VALUE erl_ColorAlphaBlend(VALUE self, VALUE dst, VALUE src, VALUE tint)
{
    Color *psrc  = VALUE2Color(src);
    Color *pdst  = VALUE2Color(dst);
    Color *ptint = VALUE2Color(tint);
    Color out = ColorAlphaBlend(*psrc, *pdst, *ptint);
    return Color2VALUE(out);
}

static VALUE erl_ColorLerp(VALUE self, VALUE color1, VALUE color2, VALUE factor)
{
    Color *pcolor1 = VALUE2Color(color1);
    Color *pcolor2 = VALUE2Color(color2);
    Color out = ColorLerp(*pcolor1, *pcolor2, (float)NUM2DBL(factor));
    return Color2VALUE(out);
}

static VALUE erl_GetColor(VALUE self, VALUE hexValue)
{
    Color out = GetColor(NUM2UINT(hexValue));
    return Color2VALUE(out);
}

#if 0
static VALUE erl_GetPixelColor(VALUE self, VALUE srcPtr, VALUE format)
{
    Color *in = VALUE2Color(color);
    Color out = GetPixelColor(*in, );
    return Color2VALUE(out);
}

static VALUE erl_SetPixelColor(VALUE self, VALUE dstPtr, VALUE color, VALUE format)
{
    Color *in = VALUE2Color(color);
    Color out = SetPixelColor(*in, );
    return Qnul;
}
#endif


static VALUE erl_GetPixelDataSize(VALUE self, VALUE width, VALUE height, VALUE format)
{
    int out = GetPixelDataSize(NUM2INT(width),
                               NUM2INT(height),
                               NUM2INT(format));
    return INT2NUM(out);
}

/***********************************************************/

void Init_easy_raylib_module_textures(void)
{
    /* Image loading */
    W(LoadImage, 1);
    W(LoadImageRaw, 5);
    W(LoadImageAnim, 2);
    W(LoadImageAnimFromMemory, 4);
    W(LoadImageFromMemory, 3);
    W(LoadImageFromTexture, 1);
    W(LoadImageFromScreen, 0);
    W(IsImageValid, 1);
    W(UnloadImage, 1);
    W(ExportImage, 2);
    W(ExportImageToMemory, 3);
    W(ExportImageAsCode, 2);

    /* Image generation */
    W(GenImageColor, 3);
    W(GenImageGradientLinear, 5);
    W(GenImageGradientRadial, 5);
    W(GenImageGradientSquare, 5);
    W(GenImageChecked, 6);
    W(GenImageWhiteNoise, 3);
    W(GenImagePerlinNoise, 5);
    W(GenImageCellular, 3);
    W(GenImageText, 3);

    /* Image manipulation */
    W(ImageCopy, 1);
    W(ImageFromImage, 2);
    W(ImageFromChannel, 2);
    W(ImageText, 3);
    W(ImageTextEx, 5);
    W(ImageFormat, 2);
    W(ImageToPOT, 2);
    W(ImageCrop, 2);
    W(ImageAlphaCrop, 2);
    W(ImageAlphaClear, 3);
    W(ImageAlphaMask, 2);
    W(ImageAlphaPremultiply, 1);
    W(ImageBlurGaussian, 2);
    W(ImageKernelConvolution, 3);
    W(ImageResize, 3);
    W(ImageResizeNN, 3);
    W(ImageResizeCanvas, 6);
    W(ImageMipmaps, 1);
    W(ImageDither, 5);
    W(ImageFlipVertical, 1);
    W(ImageFlipHorizontal, 1);
    W(ImageRotate, 2);
    W(ImageRotateCW, 1);
    W(ImageRotateCCW, 1);
    W(ImageColorTint, 2);
    W(ImageColorInvert, 1);
    W(ImageColorGrayscale, 1);
    W(ImageColorContrast, 2);
    W(ImageColorBrightness, 2);
    W(ImageColorReplace, 3);

    W(LoadImageColors, 1);
    W(LoadImagePalette, 3);
    W(UnloadImageColors, 1);
    W(UnloadImagePalette, 1);
    W(GetImageAlphaBorder, 2);
    W(GetImageColor, 3);

    /* Image drawing */
    W(ImageClearBackground, 2);
    W(ImageDrawPixel, 4);
    W(ImageDrawPixelV, 3);
    W(ImageDrawLine, 6);
    W(ImageDrawLineV, 4);
    W(ImageDrawLineEx, 5);
    W(ImageDrawLineStrip, 4);
    W(ImageDrawCircle, 5);
    W(ImageDrawCircleV, 4);
    W(ImageDrawCircleLines, 5);
    W(ImageDrawCircleLinesV, 4);
    W(ImageDrawCircleGradient, 5);
    W(ImageDrawRectangle, 6);
    W(ImageDrawRectangleV, 4);
    W(ImageDrawRectangleRec, 3);
    W(ImageDrawRectangleLines, 6);
    W(ImageDrawRectangleLinesEx, 4);
    W(ImageDrawRectangleGradientEx, 6);
    W(ImageDrawTriangle, 5);
    W(ImageDrawTriangleGradient, 7);
    W(ImageDrawTriangleLines, 5);
    W(ImageDrawTriangleFan, 3);
    W(ImageDrawTriangleStrip, 3);
    W(ImageDrawImage, 5);
    W(ImageDrawImageEx, 6);
    W(ImageDrawImageRec, 5);
    W(ImageDrawImagePro, 7);
    W(ImageDrawText, 6);
    W(ImageDrawTextEx, 7);

    /* Texture loading */
    W(LoadTexture, 1);
    W(LoadTextureFromImage, 1);
    W(LoadTextureCubemap, 2);
    W(LoadRenderTexture, 2);
    W(LoadRenderTextureEx, 3);
    W(IsTextureValid, 1);
    W(UnloadTexture, 1);
    W(IsRenderTextureValid, 1);
    W(UnloadRenderTexture, 1);
    W(UpdateTexture, 2);
    W(UpdateTextureRec, 3);

    /* Texture configuration */
    W(GenTextureMipmaps, 1);
    W(SetTextureFilter, 2);
    W(SetTextureWrap, 2);

    /* Texture drawing */
    W(DrawTexture, 4);
    W(DrawTextureV, 3);
    W(DrawTextureEx, 5);
    W(DrawTextureRec, 4);
    W(DrawTexturePro, 6);
    W(DrawTextureNPatch, 6);

    /* Color/pixel */
    W(ColorIsEqual, 2);
    W(Fade, 2);
    W(ColorToInt, 1);
    W(ColorNormalize, 1);
    W(ColorFromNormalized, 1);
    W(ColorToHSV, 1);
    W(ColorFromHSV, 3);
    W(ColorTint, 2);
    W(ColorBrightness, 2);
    W(ColorContrast, 2);
    W(ColorAlpha, 2);
    W(ColorAlphaBlend, 3);
    W(ColorLerp, 3);
    W(GetColor, 1);
    //W(GetPixelColor, 2);
    //W(SetPixelColor, 2);
    W(GetPixelDataSize, 3);
}
