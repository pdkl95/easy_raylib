#include "easy_raylib.h"

static VALUE erl_rlglInit(VALUE self, VALUE width, VALUE height)
{
    rlglInit(NUM2INT(width), NUM2INT(height));
    return Qnil;
}

static VALUE erl_rlglClose(VALUE self)
{
    rlglClose();
    return Qnil;
}

#if 0
static VALUE erl_rlLoadExtensions(VALUE self, VALUE loader)
{
    rlLoadExtensions();
    return Qnil;
}
#endif

#if 0
static VALUE erl_rlGetProcAddress(VALUE self, VALUE procName)
{
    void *address = rlGetProcAddress(StringValueCStr(procName));
    return ;
}
#endif

static VALUE erl_rlGetVersion(VALUE self)
{
    return INT2NUM(rlGetVersion());
}

static VALUE erl_rlSetFramebufferWidth(VALUE self, VALUE width)
{
    rlSetFramebufferWidth(NUM2INT(width));
    return Qnil;
}

static VALUE erl_rlGetFramebufferWidth(VALUE self)
{
    return INT2NUM(rlGetFramebufferWidth());
}

static VALUE erl_rlSetFramebufferHeight(VALUE self, VALUE height)
{
    rlSetFramebufferHeight(NUM2INT(height));
    return Qnil;
}

static VALUE erl_rlGetFramebufferHeight(VALUE self)
{
    return INT2NUM(rlGetFramebufferHeight());
}

static VALUE erl_rlGetTextureIdDefault(VALUE self)
{
    return NUM2UINT(rlGetTextureIdDefault());
}

static VALUE erl_rlGetShaderIdDefault(VALUE self)
{
    return UINT2NUM(rlGetShaderIdDefault());
}

static VALUE erl_rlGetShaderLocsDefault(VALUE self)
{
    int *locs = rlGetShaderLocsDefault();
    VALUE ret = rb_ary_new_capa(RL_MAX_SHADER_LOCATIONS);
    for (int i=0; i<RL_MAX_SHADER_LOCATIONS; i++) {
        rb_ary_store(ret, i, INT2NUM(locs[i]));
    }
    return ret;
}

static VALUE erl_rlLoadRenderBatch(VALUE self, VALUE numBuffers, VALUE bufferElements)
{
    rlRenderBatch batch = rlLoadRenderBatch(NUM2INT(numBuffers), NUM2INT(bufferElements));
    return rlRenderBatch2VALUE(batch);
}

static VALUE erl_rlUnloadRenderBatch(VALUE self, VALUE batch)
{
    rlRenderBatch *rb = VALUE2rlRenderBatch(batch);
    rlUnloadRenderBatch(*rb);
    return Qnil;
}

static VALUE erl_rlDrawRenderBatch(VALUE self, VALUE batch)
{
    rlRenderBatch *rb = VALUE2rlRenderBatch(batch);
    rlDrawRenderBatch(rb);
    return Qnil;
}

static VALUE erl_rlSetRenderBatchActive(VALUE self, VALUE batch)
{
    if (NIL_P(batch)) {
        rlSetRenderBatchActive(NULL);
    } else {
        rlRenderBatch *rb = VALUE2rlRenderBatch(batch);
        rlSetRenderBatchActive(rb);
    }
    return Qnil;
}

static VALUE erl_rlDrawRenderBatchActive(VALUE self)
{
    rlDrawRenderBatchActive();
    return Qnil;
}

static VALUE erl_rlCheckRenderBatchLimit(VALUE self, VALUE vCount)
{
    if (rlCheckRenderBatchLimit(NUM2INT(vCount))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_rlSetTexture(VALUE self, VALUE id)
{
    rlSetTexture(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlLoadVertexArray(VALUE self)
{
    return UINT2NUM(rlLoadVertexArray());
}

static VALUE erl_rlLoadVertexBuffer(VALUE self, VALUE buffer, VALUE size, VALUE dynamic)
{
    carray *ref = VALUE2carray(buffer);
    int required_size = NUM2INT(size);
    int given_size = carray_get_array_size(ref);
    if (given_size < required_size) {
        rb_raise(rb_eArgError, "requested size of %d B data buffer has %d B",
                 required_size, given_size);
    }
    int ret = rlLoadVertexBuffer(carray_get_pointer(ref), required_size, RTEST(dynamic));
    return INT2NUM(ret);
}

static VALUE erl_rlLoadVertexBufferElement(VALUE self, VALUE buffer, VALUE size, VALUE dynamic)
{
    carray *ref = VALUE2carray(buffer);
    int required_size = NUM2INT(size);
    int given_size = carray_get_array_size(ref);
    if (given_size < required_size) {
        rb_raise(rb_eArgError, "requested size of %d B data buffer has %d B",
                 required_size, given_size);
    }
    int ret = rlLoadVertexBufferElement(carray_get_pointer(ref), required_size, RTEST(dynamic));
    return INT2NUM(ret);
}

static VALUE erl_rlUpdateVertexBuffer(VALUE self, VALUE id, VALUE data, VALUE dataSize, VALUE offset)
{
    carray *ref = VALUE2carray(data);
    int required_size = NUM2INT(dataSize);
    int given_size = carray_get_array_size(ref);
    if (given_size < required_size) {
        rb_raise(rb_eArgError, "requested size of %d B data buffer has %d B",
                 required_size, given_size);
    }
    rlUpdateVertexBuffer(NUM2UINT(id),
                         carray_get_pointer(ref),
                         required_size,
                         NUM2INT(offset));
    return Qnil;
}

static VALUE erl_rlUpdateVertexBufferElements(VALUE self, VALUE id, VALUE data, VALUE dataSize, VALUE offset)
{
    carray *ref = VALUE2carray(data);
    int required_size = NUM2INT(dataSize);
    int given_size = carray_get_array_size(ref);
    if (given_size < required_size) {
        rb_raise(rb_eArgError, "requested size of %d B data buffer has %d B",
                 required_size, given_size);
    }
    rlUpdateVertexBufferElements(NUM2UINT(id),
                                 carray_get_pointer(ref),
                                 required_size,
                                 NUM2INT(offset));
    return Qnil;
}

static VALUE erl_rlUnloadVertexArray(VALUE self, VALUE vaoId)
{
    rlUnloadVertexArray(NUM2UINT(vaoId));
    return Qnil;
}

static VALUE erl_rlUnloadVertexBuffer(VALUE self, VALUE vboId)
{
    rlUnloadVertexBuffer(NUM2UINT(vboId));
    return Qnil;
}

static VALUE erl_rlSetVertexAttribute(VALUE self, VALUE index, VALUE compSize, VALUE type, VALUE normalized, VALUE stride, VALUE offset)
{
    rlSetVertexAttribute(NUM2UINT(index),
                         NUM2INT(compSize),
                         NUM2INT(type),
                         RTEST(normalized),
                         NUM2INT(stride),
                         NUM2INT(offset));
    return Qnil;
}

static VALUE erl_rlSetVertexAttributeDivisor(VALUE self, VALUE index, VALUE divisor)
{
    rlSetVertexAttributeDivisor(NUM2UINT(index), NUM2INT(divisor));
    return Qnil;
}

static int rl_shader_attrib_type_TO_shader_uniform_type(int attrib_type)
{
    switch (attrib_type) {
    case RL_SHADER_ATTRIB_FLOAT: return SHADER_UNIFORM_FLOAT;
    case RL_SHADER_ATTRIB_VEC2:  return SHADER_UNIFORM_VEC2;
    case RL_SHADER_ATTRIB_VEC3:  return SHADER_UNIFORM_VEC3;
    case RL_SHADER_ATTRIB_VEC4:  return SHADER_UNIFORM_VEC4;
    default:
        rb_raise(rb_eArgError, "Only RL_SHADER_ATTRIB_{FLOAT,VEC2,VEC3,VEC4} are supported");
    }
}

static VALUE erl_rlSetVertexAttributeDefault(VALUE self, VALUE locIndex, VALUE value, VALUE attribType, VALUE count)
{
    int atype = NUM2INT(attribType);
    int utype = rl_shader_attrib_type_TO_shader_uniform_type(atype);
    float fbuf[4];
    get_uniform_float_pointer(value, utype, fbuf);
    rlSetVertexAttributeDefault(NUM2INT(locIndex),
                                fbuf,
                                atype,
                                NUM2INT(count));
    return Qnil;
}

static VALUE erl_rlDrawVertexArray(VALUE self, VALUE offset, VALUE count)
{
    rlDrawVertexArray(NUM2INT(offset), NUM2INT(count));
    return Qnil;
}

static VALUE erl_rlDrawVertexArrayElements(VALUE self, VALUE offset, VALUE count, VALUE buffer)
{
    int ioffset = NUM2INT(offset);
    int required_count = NUM2INT(count);
    carray *ref = VALUE2UnsignedShort_carray(buffer);
    int given_count = UnsignedShort_carray_get_count(ref);
    unsigned short *ptr = UnsignedShort_carray_get_pointer(ref);
    if (ioffset < 0) {
        ioffset = 0;
    }
    if ((given_count - offset) < required_count) {
        rb_raise(rb_eArgError, "requested count of %d is greater than the data buffer count of %d minus offset of %d",
                 required_count, given_count, ioffset);
    }
    rlDrawVertexArrayElements(ioffset, required_count, ptr);
    return Qnil;
}

static VALUE erl_rlDrawVertexArrayInstanced(VALUE self, VALUE offset, VALUE count, VALUE instances)
{
    rlDrawVertexArrayInstanced(NUM2INT(offset), NUM2INT(count), NUM2INT(instances));
    return Qnil;
}

static VALUE erl_rlDrawVertexArrayElementsInstanced(VALUE self, VALUE offset, VALUE count, VALUE buffer, VALUE instances)
{
    int ioffset = NUM2INT(offset);
    int required_count = NUM2INT(count);
    carray *ref = VALUE2UnsignedShort_carray(buffer);
    int given_count = UnsignedShort_carray_get_count(ref);
    unsigned short *ptr = UnsignedShort_carray_get_pointer(ref);
    if (ioffset < 0) {
        ioffset = 0;
    }
    if ((given_count - offset) < required_count) {
        rb_raise(rb_eArgError, "requested count of %d is greater than the data buffer count of %d minus offset of %d",
                 required_count, given_count, ioffset);
    }
    rlDrawVertexArrayElementsInstanced(ioffset, required_count, ptr, NUM2INT(instances));
    return Qnil;
}

static VALUE erl_rlLoadTexture(VALUE self, VALUE data, VALUE width, VALUE height, VALUE format, VALUE mipmapCount)
{
    void *pdata = NULL;

    if (!NIL_OR_INTZERO_P(data)) {
        carray *ref = VALUE2carray(data);
        pdata = carray_get_pointer(ref);
    }

    unsigned int ret = rlLoadTexture(pdata,
                                     NUM2INT(width),
                                     NUM2INT(height),
                                     NUM2INT(format),
                                     NUM2INT(mipmapCount));
    return UINT2NUM(ret);
}

static VALUE erl_rlLoadTextureDepth(VALUE self, VALUE width, VALUE height, VALUE useRenderBuffer)
{
    return UINT2NUM(rlLoadTextureDepth(NUM2INT(width),NUM2INT(height), RTEST(useRenderBuffer)));
}

static VALUE erl_rlLoadTextureCubemap(VALUE self, VALUE data, VALUE size, VALUE format, VALUE mipmapCount)
{
    void *pdata = NULL;

    if (!NIL_OR_INTZERO_P(data)) {
        carray *ref = VALUE2carray(data);
        int required_size = NUM2INT(size);
        int given_size = carray_get_array_size(ref);
        if (given_size < required_size) {
            rb_raise(rb_eArgError, "requested size of %d B data buffer has %d B",
                     required_size, given_size);
        }
        pdata = carray_get_pointer(ref);
    }
    unsigned int ret = rlLoadTextureCubemap(pdata,
                                            NUM2INT(size),
                                            NUM2INT(format),
                                            NUM2INT(mipmapCount));
    return UINT2NUM(ret);
}

static VALUE erl_rlUpdateTexture(VALUE self, VALUE id, VALUE offsetX, VALUE offsetY, VALUE width, VALUE height, VALUE format, VALUE data)
{
    unsigned char *dataptr = get_data_pointer_no_size_check(data, NULL);

    rlUpdateTexture(NUM2UINT(id),
                    NUM2INT(offsetX),
                    NUM2INT(offsetY),
                    NUM2INT(width),
                    NUM2INT(height),
                    NUM2INT(format),
                    dataptr);
    return Qnil;
}

static VALUE erl_rlGetGlTextureFormats(VALUE self, VALUE format)
{
    unsigned int iglInternalFormat;
    unsigned int iglFormat;
    unsigned int iglType;

    rlGetGlTextureFormats(NUM2INT(format), &iglInternalFormat, &iglFormat, &iglType);

    VALUE ret = rb_hash_new_capa(3);

    static VALUE key_glInternalFormat = Qnil;
    static VALUE key_glFormat = Qnil;
    static VALUE key_glType = Qnil;

    if (key_glInternalFormat == Qnil) {
        key_glInternalFormat = ID2SYM(rb_intern("glInternalFormat"));
    }
    if (key_glFormat == Qnil) {;
        key_glFormat = ID2SYM(rb_intern("glFormat"));
    }
    if (key_glType == Qnil) {
        key_glType = ID2SYM(rb_intern("glType"));
    }
    
    VALUE argv[6] = {
        key_glInternalFormat,
        UINT2NUM(iglInternalFormat),
        key_glFormat,
        UINT2NUM(iglFormat),
        key_glType,
        UINT2NUM(iglType)
    };

    rb_hash_bulk_insert(6, argv, ret);
    
    return ret;
}

static VALUE erl_rlGetPixelFormatName(VALUE self, VALUE format)
{
    const char *name = rlGetPixelFormatName(NUM2UINT(format));
    return rb_str_new_cstr(name);
}

static VALUE erl_rlUnloadTexture(VALUE self, VALUE id)
{
    rlUnloadTexture(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlGenTextureMipmaps(VALUE self, VALUE id, VALUE width, VALUE height, VALUE format)
{
    int mipmaps = 0;
    rlGenTextureMipmaps(NUM2UINT(id),
                        NUM2INT(width),
                        NUM2INT(height),
                        NUM2INT(format),
                        &mipmaps);
    return INT2NUM(mipmaps);
}

#if 0
static VALUE erl_rlReadTexturePixels(VALUE self, VALUE id, VALUE width, VALUE height, VALUE format)
{
    void *pixels = rlReadTexturePixels(NUM2UINT(id),
                                       NUM2INT(width),
                                       NUM2INT(height),
                                       NUM2INT(format));
    return ;
}
#endif

static VALUE erl_rlReadScreenPixels(VALUE self, VALUE width, VALUE height)
{
    int iwidth  = NUM2INT(width);
    int iheight = NUM2INT(height);
    int pixel_count = iwidth * iheight;
    Color *pixels = (Color *)rlReadScreenPixels(iwidth, iheight);
    return CArray_Color_acquire(pixels, pixel_count);
}

static VALUE erl_rlLoadFramebuffer(VALUE self)
{
    return UINT2NUM(rlLoadFramebuffer());
}

static VALUE erl_rlFramebufferAttach(VALUE self, VALUE id, VALUE texId, VALUE attachType, VALUE texType, VALUE mipLevel)
{
    rlFramebufferAttach(NUM2UINT(id),
                        NUM2UINT(texId),
                        NUM2INT(attachType),
                        NUM2INT(texType),
                        NUM2INT(mipLevel));
    return Qnil;
}

static VALUE erl_rlFramebufferComplete(VALUE self, VALUE id)
{
    if (rlFramebufferComplete(NUM2UINT(id))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_rlUnloadFramebuffer(VALUE self, VALUE id)
{
    rlUnloadFramebuffer(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlCopyFramebuffer(VALUE self, VALUE x, VALUE y, VALUE width, VALUE height, VALUE format, VALUE pixels)
{
    unsigned char *dataptr = get_data_pointer_no_size_check(pixels, NULL);

    rlCopyFramebuffer(NUM2INT(x),
                      NUM2INT(y),
                      NUM2INT(width),
                      NUM2INT(height),
                      NUM2INT(format),
                      dataptr);
    return Qnil;
}

static VALUE erl_rlResizeFramebuffer(VALUE self, VALUE width, VALUE height)
{
    rlResizeFramebuffer(NUM2INT(width), NUM2INT(height));
    return Qnil;
}

static VALUE erl_rlLoadShader(VALUE self, VALUE code, VALUE type)
{
    return UINT2NUM(rlLoadShader(StringValueCStr(code), NUM2INT(type)));
}

static VALUE erl_rlLoadShaderProgram(VALUE self, VALUE vsCode, VALUE fsCode)
{
    return UINT2NUM(rlLoadShaderProgram(StringValueCStr(vsCode), StringValueCStr(fsCode)));
}

static VALUE erl_rlLoadShaderProgramEx(VALUE self, VALUE vsId, VALUE fsId)
{
    return UINT2NUM(rlLoadShaderProgramEx(NUM2UINT(vsId), NUM2UINT(fsId)));
}

static VALUE erl_rlLoadShaderProgramCompute(VALUE self, VALUE csId)
{
    return UINT2NUM(rlLoadShaderProgramCompute(NUM2UINT(csId)));
}

static VALUE erl_rlUnloadShader(VALUE self, VALUE id)
{
    rlUnloadShader(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlUnloadShaderProgram(VALUE self, VALUE id)
{
    rlUnloadShaderProgram(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlGetLocationUniform(VALUE self, VALUE id, VALUE uniformName)
{
    return INT2NUM(rlGetLocationUniform(NUM2UINT(id), StringValueCStr(uniformName)));
}

static VALUE erl_rlGetLocationAttrib(VALUE self, VALUE id, VALUE attribName)
{
    return INT2NUM(rlGetLocationAttrib(NUM2UINT(id), StringValueCStr(attribName)));
}

static VALUE erl_rlSetUniform(VALUE self, VALUE locIndex, VALUE value, VALUE uniformType, VALUE count)
{
    void *pvalue = get_uniform_pointer(value, uniformType);
    rlSetUniform(NUM2INT(locIndex),
                 pvalue,
                 NUM2INT(uniformType),
                 NUM2INT(count));
    return Qnil;
}

static VALUE erl_rlSetUniformMatrix(VALUE self, VALUE locIndex, VALUE mat)
{
    Matrix *m = VALUE2Matrix(mat);
    rlSetUniformMatrix(NUM2INT(locIndex), *m);
    return Qnil;
}

static VALUE erl_rlSetUniformMatrices(VALUE self, VALUE locIndex, VALUE mats, VALUE count)
{
    int requested_count = NUM2INT(count);
    carray *mat_array = VALUE2Matrix_carray(mats);
    Matrix *matrices = Matrix_carray_get_pointer(mat_array);
    int given_count  = Matrix_carray_get_count(mat_array);
    if (requested_count > given_count) {
        rb_raise(rb_eArgError, "Requested count of %d is larger than the %d items in the given CArray::Matrix", requested_count, given_count);
    }
    rlSetUniformMatrices(NUM2INT(locIndex), matrices, requested_count);
    return Qnil;
}

static VALUE erl_rlSetUniformSampler(VALUE self, VALUE locIndex, VALUE textureId)
{
    rlSetUniformSampler(NUM2INT(locIndex), NUM2UINT(textureId));
    return Qnil;
}

static VALUE erl_rlSetShader(VALUE self, VALUE id, VALUE locs)
{
    carray *int_arr = VALUE2Int_carray(locs);
    int *plocs = Int_carray_get_pointer(int_arr);
    rlSetShader(NUM2UINT(id), plocs);
    return Qnil;
}

static VALUE erl_rlComputeShaderDispatch(VALUE self, VALUE groupX, VALUE groupY, VALUE groupZ)
{
    rlComputeShaderDispatch(NUM2UINT(groupX), NUM2UINT(groupY), NUM2UINT(groupZ));
    return Qnil;
}

static VALUE erl_rlLoadShaderBuffer(VALUE self, VALUE size, VALUE data, VALUE usageHint)
{
    int dsize = NUM2INT(size);
    unsigned char *ptr = NULL;
    if (!NIL_P(data)) {
        get_data_pointer_from_value(data, size, &dsize);
    }
    return UINT2NUM(rlLoadShaderBuffer(dsize, ptr, NUM2INT(usageHint)));
}

static VALUE erl_rlUnloadShaderBuffer(VALUE self, VALUE ssboId)
{
    rlUnloadShaderBuffer(NUM2UINT(ssboId));
    return Qnil;
}

static VALUE erl_rlUpdateShaderBuffer(VALUE self, VALUE id, VALUE data, VALUE dataSize, VALUE offset)
{
    int ioffset = NUM2INT(offset);
    int dsize = 0;
    unsigned char *ptr = get_data_pointer_from_value_with_offset(data, dataSize, &dsize, ioffset);
    rlUpdateShaderBuffer(NUM2UINT(id), ptr, dsize, ioffset);
    return Qnil;
}

static VALUE erl_rlBindShaderBuffer(VALUE self, VALUE id, VALUE index)
{
    rlBindShaderBuffer(NUM2UINT(id), NUM2UINT(index));
    return Qnil;
}

#if 0
static VALUE erl_rlReadShaderBuffer(VALUE self, VALUE id, VALUE dest, VALUE count, VALUE offset)
{
    rlReadShaderBuffer(NUM2UINT(id),
                       dest,
                       NUM2UINT(count),
                       NUM2UINT(offset));
    return Qnil;
}
#endif

static VALUE erl_rlCopyShaderBuffer(VALUE self, VALUE destId, VALUE srcId, VALUE destOffset, VALUE srcOffset, VALUE count)
{
    rlCopyShaderBuffer(NUM2UINT(destId),
                       NUM2UINT(srcId),
                       NUM2UINT(destOffset),
                       NUM2UINT(srcOffset),
                       NUM2UINT(count));
    return Qnil;
}

static VALUE erl_rlGetShaderBufferSize(VALUE self, VALUE id)
{
    return UINT2NUM(rlGetShaderBufferSize(NUM2UINT(id)));

}

static VALUE erl_rlBindImageTexture(VALUE self, VALUE id, VALUE index, VALUE format, VALUE readonly)
{
    rlBindImageTexture(NUM2UINT(id),
                       NUM2UINT(index),
                       NUM2INT(format),
                       RTEST(readonly));
    return Qnil;
}

static VALUE erl_rlGetMatrixModelview(VALUE self)
{
    Matrix mat = rlGetMatrixModelview();
    return Matrix2VALUE(mat);
}

static VALUE erl_rlGetMatrixProjection(VALUE self)
{
    Matrix mat = rlGetMatrixProjection();
    return Matrix2VALUE(mat);
}

static VALUE erl_rlGetMatrixTransform(VALUE self)
{
    Matrix mat = rlGetMatrixTransform();
    return Matrix2VALUE(mat);
}

static VALUE erl_rlGetMatrixProjectionStereo(VALUE self, VALUE eye)
{
    Matrix mat = rlGetMatrixProjectionStereo(NUM2INT(eye));
    return Matrix2VALUE(mat);
}

static VALUE erl_rlGetMatrixViewOffsetStereo(VALUE self, VALUE eye)
{
    Matrix mat = rlGetMatrixViewOffsetStereo(NUM2INT(eye));
    return Matrix2VALUE(mat);
}

static VALUE erl_rlSetMatrixProjection(VALUE self, VALUE proj)
{
    Matrix *mat = VALUE2Matrix(proj);
    rlSetMatrixProjection(*mat);
    return Qnil;
}

static VALUE erl_rlSetMatrixModelview(VALUE self, VALUE view)
{
    Matrix *mat = VALUE2Matrix(view);
    rlSetMatrixModelview(*mat);
    return Qnil;
}

static VALUE erl_rlSetMatrixProjectionStereo(VALUE self, VALUE right, VALUE left)
{
    Matrix *mright = VALUE2Matrix(right);
    Matrix *mleft  = VALUE2Matrix(left);
    rlSetMatrixProjectionStereo(*mright, *mleft);
    return Qnil;
}

static VALUE erl_rlSetMatrixViewOffsetStereo(VALUE self, VALUE right, VALUE left)
{
    Matrix *mright = VALUE2Matrix(right);
    Matrix *mleft  = VALUE2Matrix(left);
    rlSetMatrixViewOffsetStereo(*mright, *mleft);
    return Qnil;
}

static VALUE erl_rlLoadDrawCube(VALUE self)
{
    rlLoadDrawCube();
    return Qnil;
}

static VALUE erl_rlLoadDrawQuad(VALUE self)
{
    rlLoadDrawQuad();
    return Qnil;
}

void Init_easy_raylib_rlgl_functions_rlgl(void)
{
    W(rlglInit, 2);
    W(rlglClose, 0);
    //W(rlLoadExtensions, 1);
    //W(rlGetProcAddress, 2);
    W(rlGetVersion, 0);
    W(rlSetFramebufferWidth, 1);
    W(rlGetFramebufferWidth, 0);
    W(rlSetFramebufferHeight, 1);
    W(rlGetFramebufferHeight, 0);

    W(rlGetTextureIdDefault, 0);
    W(rlGetShaderIdDefault, 0);
    W(rlGetShaderLocsDefault, 0);

    W(rlLoadRenderBatch, 2);
    W(rlUnloadRenderBatch, 1);
    W(rlDrawRenderBatch, 1);
    W(rlSetRenderBatchActive, 1);
    W(rlDrawRenderBatchActive, 0);
    W(rlCheckRenderBatchLimit, 1);

    W(rlSetTexture, 1);

    W(rlLoadVertexArray, 0);
    W(rlLoadVertexBuffer, 3);
    W(rlLoadVertexBufferElement, 3);
    W(rlUpdateVertexBuffer, 4);
    W(rlUpdateVertexBufferElements, 4);
    W(rlUnloadVertexArray, 1);
    W(rlUnloadVertexBuffer, 1);
    W(rlSetVertexAttribute, 6);
    W(rlSetVertexAttributeDivisor, 2);
    W(rlSetVertexAttributeDefault, 4);
    W(rlDrawVertexArray, 2);
    W(rlDrawVertexArrayElements, 3);
    W(rlDrawVertexArrayInstanced, 3);
    W(rlDrawVertexArrayElementsInstanced, 4);

    W(rlLoadTexture, 5);
    W(rlLoadTextureDepth, 3);
    W(rlLoadTextureCubemap, 4);
    W(rlUpdateTexture, 7);
    W(rlGetGlTextureFormats, 1);
    W(rlGetPixelFormatName, 1);
    W(rlUnloadTexture, 1);
    W(rlGenTextureMipmaps, 4);
    //W(rlReadTexturePixels, 4);
    W(rlReadScreenPixels, 2);

    W(rlLoadFramebuffer, 0);
    W(rlFramebufferAttach, 5);
    W(rlFramebufferComplete, 1);
    W(rlUnloadFramebuffer, 1);
    W(rlCopyFramebuffer, 6);
    W(rlResizeFramebuffer, 2);

    W(rlLoadShader, 2);
    W(rlLoadShaderProgram, 2);
    W(rlLoadShaderProgramEx, 2);
    W(rlLoadShaderProgramCompute, 1);
    W(rlUnloadShader, 1);
    W(rlUnloadShaderProgram, 1);
    W(rlGetLocationUniform, 2);
    W(rlGetLocationAttrib, 2);
    W(rlSetUniform, 4);
    W(rlSetUniformMatrix, 2);
    W(rlSetUniformMatrices, 3);
    W(rlSetUniformSampler, 2);
    W(rlSetShader, 2);

    W(rlComputeShaderDispatch, 3);

    W(rlLoadShaderBuffer, 3);
    W(rlUnloadShaderBuffer, 1);
    W(rlUpdateShaderBuffer, 4);
    W(rlBindShaderBuffer, 2);
    //W(rlReadShaderBuffer, 4);
    W(rlCopyShaderBuffer, 5);
    W(rlGetShaderBufferSize, 1);

    W(rlBindImageTexture, 4);

    W(rlGetMatrixModelview, 0);
    W(rlGetMatrixProjection, 0);
    W(rlGetMatrixTransform, 0);
    W(rlGetMatrixProjectionStereo, 1);
    W(rlGetMatrixViewOffsetStereo, 1);

    W(rlSetMatrixProjection, 1);
    W(rlSetMatrixModelview, 1);
    W(rlSetMatrixProjectionStereo, 2);
    W(rlSetMatrixViewOffsetStereo, 2);

    W(rlLoadDrawCube, 0);
    W(rlLoadDrawQuad, 0);
}
