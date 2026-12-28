# rlgl Functions

## functions_opengl

### `rlMatrixMode`

<div class="lang_hdr">

```ruby
Raylib.rlMatrixMode(mode)
```

```c
void rlMatrixMode(int mode);
```

</div>



Choose the current matrix to be transformed


### `rlPushMatrix`

<div class="lang_hdr">

```ruby
Raylib.rlPushMatrix()
```

```c
void rlPushMatrix();
```

</div>



Push the current matrix to stack


### `rlPopMatrix`

<div class="lang_hdr">

```ruby
Raylib.rlPopMatrix()
```

```c
void rlPopMatrix();
```

</div>



Pop latest inserted matrix from stack


### `rlLoadIdentity`

<div class="lang_hdr">

```ruby
Raylib.rlLoadIdentity()
```

```c
void rlLoadIdentity();
```

</div>



Reset current matrix to identity matrix


### `rlTranslatef`

<div class="lang_hdr">

```ruby
Raylib.rlTranslatef(x, y, z)
```

```c
void rlTranslatef(float x, float y, float z);
```

</div>



Multiply the current matrix by a translation matrix


### `rlRotatef`

<div class="lang_hdr">

```ruby
Raylib.rlRotatef(angle, x, y, z)
```

```c
void rlRotatef(float angle, float x, float y, float z);
```

</div>



Multiply the current matrix by a rotation matrix


### `rlScalef`

<div class="lang_hdr">

```ruby
Raylib.rlScalef(x, y, z)
```

```c
void rlScalef(float x, float y, float z);
```

</div>



Multiply the current matrix by a scaling matrix


### `rlMultMatrixf`

<div class="lang_hdr">

```ruby
Raylib.rlMultMatrixf(matf)
```

```c
void rlMultMatrixf(const float * matf);
```

</div>



Multiply the current matrix by another matrix


### `rlFrustum`

<div class="lang_hdr">

```ruby
Raylib.rlFrustum(left, right, bottom, top, znear, zfar)
```

```c
void rlFrustum(double left, double right, double bottom, double top, double znear, double zfar);
```

</div>



Multiply the current matrix by a perspective matrix


### `rlOrtho`

<div class="lang_hdr">

```ruby
Raylib.rlOrtho(left, right, bottom, top, znear, zfar)
```

```c
void rlOrtho(double left, double right, double bottom, double top, double znear, double zfar);
```

</div>



Multiply the current matrix with an orthographic matrix


### `rlViewport`

<div class="lang_hdr">

```ruby
Raylib.rlViewport(x, y, width, height)
```

```c
void rlViewport(int x, int y, int width, int height);
```

</div>



Set the viewport area


### `rlSetClipPlanes`

<div class="lang_hdr">

```ruby
Raylib.rlSetClipPlanes(nearPlane, farPlane)
```

```c
void rlSetClipPlanes(double nearPlane, double farPlane);
```

</div>



Set clip planes distances


### `rlGetCullDistanceNear`

<div class="lang_hdr">

```ruby
Raylib.rlGetCullDistanceNear()
```

```c
double rlGetCullDistanceNear();
```

</div>



Get cull plane distance near


### `rlGetCullDistanceFar`

<div class="lang_hdr">

```ruby
Raylib.rlGetCullDistanceFar()
```

```c
double rlGetCullDistanceFar();
```

</div>



Get cull plane distance far


### `rlBegin`

<div class="lang_hdr">

```ruby
Raylib.rlBegin(mode)
```

```c
void rlBegin(int mode);
```

</div>



Initialize drawing mode (how to organize vertex)


### `rlEnd`

<div class="lang_hdr">

```ruby
Raylib.rlEnd()
```

```c
void rlEnd();
```

</div>



Finish vertex providing


### `rlVertex2i`

<div class="lang_hdr">

```ruby
Raylib.rlVertex2i(x, y)
```

```c
void rlVertex2i(int x, int y);
```

</div>



Define one vertex (position) - 2 int


### `rlVertex2f`

<div class="lang_hdr">

```ruby
Raylib.rlVertex2f(x, y)
```

```c
void rlVertex2f(float x, float y);
```

</div>



Define one vertex (position) - 2 float


### `rlVertex3f`

<div class="lang_hdr">

```ruby
Raylib.rlVertex3f(x, y, z)
```

```c
void rlVertex3f(float x, float y, float z);
```

</div>



Define one vertex (position) - 3 float


### `rlTexCoord2f`

<div class="lang_hdr">

```ruby
Raylib.rlTexCoord2f(x, y)
```

```c
void rlTexCoord2f(float x, float y);
```

</div>



Define one vertex (texture coordinate) - 2 float


### `rlNormal3f`

<div class="lang_hdr">

```ruby
Raylib.rlNormal3f(x, y, z)
```

```c
void rlNormal3f(float x, float y, float z);
```

</div>



Define one vertex (normal) - 3 float


### `rlColor4ub`

<div class="lang_hdr">

```ruby
Raylib.rlColor4ub(r, g, b, a)
```

```c
void rlColor4ub(unsigned char r, unsigned char g, unsigned char b, unsigned char a);
```

</div>



Define one vertex (color) - 4 byte


### `rlColor3f`

<div class="lang_hdr">

```ruby
Raylib.rlColor3f(x, y, z)
```

```c
void rlColor3f(float x, float y, float z);
```

</div>



Define one vertex (color) - 3 float


### `rlColor4f`

<div class="lang_hdr">

```ruby
Raylib.rlColor4f(x, y, z, w)
```

```c
void rlColor4f(float x, float y, float z, float w);
```

</div>



Define one vertex (color) - 4 float


### `rlEnableVertexArray`

<div class="lang_hdr">

```ruby
Raylib.rlEnableVertexArray(vaoId)
```

```c
bool rlEnableVertexArray(unsigned int vaoId);
```

</div>



Enable vertex array (VAO, if supported)


### `rlDisableVertexArray`

<div class="lang_hdr">

```ruby
Raylib.rlDisableVertexArray()
```

```c
void rlDisableVertexArray();
```

</div>



Disable vertex array (VAO, if supported)


### `rlEnableVertexBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlEnableVertexBuffer(id)
```

```c
void rlEnableVertexBuffer(unsigned int id);
```

</div>



Enable vertex buffer (VBO)


### `rlDisableVertexBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlDisableVertexBuffer()
```

```c
void rlDisableVertexBuffer();
```

</div>



Disable vertex buffer (VBO)


### `rlEnableVertexBufferElement`

<div class="lang_hdr">

```ruby
Raylib.rlEnableVertexBufferElement(id)
```

```c
void rlEnableVertexBufferElement(unsigned int id);
```

</div>



Enable vertex buffer element (VBO element)


### `rlDisableVertexBufferElement`

<div class="lang_hdr">

```ruby
Raylib.rlDisableVertexBufferElement()
```

```c
void rlDisableVertexBufferElement();
```

</div>



Disable vertex buffer element (VBO element)


### `rlEnableVertexAttribute`

<div class="lang_hdr">

```ruby
Raylib.rlEnableVertexAttribute(index)
```

```c
void rlEnableVertexAttribute(unsigned int index);
```

</div>



Enable vertex attribute index


### `rlDisableVertexAttribute`

<div class="lang_hdr">

```ruby
Raylib.rlDisableVertexAttribute(index)
```

```c
void rlDisableVertexAttribute(unsigned int index);
```

</div>



Disable vertex attribute index


### `rlActiveTextureSlot`

<div class="lang_hdr">

```ruby
Raylib.rlActiveTextureSlot(slot)
```

```c
void rlActiveTextureSlot(int slot);
```

</div>



Select and active a texture slot


### `rlEnableTexture`

<div class="lang_hdr">

```ruby
Raylib.rlEnableTexture(id)
```

```c
void rlEnableTexture(unsigned int id);
```

</div>



Enable texture


### `rlDisableTexture`

<div class="lang_hdr">

```ruby
Raylib.rlDisableTexture()
```

```c
void rlDisableTexture();
```

</div>



Disable texture


### `rlEnableTextureCubemap`

<div class="lang_hdr">

```ruby
Raylib.rlEnableTextureCubemap(id)
```

```c
void rlEnableTextureCubemap(unsigned int id);
```

</div>



Enable texture cubemap


### `rlDisableTextureCubemap`

<div class="lang_hdr">

```ruby
Raylib.rlDisableTextureCubemap()
```

```c
void rlDisableTextureCubemap();
```

</div>



Disable texture cubemap


### `rlTextureParameters`

<div class="lang_hdr">

```ruby
Raylib.rlTextureParameters(id, param, value)
```

```c
void rlTextureParameters(unsigned int id, int param, int value);
```

</div>



Set texture parameters (filter, wrap)


### `rlCubemapParameters`

<div class="lang_hdr">

```ruby
Raylib.rlCubemapParameters(id, param, value)
```

```c
void rlCubemapParameters(unsigned int id, int param, int value);
```

</div>



Set cubemap parameters (filter, wrap)


### `rlEnableShader`

<div class="lang_hdr">

```ruby
Raylib.rlEnableShader(id)
```

```c
void rlEnableShader(unsigned int id);
```

</div>



Enable shader program


### `rlDisableShader`

<div class="lang_hdr">

```ruby
Raylib.rlDisableShader()
```

```c
void rlDisableShader();
```

</div>



Disable shader program


### `rlEnableFramebuffer`

<div class="lang_hdr">

```ruby
Raylib.rlEnableFramebuffer(id)
```

```c
void rlEnableFramebuffer(unsigned int id);
```

</div>



Enable render texture (fbo)


### `rlDisableFramebuffer`

<div class="lang_hdr">

```ruby
Raylib.rlDisableFramebuffer()
```

```c
void rlDisableFramebuffer();
```

</div>



Disable render texture (fbo), return to default framebuffer


### `rlGetActiveFramebuffer`

<div class="lang_hdr">

```ruby
Raylib.rlGetActiveFramebuffer()
```

```c
unsigned int rlGetActiveFramebuffer();
```

</div>



Get the currently active render texture (fbo), 0 for default framebuffer


### `rlActiveDrawBuffers`

<div class="lang_hdr">

```ruby
Raylib.rlActiveDrawBuffers(count)
```

```c
void rlActiveDrawBuffers(int count);
```

</div>



Activate multiple draw color buffers


### `rlBlitFramebuffer`

<div class="lang_hdr">

```ruby
Raylib.rlBlitFramebuffer(srcX, srcY, srcWidth, srcHeight, dstX, dstY, dstWidth, dstHeight, bufferMask)
```

```c
void rlBlitFramebuffer(int srcX, int srcY, int srcWidth, int srcHeight, int dstX, int dstY, int dstWidth, int dstHeight, int bufferMask);
```

</div>



Blit active framebuffer to main framebuffer


### `rlBindFramebuffer`

<div class="lang_hdr">

```ruby
Raylib.rlBindFramebuffer(target, framebuffer)
```

```c
void rlBindFramebuffer(unsigned int target, unsigned int framebuffer);
```

</div>



Bind framebuffer (FBO)


### `rlEnableColorBlend`

<div class="lang_hdr">

```ruby
Raylib.rlEnableColorBlend()
```

```c
void rlEnableColorBlend();
```

</div>



Enable color blending


### `rlDisableColorBlend`

<div class="lang_hdr">

```ruby
Raylib.rlDisableColorBlend()
```

```c
void rlDisableColorBlend();
```

</div>



Disable color blending


### `rlEnableDepthTest`

<div class="lang_hdr">

```ruby
Raylib.rlEnableDepthTest()
```

```c
void rlEnableDepthTest();
```

</div>



Enable depth test


### `rlDisableDepthTest`

<div class="lang_hdr">

```ruby
Raylib.rlDisableDepthTest()
```

```c
void rlDisableDepthTest();
```

</div>



Disable depth test


### `rlEnableDepthMask`

<div class="lang_hdr">

```ruby
Raylib.rlEnableDepthMask()
```

```c
void rlEnableDepthMask();
```

</div>



Enable depth write


### `rlDisableDepthMask`

<div class="lang_hdr">

```ruby
Raylib.rlDisableDepthMask()
```

```c
void rlDisableDepthMask();
```

</div>



Disable depth write


### `rlEnableBackfaceCulling`

<div class="lang_hdr">

```ruby
Raylib.rlEnableBackfaceCulling()
```

```c
void rlEnableBackfaceCulling();
```

</div>



Enable backface culling


### `rlDisableBackfaceCulling`

<div class="lang_hdr">

```ruby
Raylib.rlDisableBackfaceCulling()
```

```c
void rlDisableBackfaceCulling();
```

</div>



Disable backface culling


### `rlColorMask`

<div class="lang_hdr">

```ruby
Raylib.rlColorMask(r, g, b, a)
```

```c
void rlColorMask(bool r, bool g, bool b, bool a);
```

</div>



Color mask control


### `rlSetCullFace`

<div class="lang_hdr">

```ruby
Raylib.rlSetCullFace(mode)
```

```c
void rlSetCullFace(int mode);
```

</div>



Set face culling mode


### `rlEnableScissorTest`

<div class="lang_hdr">

```ruby
Raylib.rlEnableScissorTest()
```

```c
void rlEnableScissorTest();
```

</div>



Enable scissor test


### `rlDisableScissorTest`

<div class="lang_hdr">

```ruby
Raylib.rlDisableScissorTest()
```

```c
void rlDisableScissorTest();
```

</div>



Disable scissor test


### `rlScissor`

<div class="lang_hdr">

```ruby
Raylib.rlScissor(x, y, width, height)
```

```c
void rlScissor(int x, int y, int width, int height);
```

</div>



Scissor test


### `rlEnablePointMode`

<div class="lang_hdr">

```ruby
Raylib.rlEnablePointMode()
```

```c
void rlEnablePointMode();
```

</div>



Enable point mode


### `rlDisablePointMode`

<div class="lang_hdr">

```ruby
Raylib.rlDisablePointMode()
```

```c
void rlDisablePointMode();
```

</div>



Disable point mode


### `rlSetPointSize`

<div class="lang_hdr">

```ruby
Raylib.rlSetPointSize(size)
```

```c
void rlSetPointSize(float size);
```

</div>



Set the point drawing size


### `rlGetPointSize`

<div class="lang_hdr">

```ruby
Raylib.rlGetPointSize()
```

```c
float rlGetPointSize();
```

</div>



Get the point drawing size


### `rlEnableWireMode`

<div class="lang_hdr">

```ruby
Raylib.rlEnableWireMode()
```

```c
void rlEnableWireMode();
```

</div>



Enable wire mode


### `rlDisableWireMode`

<div class="lang_hdr">

```ruby
Raylib.rlDisableWireMode()
```

```c
void rlDisableWireMode();
```

</div>



Disable wire mode


### `rlSetLineWidth`

<div class="lang_hdr">

```ruby
Raylib.rlSetLineWidth(width)
```

```c
void rlSetLineWidth(float width);
```

</div>



Set the line drawing width


### `rlGetLineWidth`

<div class="lang_hdr">

```ruby
Raylib.rlGetLineWidth()
```

```c
float rlGetLineWidth();
```

</div>



Get the line drawing width


### `rlEnableSmoothLines`

<div class="lang_hdr">

```ruby
Raylib.rlEnableSmoothLines()
```

```c
void rlEnableSmoothLines();
```

</div>



Enable line aliasing


### `rlDisableSmoothLines`

<div class="lang_hdr">

```ruby
Raylib.rlDisableSmoothLines()
```

```c
void rlDisableSmoothLines();
```

</div>



Disable line aliasing


### `rlEnableStereoRender`

<div class="lang_hdr">

```ruby
Raylib.rlEnableStereoRender()
```

```c
void rlEnableStereoRender();
```

</div>



Enable stereo rendering


### `rlDisableStereoRender`

<div class="lang_hdr">

```ruby
Raylib.rlDisableStereoRender()
```

```c
void rlDisableStereoRender();
```

</div>



Disable stereo rendering


### `rlIsStereoRenderEnabled`

<div class="lang_hdr">

```ruby
Raylib.rlIsStereoRenderEnabled()
```

```c
bool rlIsStereoRenderEnabled();
```

</div>



Check if stereo render is enabled


### `rlClearColor`

<div class="lang_hdr">

```ruby
Raylib.rlClearColor(r, g, b, a)
```

```c
void rlClearColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a);
```

</div>



Clear color buffer with color


### `rlClearScreenBuffers`

<div class="lang_hdr">

```ruby
Raylib.rlClearScreenBuffers()
```

```c
void rlClearScreenBuffers();
```

</div>



Clear used screen buffers (color and depth)


### `rlCheckErrors`

<div class="lang_hdr">

```ruby
Raylib.rlCheckErrors()
```

```c
void rlCheckErrors();
```

</div>



Check and log OpenGL error codes


### `rlSetBlendMode`

<div class="lang_hdr">

```ruby
Raylib.rlSetBlendMode(mode)
```

```c
void rlSetBlendMode(int mode);
```

</div>



Set blending mode


### `rlSetBlendFactors`

<div class="lang_hdr">

```ruby
Raylib.rlSetBlendFactors(glSrcFactor, glDstFactor, glEquation)
```

```c
void rlSetBlendFactors(int glSrcFactor, int glDstFactor, int glEquation);
```

</div>



Set blending mode factor and equation (using OpenGL factors)


### `rlSetBlendFactorsSeparate`

<div class="lang_hdr">

```ruby
Raylib.rlSetBlendFactorsSeparate(glSrcRGB, glDstRGB, glSrcAlpha, glDstAlpha, glEqRGB, glEqAlpha)
```

```c
void rlSetBlendFactorsSeparate(int glSrcRGB, int glDstRGB, int glSrcAlpha, int glDstAlpha, int glEqRGB, int glEqAlpha);
```

</div>



Set blending mode factors and equations separately (using OpenGL factors)

