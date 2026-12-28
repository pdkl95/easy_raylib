# rlgl Functions

## functions_rlgl

### `rlglInit`

<div class="lang_hdr">

```ruby
Raylib.rlglInit(width, height)
```

```c
void rlglInit(int width, int height);
```

</div>



Initialize rlgl (buffers, shaders, textures, states)


### `rlglClose`

<div class="lang_hdr">

```ruby
Raylib.rlglClose()
```

```c
void rlglClose();
```

</div>



De-initialize rlgl (buffers, shaders, textures)


### `rlGetVersion`

<div class="lang_hdr">

```ruby
Raylib.rlGetVersion()
```

```c
int rlGetVersion();
```

</div>



Get current OpenGL version


### `rlSetFramebufferWidth`

<div class="lang_hdr">

```ruby
Raylib.rlSetFramebufferWidth(width)
```

```c
void rlSetFramebufferWidth(int width);
```

</div>



Set current framebuffer width


### `rlGetFramebufferWidth`

<div class="lang_hdr">

```ruby
Raylib.rlGetFramebufferWidth()
```

```c
int rlGetFramebufferWidth();
```

</div>



Get default framebuffer width


### `rlSetFramebufferHeight`

<div class="lang_hdr">

```ruby
Raylib.rlSetFramebufferHeight(height)
```

```c
void rlSetFramebufferHeight(int height);
```

</div>



Set current framebuffer height


### `rlGetFramebufferHeight`

<div class="lang_hdr">

```ruby
Raylib.rlGetFramebufferHeight()
```

```c
int rlGetFramebufferHeight();
```

</div>



Get default framebuffer height


### `rlGetTextureIdDefault`

<div class="lang_hdr">

```ruby
Raylib.rlGetTextureIdDefault()
```

```c
unsigned int rlGetTextureIdDefault();
```

</div>



Get default texture id


### `rlGetShaderIdDefault`

<div class="lang_hdr">

```ruby
Raylib.rlGetShaderIdDefault()
```

```c
unsigned int rlGetShaderIdDefault();
```

</div>



Get default shader id


### `rlGetShaderLocsDefault`

<div class="lang_hdr">

```ruby
Raylib.rlGetShaderLocsDefault()
```

```c
int * rlGetShaderLocsDefault();
```

</div>



Get default shader locations


### `rlLoadRenderBatch`

<div class="lang_hdr">

```ruby
Raylib.rlLoadRenderBatch(numBuffers, bufferElements)
```

```c
rlRenderBatch rlLoadRenderBatch(int numBuffers, int bufferElements);
```

</div>



Load a render batch system


### `rlUnloadRenderBatch`

<div class="lang_hdr">

```ruby
Raylib.rlUnloadRenderBatch(batch)
```

```c
void rlUnloadRenderBatch(rlRenderBatch batch);
```

</div>



Unload render batch system


### `rlDrawRenderBatch`

<div class="lang_hdr">

```ruby
Raylib.rlDrawRenderBatch(batch)
```

```c
void rlDrawRenderBatch(rlRenderBatch * batch);
```

</div>



Draw render batch data (Update->Draw->Reset)


### `rlSetRenderBatchActive`

<div class="lang_hdr">

```ruby
Raylib.rlSetRenderBatchActive(batch)
```

```c
void rlSetRenderBatchActive(rlRenderBatch * batch);
```

</div>



Set the active render batch for rlgl (NULL for default internal)


### `rlDrawRenderBatchActive`

<div class="lang_hdr">

```ruby
Raylib.rlDrawRenderBatchActive()
```

```c
void rlDrawRenderBatchActive();
```

</div>



Update and draw internal render batch


### `rlCheckRenderBatchLimit`

<div class="lang_hdr">

```ruby
Raylib.rlCheckRenderBatchLimit(vCount)
```

```c
bool rlCheckRenderBatchLimit(int vCount);
```

</div>



Check internal buffer overflow for a given number of vertex


### `rlSetTexture`

<div class="lang_hdr">

```ruby
Raylib.rlSetTexture(id)
```

```c
void rlSetTexture(unsigned int id);
```

</div>



Set current texture for render batch and check buffers limits


### `rlLoadVertexArray`

<div class="lang_hdr">

```ruby
Raylib.rlLoadVertexArray()
```

```c
unsigned int rlLoadVertexArray();
```

</div>



Load vertex array (vao) if supported


### `rlLoadVertexBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlLoadVertexBuffer(buffer, size, dynamic)
```

```c
unsigned int rlLoadVertexBuffer(const void * buffer, int size, bool dynamic);
```

</div>



Load a vertex buffer object


### `rlLoadVertexBufferElement`

<div class="lang_hdr">

```ruby
Raylib.rlLoadVertexBufferElement(buffer, size, dynamic)
```

```c
unsigned int rlLoadVertexBufferElement(const void * buffer, int size, bool dynamic);
```

</div>



Load vertex buffer elements object


### `rlUpdateVertexBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlUpdateVertexBuffer(bufferId, data, dataSize, offset)
```

```c
void rlUpdateVertexBuffer(unsigned int bufferId, const void * data, int dataSize, int offset);
```

</div>



Update vertex buffer object data on GPU buffer


### `rlUpdateVertexBufferElements`

<div class="lang_hdr">

```ruby
Raylib.rlUpdateVertexBufferElements(id, data, dataSize, offset)
```

```c
void rlUpdateVertexBufferElements(unsigned int id, const void * data, int dataSize, int offset);
```

</div>



Update vertex buffer elements data on GPU buffer


### `rlUnloadVertexArray`

<div class="lang_hdr">

```ruby
Raylib.rlUnloadVertexArray(vaoId)
```

```c
void rlUnloadVertexArray(unsigned int vaoId);
```

</div>



Unload vertex array (vao)


### `rlUnloadVertexBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlUnloadVertexBuffer(vboId)
```

```c
void rlUnloadVertexBuffer(unsigned int vboId);
```

</div>



Unload vertex buffer object


### `rlSetVertexAttribute`

<div class="lang_hdr">

```ruby
Raylib.rlSetVertexAttribute(index, compSize, type, normalized, stride, offset)
```

```c
void rlSetVertexAttribute(unsigned int index, int compSize, int type, bool normalized, int stride, int offset);
```

</div>



Set vertex attribute data configuration


### `rlSetVertexAttributeDivisor`

<div class="lang_hdr">

```ruby
Raylib.rlSetVertexAttributeDivisor(index, divisor)
```

```c
void rlSetVertexAttributeDivisor(unsigned int index, int divisor);
```

</div>



Set vertex attribute data divisor


### `rlSetVertexAttributeDefault`

<div class="lang_hdr">

```ruby
Raylib.rlSetVertexAttributeDefault(locIndex, value, attribType, count)
```

```c
void rlSetVertexAttributeDefault(int locIndex, const void * value, int attribType, int count);
```

</div>



Set vertex attribute default value, when attribute to provided


### `rlDrawVertexArray`

<div class="lang_hdr">

```ruby
Raylib.rlDrawVertexArray(offset, count)
```

```c
void rlDrawVertexArray(int offset, int count);
```

</div>



Draw vertex array (currently active vao)


### `rlDrawVertexArrayElements`

<div class="lang_hdr">

```ruby
Raylib.rlDrawVertexArrayElements(offset, count, buffer)
```

```c
void rlDrawVertexArrayElements(int offset, int count, const void * buffer);
```

</div>



Draw vertex array elements


### `rlDrawVertexArrayInstanced`

<div class="lang_hdr">

```ruby
Raylib.rlDrawVertexArrayInstanced(offset, count, instances)
```

```c
void rlDrawVertexArrayInstanced(int offset, int count, int instances);
```

</div>



Draw vertex array (currently active vao) with instancing


### `rlDrawVertexArrayElementsInstanced`

<div class="lang_hdr">

```ruby
Raylib.rlDrawVertexArrayElementsInstanced(offset, count, buffer, instances)
```

```c
void rlDrawVertexArrayElementsInstanced(int offset, int count, const void * buffer, int instances);
```

</div>



Draw vertex array elements with instancing


### `rlLoadTexture`

<div class="lang_hdr">

```ruby
Raylib.rlLoadTexture(data, width, height, format, mipmapCount)
```

```c
unsigned int rlLoadTexture(const void * data, int width, int height, int format, int mipmapCount);
```

</div>



Load texture data


### `rlLoadTextureDepth`

<div class="lang_hdr">

```ruby
Raylib.rlLoadTextureDepth(width, height, useRenderBuffer)
```

```c
unsigned int rlLoadTextureDepth(int width, int height, bool useRenderBuffer);
```

</div>



Load depth texture/renderbuffer (to be attached to fbo)


### `rlLoadTextureCubemap`

<div class="lang_hdr">

```ruby
Raylib.rlLoadTextureCubemap(data, size, format, mipmapCount)
```

```c
unsigned int rlLoadTextureCubemap(const void * data, int size, int format, int mipmapCount);
```

</div>



Load texture cubemap data


### `rlUpdateTexture`

<div class="lang_hdr">

```ruby
Raylib.rlUpdateTexture(id, offsetX, offsetY, width, height, format, data)
```

```c
void rlUpdateTexture(unsigned int id, int offsetX, int offsetY, int width, int height, int format, const void * data);
```

</div>



Update texture with new data on GPU


### `rlGetGlTextureFormats`

<div class="lang_hdr">

```ruby
Raylib.rlGetGlTextureFormats(format, glInternalFormat, glFormat, glType)
```

```c
void rlGetGlTextureFormats(int format, unsigned int * glInternalFormat, unsigned int * glFormat, unsigned int * glType);
```

</div>



Get OpenGL internal formats


### `rlGetPixelFormatName`

<div class="lang_hdr">

```ruby
Raylib.rlGetPixelFormatName(format)
```

```c
const char * rlGetPixelFormatName(unsigned int format);
```

</div>



Get name string for pixel format


### `rlUnloadTexture`

<div class="lang_hdr">

```ruby
Raylib.rlUnloadTexture(id)
```

```c
void rlUnloadTexture(unsigned int id);
```

</div>



Unload texture from GPU memory


### `rlGenTextureMipmaps`

<div class="lang_hdr">

```ruby
Raylib.rlGenTextureMipmaps(id, width, height, format, mipmaps)
```

```c
void rlGenTextureMipmaps(unsigned int id, int width, int height, int format, int * mipmaps);
```

</div>



Generate mipmap data for selected texture


### `rlReadScreenPixels`

<div class="lang_hdr">

```ruby
Raylib.rlReadScreenPixels(width, height)
```

```c
unsigned char * rlReadScreenPixels(int width, int height);
```

</div>



Read screen pixel data (color buffer)


### `rlLoadFramebuffer`

<div class="lang_hdr">

```ruby
Raylib.rlLoadFramebuffer()
```

```c
unsigned int rlLoadFramebuffer();
```

</div>



Load an empty framebuffer


### `rlFramebufferAttach`

<div class="lang_hdr">

```ruby
Raylib.rlFramebufferAttach(id, texId, attachType, texType, mipLevel)
```

```c
void rlFramebufferAttach(unsigned int id, unsigned int texId, int attachType, int texType, int mipLevel);
```

</div>



Attach texture/renderbuffer to a framebuffer


### `rlFramebufferComplete`

<div class="lang_hdr">

```ruby
Raylib.rlFramebufferComplete(id)
```

```c
bool rlFramebufferComplete(unsigned int id);
```

</div>



Verify framebuffer is complete


### `rlUnloadFramebuffer`

<div class="lang_hdr">

```ruby
Raylib.rlUnloadFramebuffer(id)
```

```c
void rlUnloadFramebuffer(unsigned int id);
```

</div>



Delete framebuffer from GPU


### `rlCopyFramebuffer`

<div class="lang_hdr">

```ruby
Raylib.rlCopyFramebuffer(x, y, width, height, format, pixels)
```

```c
void rlCopyFramebuffer(int x, int y, int width, int height, int format, void * pixels);
```

</div>



Copy framebuffer pixel data to internal buffer


### `rlResizeFramebuffer`

<div class="lang_hdr">

```ruby
Raylib.rlResizeFramebuffer(width, height)
```

```c
void rlResizeFramebuffer(int width, int height);
```

</div>



Resize internal framebuffer


### `rlLoadShader`

<div class="lang_hdr">

```ruby
Raylib.rlLoadShader(code, type)
```

```c
unsigned int rlLoadShader(const char * code, int type);
```

</div>



Load (compile) shader and return shader id (type: RL_VERTEX_SHADER, RL_FRAGMENT_SHADER, RL_COMPUTE_SHADER)


### `rlLoadShaderProgram`

<div class="lang_hdr">

```ruby
Raylib.rlLoadShaderProgram(vsCode, fsCode)
```

```c
unsigned int rlLoadShaderProgram(const char * vsCode, const char * fsCode);
```

</div>



Load shader from code strings


### `rlLoadShaderProgramEx`

<div class="lang_hdr">

```ruby
Raylib.rlLoadShaderProgramEx(vsId, fsId)
```

```c
unsigned int rlLoadShaderProgramEx(unsigned int vsId, unsigned int fsId);
```

</div>



Load shader program, using already loaded shader ids


### `rlLoadShaderProgramCompute`

<div class="lang_hdr">

```ruby
Raylib.rlLoadShaderProgramCompute(csId)
```

```c
unsigned int rlLoadShaderProgramCompute(unsigned int csId);
```

</div>



Load compute shader program


### `rlUnloadShader`

<div class="lang_hdr">

```ruby
Raylib.rlUnloadShader(id)
```

```c
void rlUnloadShader(unsigned int id);
```

</div>



Unload shader, loaded with rlLoadShader()


### `rlUnloadShaderProgram`

<div class="lang_hdr">

```ruby
Raylib.rlUnloadShaderProgram(id)
```

```c
void rlUnloadShaderProgram(unsigned int id);
```

</div>



Unload shader program


### `rlGetLocationUniform`

<div class="lang_hdr">

```ruby
Raylib.rlGetLocationUniform(id, uniformName)
```

```c
int rlGetLocationUniform(unsigned int id, const char * uniformName);
```

</div>



Get shader location uniform, requires shader program id


### `rlGetLocationAttrib`

<div class="lang_hdr">

```ruby
Raylib.rlGetLocationAttrib(id, attribName)
```

```c
int rlGetLocationAttrib(unsigned int id, const char * attribName);
```

</div>



Get shader location attribute, requires shader program id


### `rlSetUniform`

<div class="lang_hdr">

```ruby
Raylib.rlSetUniform(locIndex, value, uniformType, count)
```

```c
void rlSetUniform(int locIndex, const void * value, int uniformType, int count);
```

</div>



Set shader value uniform


### `rlSetUniformMatrix`

<div class="lang_hdr">

```ruby
Raylib.rlSetUniformMatrix(locIndex, mat)
```

```c
void rlSetUniformMatrix(int locIndex, Matrix mat);
```

</div>



Set shader value matrix


### `rlSetUniformMatrices`

<div class="lang_hdr">

```ruby
Raylib.rlSetUniformMatrices(locIndex, mat, count)
```

```c
void rlSetUniformMatrices(int locIndex, const Matrix * mat, int count);
```

</div>



Set shader value matrices


### `rlSetUniformSampler`

<div class="lang_hdr">

```ruby
Raylib.rlSetUniformSampler(locIndex, textureId)
```

```c
void rlSetUniformSampler(int locIndex, unsigned int textureId);
```

</div>



Set shader value sampler


### `rlSetShader`

<div class="lang_hdr">

```ruby
Raylib.rlSetShader(id, locs)
```

```c
void rlSetShader(unsigned int id, int * locs);
```

</div>



Set shader currently active (id and locations)


### `rlComputeShaderDispatch`

<div class="lang_hdr">

```ruby
Raylib.rlComputeShaderDispatch(groupX, groupY, groupZ)
```

```c
void rlComputeShaderDispatch(unsigned int groupX, unsigned int groupY, unsigned int groupZ);
```

</div>



Dispatch compute shader (equivalent to *draw* for graphics pipeline)


### `rlLoadShaderBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlLoadShaderBuffer(size, data, usageHint)
```

```c
unsigned int rlLoadShaderBuffer(unsigned int size, const void * data, int usageHint);
```

</div>



Load shader storage buffer object (SSBO)


### `rlUnloadShaderBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlUnloadShaderBuffer(ssboId)
```

```c
void rlUnloadShaderBuffer(unsigned int ssboId);
```

</div>



Unload shader storage buffer object (SSBO)


### `rlUpdateShaderBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlUpdateShaderBuffer(id, data, dataSize, offset)
```

```c
void rlUpdateShaderBuffer(unsigned int id, const void * data, unsigned int dataSize, unsigned int offset);
```

</div>



Update SSBO buffer data


### `rlBindShaderBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlBindShaderBuffer(id, index)
```

```c
void rlBindShaderBuffer(unsigned int id, unsigned int index);
```

</div>



Bind SSBO buffer


### `rlCopyShaderBuffer`

<div class="lang_hdr">

```ruby
Raylib.rlCopyShaderBuffer(destId, srcId, destOffset, srcOffset, count)
```

```c
void rlCopyShaderBuffer(unsigned int destId, unsigned int srcId, unsigned int destOffset, unsigned int srcOffset, unsigned int count);
```

</div>



Copy SSBO data between buffers


### `rlGetShaderBufferSize`

<div class="lang_hdr">

```ruby
Raylib.rlGetShaderBufferSize(id)
```

```c
unsigned int rlGetShaderBufferSize(unsigned int id);
```

</div>



Get SSBO buffer size


### `rlBindImageTexture`

<div class="lang_hdr">

```ruby
Raylib.rlBindImageTexture(id, index, format, readonly)
```

```c
void rlBindImageTexture(unsigned int id, unsigned int index, int format, bool readonly);
```

</div>



Bind image texture


### `rlGetMatrixModelview`

<div class="lang_hdr">

```ruby
Raylib.rlGetMatrixModelview()
```

```c
Matrix rlGetMatrixModelview();
```

</div>



Get internal modelview matrix


### `rlGetMatrixProjection`

<div class="lang_hdr">

```ruby
Raylib.rlGetMatrixProjection()
```

```c
Matrix rlGetMatrixProjection();
```

</div>



Get internal projection matrix


### `rlGetMatrixTransform`

<div class="lang_hdr">

```ruby
Raylib.rlGetMatrixTransform()
```

```c
Matrix rlGetMatrixTransform();
```

</div>



Get internal accumulated transform matrix


### `rlGetMatrixProjectionStereo`

<div class="lang_hdr">

```ruby
Raylib.rlGetMatrixProjectionStereo(eye)
```

```c
Matrix rlGetMatrixProjectionStereo(int eye);
```

</div>



Get internal projection matrix for stereo render (selected eye)


### `rlGetMatrixViewOffsetStereo`

<div class="lang_hdr">

```ruby
Raylib.rlGetMatrixViewOffsetStereo(eye)
```

```c
Matrix rlGetMatrixViewOffsetStereo(int eye);
```

</div>



Get internal view offset matrix for stereo render (selected eye)


### `rlSetMatrixProjection`

<div class="lang_hdr">

```ruby
Raylib.rlSetMatrixProjection(proj)
```

```c
void rlSetMatrixProjection(Matrix proj);
```

</div>



Set a custom projection matrix (replaces internal projection matrix)


### `rlSetMatrixModelview`

<div class="lang_hdr">

```ruby
Raylib.rlSetMatrixModelview(view)
```

```c
void rlSetMatrixModelview(Matrix view);
```

</div>



Set a custom modelview matrix (replaces internal modelview matrix)


### `rlSetMatrixProjectionStereo`

<div class="lang_hdr">

```ruby
Raylib.rlSetMatrixProjectionStereo(right, left)
```

```c
void rlSetMatrixProjectionStereo(Matrix right, Matrix left);
```

</div>



Set eyes projection matrices for stereo rendering


### `rlSetMatrixViewOffsetStereo`

<div class="lang_hdr">

```ruby
Raylib.rlSetMatrixViewOffsetStereo(right, left)
```

```c
void rlSetMatrixViewOffsetStereo(Matrix right, Matrix left);
```

</div>



Set eyes view offsets matrices for stereo rendering


### `rlLoadDrawCube`

<div class="lang_hdr">

```ruby
Raylib.rlLoadDrawCube()
```

```c
void rlLoadDrawCube();
```

</div>



Load and draw a cube


### `rlLoadDrawQuad`

<div class="lang_hdr">

```ruby
Raylib.rlLoadDrawQuad()
```

```c
void rlLoadDrawQuad();
```

</div>



Load and draw a quad

