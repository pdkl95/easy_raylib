#include "easy_raylib.h"

static VALUE erl_rlMatrixMode(VALUE self, VALUE mode)
{
    rlMatrixMode(NUM2INT(mode));
    return Qnil;
}

static VALUE erl_rlPushMatrix(VALUE self)
{
    rlPushMatrix();
    return Qnil;
}

static VALUE erl_rlPopMatrix(VALUE self)
{
    rlPopMatrix();
    return Qnil;
}

static VALUE erl_rlLoadIdentity(VALUE self)
{
    rlLoadIdentity();
    return Qnil;
}

static VALUE erl_rlTranslatef(VALUE self, VALUE x, VALUE y, VALUE z)
{
    rlTranslatef((float)NUM2DBL(x), (float)NUM2DBL(y), (float)NUM2DBL(z));
    return Qnil;
}

static VALUE erl_rlRotatef(VALUE self, VALUE angle, VALUE x, VALUE y, VALUE z)
{
    rlRotatef((float)NUM2DBL(angle), (float)NUM2DBL(x), (float)NUM2DBL(y), (float)NUM2DBL(z));
    return Qnil;
}

static VALUE erl_rlScalef(VALUE self, VALUE x, VALUE y, VALUE z)
{
    rlScalef((float)NUM2DBL(x), (float)NUM2DBL(y), (float)NUM2DBL(z));
    return Qnil;
}

static VALUE erl_rlMultMatrixf(VALUE self, VALUE matf)
{
    if (rb_obj_is_kind_of(matf, mRaylib_cMatrix)) {
        Matrix *m = VALUE2Matrix(matf);
        float f[16] = {
            m->m0,
            m->m1,
            m->m2,
            m->m3,
            m->m4,
            m->m5,
            m->m6,
            m->m7,
            m->m8,
            m->m9,
            m->m10,
            m->m11,
            m->m12,
            m->m13,
            m->m14,
            m->m15
        };
        rlMultMatrixf(f);

    } else if (is_carray_Float(matf)) {
        carray *arr = VALUE2Float_carray(matf);
        float *f = Float_carray_get_pointer(arr);
        rlMultMatrixf(f);

    } else if (TYPE(matf) == T_ARRAY) {
        float f[16] = {
            (float)NUM2DBL(rb_ary_entry(matf, 0)),
            (float)NUM2DBL(rb_ary_entry(matf, 1)),
            (float)NUM2DBL(rb_ary_entry(matf, 2)),
            (float)NUM2DBL(rb_ary_entry(matf, 3)),
            (float)NUM2DBL(rb_ary_entry(matf, 4)),
            (float)NUM2DBL(rb_ary_entry(matf, 5)),
            (float)NUM2DBL(rb_ary_entry(matf, 6)),
            (float)NUM2DBL(rb_ary_entry(matf, 7)),
            (float)NUM2DBL(rb_ary_entry(matf, 8)),
            (float)NUM2DBL(rb_ary_entry(matf, 9)),
            (float)NUM2DBL(rb_ary_entry(matf, 10)),
            (float)NUM2DBL(rb_ary_entry(matf, 11)),
            (float)NUM2DBL(rb_ary_entry(matf, 12)),
            (float)NUM2DBL(rb_ary_entry(matf, 13)),
            (float)NUM2DBL(rb_ary_entry(matf, 14)),
            (float)NUM2DBL(rb_ary_entry(matf, 15))
        };
        rlMultMatrixf(f);

    } else {
        rb_raise(rb_eTypeError, "invalid type; expected Matrix or Array of Float");
    }

    return Qnil;
}

static VALUE erl_rlFrustum(VALUE self, VALUE left, VALUE right, VALUE bottom, VALUE top, VALUE znear, VALUE zfar)
{
    rlFrustum(NUM2INT(left),
              NUM2INT(right),
              NUM2INT(bottom),
              NUM2INT(top),
              NUM2INT(znear),
              NUM2INT(zfar));
    return Qnil;
}

static VALUE erl_rlOrtho(VALUE self, VALUE left, VALUE right, VALUE bottom, VALUE top, VALUE znear, VALUE zfar)
{
    rlOrtho(NUM2INT(left),
            NUM2INT(right),
            NUM2INT(bottom),
            NUM2INT(top),
            NUM2INT(znear),
            NUM2INT(zfar));
    return Qnil;
}

static VALUE erl_rlViewport(VALUE self, VALUE x, VALUE y, VALUE width, VALUE height)
{
    rlViewport(NUM2INT(x),
               NUM2INT(y),
               NUM2INT(width),
               NUM2INT(height));
    return Qnil;
}

static VALUE erl_rlSetClipPlanes(VALUE self, VALUE nearPlane, VALUE farPlane)
{
    rlSetClipPlanes(NUM2DBL(nearPlane),
                    NUM2DBL(farPlane));
    return Qnil;
}

static VALUE erl_rlGetCullDistanceNear(VALUE self){
    return DBL2NUM(rlGetCullDistanceNear());
}

static VALUE erl_rlGetCullDistanceFar(VALUE self){
    return DBL2NUM(rlGetCullDistanceFar());
}

static VALUE erl_rlBegin(VALUE self, VALUE mode)
{
    rlBegin(NUM2INT(mode));
    return Qnil;
}

static VALUE erl_rlEnd(VALUE self)
{
    rlEnd();
    return Qnil;
}

static VALUE erl_rlVertex2i(VALUE self, VALUE x, VALUE y)
{
    rlVertex2i(NUM2INT(x), NUM2INT(y));
    return Qnil;
}

static VALUE erl_rlVertex2f(VALUE self, VALUE x, VALUE y)
{
    rlVertex2f((float)NUM2DBL(x), (float)NUM2DBL(y));
    return Qnil;
}

static VALUE erl_rlVertex3f(VALUE self, VALUE x, VALUE y, VALUE z)
{
    rlVertex3f((float)NUM2DBL(x), (float)NUM2DBL(y), (float)NUM2DBL(z));
    return Qnil;
}

static VALUE erl_rlTexCoord2f(VALUE self, VALUE x, VALUE y)
{
    rlTexCoord2f((float)NUM2DBL(x), (float)NUM2DBL(y));
    return Qnil;
}

static VALUE erl_rlNormal3f(VALUE self, VALUE x, VALUE y, VALUE z)
{
    rlNormal3f((float)NUM2DBL(x), (float)NUM2DBL(y), (float)NUM2DBL(z));
    return Qnil;
}

static VALUE erl_rlColor4ub(VALUE self, VALUE r, VALUE g, VALUE b, VALUE a)
{
    rlColor4ub((unsigned char)NUM2UINT(r), (unsigned char)NUM2UINT(g), (unsigned char)NUM2UINT(b), (unsigned char)NUM2UINT(a));
    return Qnil;
}

static VALUE erl_rlColor3f(VALUE self, VALUE x, VALUE y, VALUE z)
{
    rlColor3f((float)NUM2DBL(x), (float)NUM2DBL(y), (float)NUM2DBL(z));
    return Qnil;
}

static VALUE erl_rlColor4f(VALUE self, VALUE x, VALUE y, VALUE z, VALUE w)
{
    rlColor4f((float)NUM2DBL(x), (float)NUM2DBL(y), (float)NUM2DBL(z), (float)NUM2DBL(w));
    return Qnil;
}

static VALUE erl_rlEnableVertexArray(VALUE self, VALUE vaoId)
{
    if (rlEnableVertexArray(NUM2UINT(vaoId))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_rlDisableVertexArray(VALUE self)
{
    rlDisableVertexArray();
    return Qnil;
}

static VALUE erl_rlEnableVertexBuffer(VALUE self, VALUE id)
{
    rlEnableVertexBuffer(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlDisableVertexBuffer(VALUE self)
{
    rlDisableVertexBuffer();
    return Qnil;
}

static VALUE erl_rlEnableVertexBufferElement(VALUE self, VALUE id)
{
    rlEnableVertexBufferElement(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlDisableVertexBufferElement(VALUE self)
{
    rlDisableVertexBufferElement();
    return Qnil;
}

static VALUE erl_rlEnableVertexAttribute(VALUE self, VALUE index)
{
    rlEnableVertexAttribute(NUM2UINT(index));
    return Qnil;
}

static VALUE erl_rlDisableVertexAttribute(VALUE self, VALUE index)
{
    rlDisableVertexAttribute(NUM2UINT(index));
    return Qnil;
}

#if 0
static VALUE erl_rlEnableStatePointer(VALUE self, VALUE vertexAttribType, VALUE buffer)
{
    rlEnableStatePointer(NUM2INT(vertexAttribType), );
    return Qnil;
}

static VALUE erl_rlDisableStatePointer(VALUE self, VALUE vertexAttribType)
{
    rlDisableStatePointer(NUM2INT(vertexAttribType));
    return Qnil;
}
#endif

static VALUE erl_rlActiveTextureSlot(VALUE self, VALUE slot)
{
    rlActiveTextureSlot(NUM2INT(slot));
    return Qnil;
}

static VALUE erl_rlEnableTexture(VALUE self, VALUE id)
{
    rlEnableTexture(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlDisableTexture(VALUE self)
{
    rlDisableTexture();
    return Qnil;
}

static VALUE erl_rlEnableTextureCubemap(VALUE self, VALUE id)
{
    rlEnableTextureCubemap(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlDisableTextureCubemap(VALUE self)
{
    rlDisableTextureCubemap();
    return Qnil;
}

static VALUE erl_rlTextureParameters(VALUE self, VALUE id, VALUE param, VALUE value)
{
    rlTextureParameters(NUM2UINT(id), NUM2INT(param), NUM2INT(value));
    return Qnil;
}

static VALUE erl_rlCubemapParameters(VALUE self, VALUE id, VALUE param, VALUE value)
{
    rlCubemapParameters(NUM2UINT(id), NUM2INT(param), NUM2INT(value));
    return Qnil;
}

static VALUE erl_rlEnableShader(VALUE self, VALUE id)
{
    rlEnableShader(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlDisableShader(VALUE self)
{
    rlDisableShader();
    return Qnil;
}

static VALUE erl_rlEnableFramebuffer(VALUE self, VALUE id)
{
    rlEnableFramebuffer(NUM2UINT(id));
    return Qnil;
}

static VALUE erl_rlDisableFramebuffer(VALUE self)
{
    rlDisableFramebuffer();
    return Qnil;
}

static VALUE erl_rlGetActiveFramebuffer(VALUE self)
{
    return UINT2NUM(rlGetActiveFramebuffer());
}

static VALUE erl_rlActiveDrawBuffers(VALUE self, VALUE count)
{
    rlActiveDrawBuffers(NUM2INT(count));
    return Qnil;
}

static VALUE erl_rlBlitFramebuffer(VALUE self, VALUE srcX, VALUE srcY, VALUE srcWidth, VALUE srcHeight, VALUE dstX, VALUE dstY, VALUE dstWidth, VALUE dstHeight, VALUE bufferMask)
{
    rlBlitFramebuffer(NUM2INT(srcX),
                      NUM2INT(srcY),
                      NUM2INT(srcWidth),
                      NUM2INT(srcHeight),
                      NUM2INT(dstX),
                      NUM2INT(dstY),
                      NUM2INT(dstWidth),
                      NUM2INT(dstHeight),
                      NUM2INT(bufferMask));
    return Qnil;
}

static VALUE erl_rlBindFramebuffer(VALUE self, VALUE target, VALUE framebuffer)
{
    rlBindFramebuffer(NUM2UINT(target), NUM2UINT(framebuffer));
    return Qnil;
}

static VALUE erl_rlEnableColorBlend(VALUE self)
{
    rlEnableColorBlend();
    return Qnil;
}

static VALUE erl_rlDisableColorBlend(VALUE self)
{
    rlDisableColorBlend();
    return Qnil;
}

static VALUE erl_rlEnableDepthTest(VALUE self)
{
    rlEnableDepthTest();
    return Qnil;
}

static VALUE erl_rlDisableDepthTest(VALUE self)
{
    rlDisableDepthTest();
    return Qnil;
}

static VALUE erl_rlEnableDepthMask(VALUE self)
{
    rlEnableDepthMask();
    return Qnil;
}

static VALUE erl_rlDisableDepthMask(VALUE self)
{
    rlDisableDepthMask();
    return Qnil;
}

static VALUE erl_rlEnableBackfaceCulling(VALUE self)
{
    rlEnableBackfaceCulling();
    return Qnil;
}

static VALUE erl_rlDisableBackfaceCulling(VALUE self)
{
    rlDisableBackfaceCulling();
    return Qnil;
}

static VALUE erl_rlColorMask(VALUE self, VALUE r, VALUE g, VALUE b, VALUE a)
{
    rlColorMask(RTEST(r), RTEST(g), RTEST(b), RTEST(a));
    return Qnil;
}

static VALUE erl_rlSetCullFace(VALUE self, VALUE mode)
{
    rlSetCullFace(NUM2INT(mode));
    return Qnil;
}

static VALUE erl_rlEnableScissorTest(VALUE self)
{
    rlEnableScissorTest();
    return Qnil;
}

static VALUE erl_rlDisableScissorTest(VALUE self)
{
    rlDisableScissorTest();
    return Qnil;
}

static VALUE erl_rlScissor(VALUE self, VALUE x, VALUE y, VALUE width, VALUE height)
{
    rlScissor(NUM2INT(x), NUM2INT(y), NUM2INT(width), NUM2INT(height));
    return Qnil;
}

static VALUE erl_rlEnablePointMode(VALUE self)
{
    rlEnablePointMode();
    return Qnil;
}

static VALUE erl_rlDisablePointMode(VALUE self)
{
    rlDisablePointMode();
    return Qnil;
}

static VALUE erl_rlSetPointSize(VALUE self, VALUE size)
{
    rlSetPointSize((float)NUM2DBL(size));
    return Qnil;
}

static VALUE erl_rlGetPointSize(VALUE self)
{
    return (float)NUM2DBL(rlGetPointSize());
}

static VALUE erl_rlEnableWireMode(VALUE self)
{
    rlEnableWireMode();
    return Qnil;
}

static VALUE erl_rlDisableWireMode(VALUE self)
{
    rlDisableWireMode();
    return Qnil;
}

static VALUE erl_rlSetLineWidth(VALUE self, VALUE width)
{
    rlSetLineWidth((float)NUM2DBL(width));
    return Qnil;
}

static VALUE erl_rlGetLineWidth(VALUE self)
{
    return (float)NUM2DBL(rlGetLineWidth());
}

static VALUE erl_rlEnableSmoothLines(VALUE self)
{
    rlEnableSmoothLines();
    return Qnil;
}

static VALUE erl_rlDisableSmoothLines(VALUE self)
{
    rlDisableSmoothLines();
    return Qnil;
}

static VALUE erl_rlEnableStereoRender(VALUE self)
{
    rlEnableStereoRender();
    return Qnil;
}

static VALUE erl_rlDisableStereoRender(VALUE self)
{
    rlDisableStereoRender();
    return Qnil;
}

static VALUE erl_rlIsStereoRenderEnabled(VALUE self)
{
    if (rlIsStereoRenderEnabled()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_rlClearColor(VALUE self, VALUE r, VALUE g, VALUE b, VALUE a)
{
    rlClearColor((unsigned char)NUM2UINT(r), (unsigned char)NUM2UINT(g), (unsigned char)NUM2UINT(b), (unsigned char)NUM2UINT(a));
    return Qnil;
}

static VALUE erl_rlClearScreenBuffers(VALUE self)
{
    rlClearScreenBuffers();
    return Qnil;
}

static VALUE erl_rlCheckErrors(VALUE self)
{
    rlCheckErrors();
    return Qnil;
}

static VALUE erl_rlSetBlendMode(VALUE self, VALUE mode)
{
    rlSetBlendMode(NUM2INT(mode));
    return Qnil;
}

static VALUE erl_rlSetBlendFactors(VALUE self, VALUE glSrcFactor, VALUE glDstFactor, VALUE glEquation)
{
    rlSetBlendFactors(NUM2INT(glSrcFactor), NUM2INT(glDstFactor), NUM2INT(glEquation));
    return Qnil;
}

static VALUE erl_rlSetBlendFactorsSeparate(VALUE self, VALUE glSrcRGB, VALUE glDstRGB, VALUE glSrcAlpha, VALUE glDstAlpha, VALUE glEqRGB, VALUE glEqAlpha)
{
    rlSetBlendFactorsSeparate(NUM2INT(glSrcRGB),
                              NUM2INT(glDstRGB),
                              NUM2INT(glSrcAlpha),
                              NUM2INT(glDstAlpha),
                              NUM2INT(glEqRGB),
                              NUM2INT(glEqAlpha));
    return Qnil;
}

void Init_easy_raylib_rlgl_functions_opengl(void)
{
    W(rlMatrixMode, 1);
    W(rlPushMatrix, 0);
    W(rlPopMatrix, 0);
    W(rlLoadIdentity, 0);
    W(rlTranslatef, 3);
    W(rlRotatef, 4);
    W(rlScalef, 3);
    W(rlMultMatrixf, 1);
    W(rlFrustum, 6);
    W(rlOrtho, 6);
    W(rlViewport, 4);
    W(rlSetClipPlanes, 2);
    W(rlGetCullDistanceNear, 0);
    W(rlGetCullDistanceFar, 0);

    W(rlBegin, 1);
    W(rlEnd, 0);
    W(rlVertex2i, 2);
    W(rlVertex2f, 2);
    W(rlVertex3f, 3);
    W(rlTexCoord2f, 2);
    W(rlNormal3f, 3);
    W(rlColor4ub, 4);
    W(rlColor3f, 3);
    W(rlColor4f, 4);

    W(rlEnableVertexArray, 1);
    W(rlDisableVertexArray, 0);
    W(rlEnableVertexBuffer, 1);
    W(rlDisableVertexBuffer, 0);
    W(rlEnableVertexBufferElement, 1);
    W(rlDisableVertexBufferElement, 0);
    W(rlEnableVertexAttribute, 1);
    W(rlDisableVertexAttribute, 1);
    //W(rlEnableStatePointer, 2);
    //W(rlDisableStatePointer, 1);

    W(rlActiveTextureSlot, 1);
    W(rlEnableTexture, 1);
    W(rlDisableTexture, 0);
    W(rlEnableTextureCubemap, 1);
    W(rlDisableTextureCubemap, 0);
    W(rlTextureParameters, 3);
    W(rlCubemapParameters, 3);

    W(rlEnableShader, 1);
    W(rlDisableShader, 0);

    W(rlEnableFramebuffer, 1);
    W(rlDisableFramebuffer, 0);
    W(rlGetActiveFramebuffer, 0);
    W(rlActiveDrawBuffers, 1);
    W(rlBlitFramebuffer, 9);
    W(rlBindFramebuffer, 2);

    W(rlEnableColorBlend, 0);
    W(rlDisableColorBlend, 0);
    W(rlEnableDepthTest, 0);
    W(rlDisableDepthTest, 0);
    W(rlEnableDepthMask, 0);
    W(rlDisableDepthMask, 0);
    W(rlEnableBackfaceCulling, 0);
    W(rlDisableBackfaceCulling, 0);
    W(rlColorMask, 4);
    W(rlSetCullFace, 1);
    W(rlEnableScissorTest, 0);
    W(rlDisableScissorTest, 0);
    W(rlScissor, 4);
    W(rlEnablePointMode, 0);
    W(rlDisablePointMode, 0);
    W(rlSetPointSize, 1);
    W(rlGetPointSize, 0);
    W(rlEnableWireMode, 0);
    W(rlDisableWireMode, 0);
    W(rlSetLineWidth, 1);
    W(rlGetLineWidth, 0);
    W(rlEnableSmoothLines, 0);
    W(rlDisableSmoothLines, 0);
    W(rlEnableStereoRender, 0);
    W(rlDisableStereoRender, 0);
    W(rlIsStereoRenderEnabled, 0);

    W(rlClearColor, 4);
    W(rlClearScreenBuffers, 0);
    W(rlCheckErrors, 0);
    W(rlSetBlendMode, 1);
    W(rlSetBlendFactors, 3);
    W(rlSetBlendFactorsSeparate, 6);
}
