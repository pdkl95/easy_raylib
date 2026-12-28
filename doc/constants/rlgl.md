# rlgl

## Constants

### `RL_DEFAULT_BATCH_BUFFER_ELEMENTS`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_BATCH_BUFFER_ELEMENTS
```

```c
#define RL_DEFAULT_BATCH_BUFFER_ELEMENTS 8192
```


</div>

Default internal render batch elements limits


### `RL_DEFAULT_BATCH_BUFFERS`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_BATCH_BUFFERS
```

```c
#define RL_DEFAULT_BATCH_BUFFERS 1
```


</div>

Default number of batch buffers (multi-buffering)


### `RL_DEFAULT_BATCH_DRAWCALLS`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_BATCH_DRAWCALLS
```

```c
#define RL_DEFAULT_BATCH_DRAWCALLS 256
```


</div>

Default number of batch draw calls (by state changes: mode, texture)


### `RL_DEFAULT_BATCH_MAX_TEXTURE_UNITS`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_BATCH_MAX_TEXTURE_UNITS
```

```c
#define RL_DEFAULT_BATCH_MAX_TEXTURE_UNITS 4
```


</div>

Maximum number of textures units that can be activated on batch drawing (SetShaderValueTexture())


### `RL_MAX_MATRIX_STACK_SIZE`

<div class="lang_hdr">

```ruby
Raylib::RL_MAX_MATRIX_STACK_SIZE
```

```c
#define RL_MAX_MATRIX_STACK_SIZE 32
```


</div>

Maximum size of Matrix stack


### `RL_MAX_SHADER_LOCATIONS`

<div class="lang_hdr">

```ruby
Raylib::RL_MAX_SHADER_LOCATIONS
```

```c
#define RL_MAX_SHADER_LOCATIONS 32
```


</div>

Maximum number of shader locations supported


### `RL_CULL_DISTANCE_NEAR`

<div class="lang_hdr">

```ruby
Raylib::RL_CULL_DISTANCE_NEAR
```

```c
#define RL_CULL_DISTANCE_NEAR 0.05
```


</div>

Default near cull distance


### `RL_CULL_DISTANCE_FAR`

<div class="lang_hdr">

```ruby
Raylib::RL_CULL_DISTANCE_FAR
```

```c
#define RL_CULL_DISTANCE_FAR 4000.0
```


</div>

Default far cull distance


### `RL_TEXTURE_WRAP_S`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_WRAP_S
```

```c
#define RL_TEXTURE_WRAP_S 0x2802
```


</div>

GL_TEXTURE_WRAP_S


### `RL_TEXTURE_WRAP_T`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_WRAP_T
```

```c
#define RL_TEXTURE_WRAP_T 0x2803
```


</div>

GL_TEXTURE_WRAP_T


### `RL_TEXTURE_MAG_FILTER`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_MAG_FILTER
```

```c
#define RL_TEXTURE_MAG_FILTER 0x2800
```


</div>

GL_TEXTURE_MAG_FILTER


### `RL_TEXTURE_MIN_FILTER`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_MIN_FILTER
```

```c
#define RL_TEXTURE_MIN_FILTER 0x2801
```


</div>

GL_TEXTURE_MIN_FILTER


### `RL_TEXTURE_FILTER_NEAREST`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_FILTER_NEAREST
```

```c
#define RL_TEXTURE_FILTER_NEAREST 0x2600
```


</div>

GL_NEAREST


### `RL_TEXTURE_FILTER_LINEAR`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_FILTER_LINEAR
```

```c
#define RL_TEXTURE_FILTER_LINEAR 0x2601
```


</div>

GL_LINEAR


### `RL_TEXTURE_FILTER_MIP_NEAREST`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_FILTER_MIP_NEAREST
```

```c
#define RL_TEXTURE_FILTER_MIP_NEAREST 0x2700
```


</div>

GL_NEAREST_MIPMAP_NEAREST


### `RL_TEXTURE_FILTER_NEAREST_MIP_LINEAR`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_FILTER_NEAREST_MIP_LINEAR
```

```c
#define RL_TEXTURE_FILTER_NEAREST_MIP_LINEAR 0x2702
```


</div>

GL_NEAREST_MIPMAP_LINEAR


### `RL_TEXTURE_FILTER_LINEAR_MIP_NEAREST`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_FILTER_LINEAR_MIP_NEAREST
```

```c
#define RL_TEXTURE_FILTER_LINEAR_MIP_NEAREST 0x2701
```


</div>

GL_LINEAR_MIPMAP_NEAREST


### `RL_TEXTURE_FILTER_MIP_LINEAR`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_FILTER_MIP_LINEAR
```

```c
#define RL_TEXTURE_FILTER_MIP_LINEAR 0x2703
```


</div>

GL_LINEAR_MIPMAP_LINEAR


### `RL_TEXTURE_FILTER_ANISOTROPIC`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_FILTER_ANISOTROPIC
```

```c
#define RL_TEXTURE_FILTER_ANISOTROPIC 0x3000
```


</div>

Anisotropic filter (custom identifier)


### `RL_TEXTURE_MIPMAP_BIAS_RATIO`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_MIPMAP_BIAS_RATIO
```

```c
#define RL_TEXTURE_MIPMAP_BIAS_RATIO 0x4000
```


</div>

Texture mipmap bias, percentage ratio (custom identifier)


### `RL_TEXTURE_WRAP_REPEAT`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_WRAP_REPEAT
```

```c
#define RL_TEXTURE_WRAP_REPEAT 0x2901
```


</div>

GL_REPEAT


### `RL_TEXTURE_WRAP_CLAMP`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_WRAP_CLAMP
```

```c
#define RL_TEXTURE_WRAP_CLAMP 0x812F
```


</div>

GL_CLAMP_TO_EDGE


### `RL_TEXTURE_WRAP_MIRROR_REPEAT`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_WRAP_MIRROR_REPEAT
```

```c
#define RL_TEXTURE_WRAP_MIRROR_REPEAT 0x8370
```


</div>

GL_MIRRORED_REPEAT


### `RL_TEXTURE_WRAP_MIRROR_CLAMP`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE_WRAP_MIRROR_CLAMP
```

```c
#define RL_TEXTURE_WRAP_MIRROR_CLAMP 0x8742
```


</div>

GL_MIRROR_CLAMP_EXT


### `RL_MODELVIEW`

<div class="lang_hdr">

```ruby
Raylib::RL_MODELVIEW
```

```c
#define RL_MODELVIEW 0x1700
```


</div>

GL_MODELVIEW


### `RL_PROJECTION`

<div class="lang_hdr">

```ruby
Raylib::RL_PROJECTION
```

```c
#define RL_PROJECTION 0x1701
```


</div>

GL_PROJECTION


### `RL_TEXTURE`

<div class="lang_hdr">

```ruby
Raylib::RL_TEXTURE
```

```c
#define RL_TEXTURE 0x1702
```


</div>

GL_TEXTURE


### `RL_LINES`

<div class="lang_hdr">

```ruby
Raylib::RL_LINES
```

```c
#define RL_LINES 0x0001
```


</div>

GL_LINES


### `RL_TRIANGLES`

<div class="lang_hdr">

```ruby
Raylib::RL_TRIANGLES
```

```c
#define RL_TRIANGLES 0x0004
```


</div>

GL_TRIANGLES


### `RL_QUADS`

<div class="lang_hdr">

```ruby
Raylib::RL_QUADS
```

```c
#define RL_QUADS 0x0007
```


</div>

GL_QUADS


### `RL_UNSIGNED_BYTE`

<div class="lang_hdr">

```ruby
Raylib::RL_UNSIGNED_BYTE
```

```c
#define RL_UNSIGNED_BYTE 0x1401
```


</div>

GL_UNSIGNED_BYTE


### `RL_FLOAT`

<div class="lang_hdr">

```ruby
Raylib::RL_FLOAT
```

```c
#define RL_FLOAT 0x1406
```


</div>

GL_FLOAT


### `RL_STREAM_DRAW`

<div class="lang_hdr">

```ruby
Raylib::RL_STREAM_DRAW
```

```c
#define RL_STREAM_DRAW 0x88E0
```


</div>

GL_STREAM_DRAW


### `RL_STREAM_READ`

<div class="lang_hdr">

```ruby
Raylib::RL_STREAM_READ
```

```c
#define RL_STREAM_READ 0x88E1
```


</div>

GL_STREAM_READ


### `RL_STREAM_COPY`

<div class="lang_hdr">

```ruby
Raylib::RL_STREAM_COPY
```

```c
#define RL_STREAM_COPY 0x88E2
```


</div>

GL_STREAM_COPY


### `RL_STATIC_DRAW`

<div class="lang_hdr">

```ruby
Raylib::RL_STATIC_DRAW
```

```c
#define RL_STATIC_DRAW 0x88E4
```


</div>

GL_STATIC_DRAW


### `RL_STATIC_READ`

<div class="lang_hdr">

```ruby
Raylib::RL_STATIC_READ
```

```c
#define RL_STATIC_READ 0x88E5
```


</div>

GL_STATIC_READ


### `RL_STATIC_COPY`

<div class="lang_hdr">

```ruby
Raylib::RL_STATIC_COPY
```

```c
#define RL_STATIC_COPY 0x88E6
```


</div>

GL_STATIC_COPY


### `RL_DYNAMIC_DRAW`

<div class="lang_hdr">

```ruby
Raylib::RL_DYNAMIC_DRAW
```

```c
#define RL_DYNAMIC_DRAW 0x88E8
```


</div>

GL_DYNAMIC_DRAW


### `RL_DYNAMIC_READ`

<div class="lang_hdr">

```ruby
Raylib::RL_DYNAMIC_READ
```

```c
#define RL_DYNAMIC_READ 0x88E9
```


</div>

GL_DYNAMIC_READ


### `RL_DYNAMIC_COPY`

<div class="lang_hdr">

```ruby
Raylib::RL_DYNAMIC_COPY
```

```c
#define RL_DYNAMIC_COPY 0x88EA
```


</div>

GL_DYNAMIC_COPY


### `RL_FRAGMENT_SHADER`

<div class="lang_hdr">

```ruby
Raylib::RL_FRAGMENT_SHADER
```

```c
#define RL_FRAGMENT_SHADER 0x8B30
```


</div>

GL_FRAGMENT_SHADER


### `RL_VERTEX_SHADER`

<div class="lang_hdr">

```ruby
Raylib::RL_VERTEX_SHADER
```

```c
#define RL_VERTEX_SHADER 0x8B31
```


</div>

GL_VERTEX_SHADER


### `RL_COMPUTE_SHADER`

<div class="lang_hdr">

```ruby
Raylib::RL_COMPUTE_SHADER
```

```c
#define RL_COMPUTE_SHADER 0x91B9
```


</div>

GL_COMPUTE_SHADER


### `RL_ZERO`

<div class="lang_hdr">

```ruby
Raylib::RL_ZERO
```

```c
#define RL_ZERO 0
```


</div>

GL_ZERO


### `RL_ONE`

<div class="lang_hdr">

```ruby
Raylib::RL_ONE
```

```c
#define RL_ONE 1
```


</div>

GL_ONE


### `RL_SRC_COLOR`

<div class="lang_hdr">

```ruby
Raylib::RL_SRC_COLOR
```

```c
#define RL_SRC_COLOR 0x0300
```


</div>

GL_SRC_COLOR


### `RL_ONE_MINUS_SRC_COLOR`

<div class="lang_hdr">

```ruby
Raylib::RL_ONE_MINUS_SRC_COLOR
```

```c
#define RL_ONE_MINUS_SRC_COLOR 0x0301
```


</div>

GL_ONE_MINUS_SRC_COLOR


### `RL_SRC_ALPHA`

<div class="lang_hdr">

```ruby
Raylib::RL_SRC_ALPHA
```

```c
#define RL_SRC_ALPHA 0x0302
```


</div>

GL_SRC_ALPHA


### `RL_ONE_MINUS_SRC_ALPHA`

<div class="lang_hdr">

```ruby
Raylib::RL_ONE_MINUS_SRC_ALPHA
```

```c
#define RL_ONE_MINUS_SRC_ALPHA 0x0303
```


</div>

GL_ONE_MINUS_SRC_ALPHA


### `RL_DST_ALPHA`

<div class="lang_hdr">

```ruby
Raylib::RL_DST_ALPHA
```

```c
#define RL_DST_ALPHA 0x0304
```


</div>

GL_DST_ALPHA


### `RL_ONE_MINUS_DST_ALPHA`

<div class="lang_hdr">

```ruby
Raylib::RL_ONE_MINUS_DST_ALPHA
```

```c
#define RL_ONE_MINUS_DST_ALPHA 0x0305
```


</div>

GL_ONE_MINUS_DST_ALPHA


### `RL_DST_COLOR`

<div class="lang_hdr">

```ruby
Raylib::RL_DST_COLOR
```

```c
#define RL_DST_COLOR 0x0306
```


</div>

GL_DST_COLOR


### `RL_ONE_MINUS_DST_COLOR`

<div class="lang_hdr">

```ruby
Raylib::RL_ONE_MINUS_DST_COLOR
```

```c
#define RL_ONE_MINUS_DST_COLOR 0x0307
```


</div>

GL_ONE_MINUS_DST_COLOR


### `RL_SRC_ALPHA_SATURATE`

<div class="lang_hdr">

```ruby
Raylib::RL_SRC_ALPHA_SATURATE
```

```c
#define RL_SRC_ALPHA_SATURATE 0x0308
```


</div>

GL_SRC_ALPHA_SATURATE


### `RL_CONSTANT_COLOR`

<div class="lang_hdr">

```ruby
Raylib::RL_CONSTANT_COLOR
```

```c
#define RL_CONSTANT_COLOR 0x8001
```


</div>

GL_CONSTANT_COLOR


### `RL_ONE_MINUS_CONSTANT_COLOR`

<div class="lang_hdr">

```ruby
Raylib::RL_ONE_MINUS_CONSTANT_COLOR
```

```c
#define RL_ONE_MINUS_CONSTANT_COLOR 0x8002
```


</div>

GL_ONE_MINUS_CONSTANT_COLOR


### `RL_CONSTANT_ALPHA`

<div class="lang_hdr">

```ruby
Raylib::RL_CONSTANT_ALPHA
```

```c
#define RL_CONSTANT_ALPHA 0x8003
```


</div>

GL_CONSTANT_ALPHA


### `RL_ONE_MINUS_CONSTANT_ALPHA`

<div class="lang_hdr">

```ruby
Raylib::RL_ONE_MINUS_CONSTANT_ALPHA
```

```c
#define RL_ONE_MINUS_CONSTANT_ALPHA 0x8004
```


</div>

GL_ONE_MINUS_CONSTANT_ALPHA


### `RL_FUNC_ADD`

<div class="lang_hdr">

```ruby
Raylib::RL_FUNC_ADD
```

```c
#define RL_FUNC_ADD 0x8006
```


</div>

GL_FUNC_ADD


### `RL_MIN`

<div class="lang_hdr">

```ruby
Raylib::RL_MIN
```

```c
#define RL_MIN 0x8007
```


</div>

GL_MIN


### `RL_MAX`

<div class="lang_hdr">

```ruby
Raylib::RL_MAX
```

```c
#define RL_MAX 0x8008
```


</div>

GL_MAX


### `RL_FUNC_SUBTRACT`

<div class="lang_hdr">

```ruby
Raylib::RL_FUNC_SUBTRACT
```

```c
#define RL_FUNC_SUBTRACT 0x800A
```


</div>

GL_FUNC_SUBTRACT


### `RL_FUNC_REVERSE_SUBTRACT`

<div class="lang_hdr">

```ruby
Raylib::RL_FUNC_REVERSE_SUBTRACT
```

```c
#define RL_FUNC_REVERSE_SUBTRACT 0x800B
```


</div>

GL_FUNC_REVERSE_SUBTRACT


### `RL_BLEND_EQUATION`

<div class="lang_hdr">

```ruby
Raylib::RL_BLEND_EQUATION
```

```c
#define RL_BLEND_EQUATION 0x8009
```


</div>

GL_BLEND_EQUATION


### `RL_BLEND_EQUATION_RGB`

<div class="lang_hdr">

```ruby
Raylib::RL_BLEND_EQUATION_RGB
```

```c
#define RL_BLEND_EQUATION_RGB 0x8009
```


</div>

GL_BLEND_EQUATION_RGB   // (Same as BLEND_EQUATION)


### `RL_BLEND_EQUATION_ALPHA`

<div class="lang_hdr">

```ruby
Raylib::RL_BLEND_EQUATION_ALPHA
```

```c
#define RL_BLEND_EQUATION_ALPHA 0x883D
```


</div>

GL_BLEND_EQUATION_ALPHA


### `RL_BLEND_DST_RGB`

<div class="lang_hdr">

```ruby
Raylib::RL_BLEND_DST_RGB
```

```c
#define RL_BLEND_DST_RGB 0x80C8
```


</div>

GL_BLEND_DST_RGB


### `RL_BLEND_SRC_RGB`

<div class="lang_hdr">

```ruby
Raylib::RL_BLEND_SRC_RGB
```

```c
#define RL_BLEND_SRC_RGB 0x80C9
```


</div>

GL_BLEND_SRC_RGB


### `RL_BLEND_DST_ALPHA`

<div class="lang_hdr">

```ruby
Raylib::RL_BLEND_DST_ALPHA
```

```c
#define RL_BLEND_DST_ALPHA 0x80CA
```


</div>

GL_BLEND_DST_ALPHA


### `RL_BLEND_SRC_ALPHA`

<div class="lang_hdr">

```ruby
Raylib::RL_BLEND_SRC_ALPHA
```

```c
#define RL_BLEND_SRC_ALPHA 0x80CB
```


</div>

GL_BLEND_SRC_ALPHA


### `RL_BLEND_COLOR`

<div class="lang_hdr">

```ruby
Raylib::RL_BLEND_COLOR
```

```c
#define RL_BLEND_COLOR 0x8005
```


</div>

GL_BLEND_COLOR


### `RL_READ_FRAMEBUFFER`

<div class="lang_hdr">

```ruby
Raylib::RL_READ_FRAMEBUFFER
```

```c
#define RL_READ_FRAMEBUFFER 0x8CA8
```


</div>

GL_READ_FRAMEBUFFER


### `RL_DRAW_FRAMEBUFFER`

<div class="lang_hdr">

```ruby
Raylib::RL_DRAW_FRAMEBUFFER
```

```c
#define RL_DRAW_FRAMEBUFFER 0x8CA9
```


</div>

GL_DRAW_FRAMEBUFFER


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_POSITION`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_POSITION
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_POSITION 0
```


</div>

Default shader vertex attribute location: vertexPosition


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_TEXCOORD`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_TEXCOORD
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_TEXCOORD 1
```


</div>

Default shader vertex attribute location: vertexTexCoord


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_NORMAL`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_NORMAL
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_NORMAL 2
```


</div>

Default shader vertex attribute location: vertexNormal


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_COLOR`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_COLOR
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_COLOR 3
```


</div>

Default shader vertex attribute location: vertexColor


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_TANGENT`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_TANGENT
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_TANGENT 4
```


</div>

Default shader vertex attribute location: vertexTangent


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_TEXCOORD2`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_TEXCOORD2
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_TEXCOORD2 5
```


</div>

Default shader vertex attribute location: vertexTexCoord2


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_INDICES`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_INDICES
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_INDICES 6
```


</div>

Default shader vertex attribute location: vertexBoneIndices


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_BONEINDICES`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_BONEINDICES
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_BONEINDICES 7
```


</div>

Default shader vertex attribute location: vertexBoneIndices


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_BONEWEIGHTS`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_BONEWEIGHTS
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_BONEWEIGHTS 8
```


</div>

Default shader vertex attribute location: vertexBoneWeights


### `RL_DEFAULT_SHADER_ATTRIB_LOCATION_INSTANCETRANSFORM`

<div class="lang_hdr">

```ruby
Raylib::RL_DEFAULT_SHADER_ATTRIB_LOCATION_INSTANCETRANSFORM
```

```c
#define RL_DEFAULT_SHADER_ATTRIB_LOCATION_INSTANCETRANSFORM 9
```


</div>

Default shader vertex attribute location: instanceTransform


### `RL_OPENGL_SOFTWARE`

```ruby
Raylib::RL_OPENGL_SOFTWARE
# ->  0
```

Member of `enum rlGlVersion`, "OpenGL version".

Software rendering


### `RL_OPENGL_11`

```ruby
Raylib::RL_OPENGL_11
# ->  1
```

Member of `enum rlGlVersion`, "OpenGL version".

OpenGL 1.1


### `RL_OPENGL_21`

```ruby
Raylib::RL_OPENGL_21
# ->  2
```

Member of `enum rlGlVersion`, "OpenGL version".

OpenGL 2.1 (GLSL 120)


### `RL_OPENGL_33`

```ruby
Raylib::RL_OPENGL_33
# ->  3
```

Member of `enum rlGlVersion`, "OpenGL version".

OpenGL 3.3 (GLSL 330)


### `RL_OPENGL_43`

```ruby
Raylib::RL_OPENGL_43
# ->  4
```

Member of `enum rlGlVersion`, "OpenGL version".

OpenGL 4.3 (using GLSL 330)


### `RL_OPENGL_ES_20`

```ruby
Raylib::RL_OPENGL_ES_20
# ->  5
```

Member of `enum rlGlVersion`, "OpenGL version".

OpenGL ES 2.0 (GLSL 100)


### `RL_OPENGL_ES_30`

```ruby
Raylib::RL_OPENGL_ES_30
# ->  6
```

Member of `enum rlGlVersion`, "OpenGL version".

OpenGL ES 3.0 (GLSL 300 es)


### `RL_LOG_ALL`

```ruby
Raylib::RL_LOG_ALL
# ->  0
```

Member of `enum rlTraceLogLevel`, "Trace log level".

Display all logs


### `RL_LOG_TRACE`

```ruby
Raylib::RL_LOG_TRACE
# ->  1
```

Member of `enum rlTraceLogLevel`, "Trace log level".

Trace logging, intended for internal use only


### `RL_LOG_DEBUG`

```ruby
Raylib::RL_LOG_DEBUG
# ->  2
```

Member of `enum rlTraceLogLevel`, "Trace log level".

Debug logging, used for internal debugging, it should be disabled on release builds


### `RL_LOG_INFO`

```ruby
Raylib::RL_LOG_INFO
# ->  3
```

Member of `enum rlTraceLogLevel`, "Trace log level".

Info logging, used for program execution info


### `RL_LOG_WARNING`

```ruby
Raylib::RL_LOG_WARNING
# ->  4
```

Member of `enum rlTraceLogLevel`, "Trace log level".

Warning logging, used on recoverable failures


### `RL_LOG_ERROR`

```ruby
Raylib::RL_LOG_ERROR
# ->  5
```

Member of `enum rlTraceLogLevel`, "Trace log level".

Error logging, used on unrecoverable failures


### `RL_LOG_FATAL`

```ruby
Raylib::RL_LOG_FATAL
# ->  6
```

Member of `enum rlTraceLogLevel`, "Trace log level".

Fatal logging, used to abort program: exit(EXIT_FAILURE)


### `RL_LOG_NONE`

```ruby
Raylib::RL_LOG_NONE
# ->  7
```

Member of `enum rlTraceLogLevel`, "Trace log level".

Disable logging


### `RL_PIXELFORMAT_UNCOMPRESSED_GRAYSCALE`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_GRAYSCALE
# ->  1
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

8 bit per pixel (no alpha)


### `RL_PIXELFORMAT_UNCOMPRESSED_GRAY_ALPHA`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_GRAY_ALPHA
# ->  2
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

8*2 bpp (2 channels)


### `RL_PIXELFORMAT_UNCOMPRESSED_R5G6B5`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R5G6B5
# ->  3
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

16 bpp


### `RL_PIXELFORMAT_UNCOMPRESSED_R8G8B8`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R8G8B8
# ->  4
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

24 bpp


### `RL_PIXELFORMAT_UNCOMPRESSED_R5G5B5A1`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R5G5B5A1
# ->  5
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

16 bpp (1 bit alpha)


### `RL_PIXELFORMAT_UNCOMPRESSED_R4G4B4A4`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R4G4B4A4
# ->  6
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

16 bpp (4 bit alpha)


### `RL_PIXELFORMAT_UNCOMPRESSED_R8G8B8A8`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R8G8B8A8
# ->  7
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

32 bpp


### `RL_PIXELFORMAT_UNCOMPRESSED_R32`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R32
# ->  8
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

32 bpp (1 channel - float)


### `RL_PIXELFORMAT_UNCOMPRESSED_R32G32B32`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R32G32B32
# ->  9
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

32*3 bpp (3 channels - float)


### `RL_PIXELFORMAT_UNCOMPRESSED_R32G32B32A32`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R32G32B32A32
# ->  10
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

32*4 bpp (4 channels - float)


### `RL_PIXELFORMAT_UNCOMPRESSED_R16`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R16
# ->  11
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

16 bpp (1 channel - half float)


### `RL_PIXELFORMAT_UNCOMPRESSED_R16G16B16`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R16G16B16
# ->  12
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

16*3 bpp (3 channels - half float)


### `RL_PIXELFORMAT_UNCOMPRESSED_R16G16B16A16`

```ruby
Raylib::RL_PIXELFORMAT_UNCOMPRESSED_R16G16B16A16
# ->  13
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

16*4 bpp (4 channels - half float)


### `RL_PIXELFORMAT_COMPRESSED_DXT1_RGB`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_DXT1_RGB
# ->  14
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

4 bpp (no alpha)


### `RL_PIXELFORMAT_COMPRESSED_DXT1_RGBA`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_DXT1_RGBA
# ->  15
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

4 bpp (1 bit alpha)


### `RL_PIXELFORMAT_COMPRESSED_DXT3_RGBA`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_DXT3_RGBA
# ->  16
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

8 bpp


### `RL_PIXELFORMAT_COMPRESSED_DXT5_RGBA`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_DXT5_RGBA
# ->  17
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

8 bpp


### `RL_PIXELFORMAT_COMPRESSED_ETC1_RGB`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_ETC1_RGB
# ->  18
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

4 bpp


### `RL_PIXELFORMAT_COMPRESSED_ETC2_RGB`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_ETC2_RGB
# ->  19
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

4 bpp


### `RL_PIXELFORMAT_COMPRESSED_ETC2_EAC_RGBA`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_ETC2_EAC_RGBA
# ->  20
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

8 bpp


### `RL_PIXELFORMAT_COMPRESSED_PVRT_RGB`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_PVRT_RGB
# ->  21
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

4 bpp


### `RL_PIXELFORMAT_COMPRESSED_PVRT_RGBA`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_PVRT_RGBA
# ->  22
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

4 bpp


### `RL_PIXELFORMAT_COMPRESSED_ASTC_4x4_RGBA`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_ASTC_4x4_RGBA
# ->  23
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

8 bpp


### `RL_PIXELFORMAT_COMPRESSED_ASTC_8x8_RGBA`

```ruby
Raylib::RL_PIXELFORMAT_COMPRESSED_ASTC_8x8_RGBA
# ->  24
```

Member of `enum rlPixelFormat`, "Texture pixel formats".

2 bpp


### `RL_TEXTURE_FILTER_POINT`

```ruby
Raylib::RL_TEXTURE_FILTER_POINT
# ->  0
```

Member of `enum rlTextureFilter`, "Texture parameters: filter mode".

No filter, pixel approximation


### `RL_TEXTURE_FILTER_BILINEAR`

```ruby
Raylib::RL_TEXTURE_FILTER_BILINEAR
# ->  1
```

Member of `enum rlTextureFilter`, "Texture parameters: filter mode".

Linear filtering


### `RL_TEXTURE_FILTER_TRILINEAR`

```ruby
Raylib::RL_TEXTURE_FILTER_TRILINEAR
# ->  2
```

Member of `enum rlTextureFilter`, "Texture parameters: filter mode".

Trilinear filtering (linear with mipmaps)


### `RL_TEXTURE_FILTER_ANISOTROPIC_4X`

```ruby
Raylib::RL_TEXTURE_FILTER_ANISOTROPIC_4X
# ->  3
```

Member of `enum rlTextureFilter`, "Texture parameters: filter mode".

Anisotropic filtering 4x


### `RL_TEXTURE_FILTER_ANISOTROPIC_8X`

```ruby
Raylib::RL_TEXTURE_FILTER_ANISOTROPIC_8X
# ->  4
```

Member of `enum rlTextureFilter`, "Texture parameters: filter mode".

Anisotropic filtering 8x


### `RL_TEXTURE_FILTER_ANISOTROPIC_16X`

```ruby
Raylib::RL_TEXTURE_FILTER_ANISOTROPIC_16X
# ->  5
```

Member of `enum rlTextureFilter`, "Texture parameters: filter mode".

Anisotropic filtering 16x


### `RL_BLEND_ALPHA`

```ruby
Raylib::RL_BLEND_ALPHA
# ->  0
```

Member of `enum rlBlendMode`, "Color blending modes (pre-defined)".

Blend textures considering alpha (default)


### `RL_BLEND_ADDITIVE`

```ruby
Raylib::RL_BLEND_ADDITIVE
# ->  1
```

Member of `enum rlBlendMode`, "Color blending modes (pre-defined)".

Blend textures adding colors


### `RL_BLEND_MULTIPLIED`

```ruby
Raylib::RL_BLEND_MULTIPLIED
# ->  2
```

Member of `enum rlBlendMode`, "Color blending modes (pre-defined)".

Blend textures multiplying colors


### `RL_BLEND_ADD_COLORS`

```ruby
Raylib::RL_BLEND_ADD_COLORS
# ->  3
```

Member of `enum rlBlendMode`, "Color blending modes (pre-defined)".

Blend textures adding colors (alternative)


### `RL_BLEND_SUBTRACT_COLORS`

```ruby
Raylib::RL_BLEND_SUBTRACT_COLORS
# ->  4
```

Member of `enum rlBlendMode`, "Color blending modes (pre-defined)".

Blend textures subtracting colors (alternative)


### `RL_BLEND_ALPHA_PREMULTIPLY`

```ruby
Raylib::RL_BLEND_ALPHA_PREMULTIPLY
# ->  5
```

Member of `enum rlBlendMode`, "Color blending modes (pre-defined)".

Blend premultiplied textures considering alpha


### `RL_BLEND_CUSTOM`

```ruby
Raylib::RL_BLEND_CUSTOM
# ->  6
```

Member of `enum rlBlendMode`, "Color blending modes (pre-defined)".

Blend textures using custom src/dst factors (use rlSetBlendFactors())


### `RL_BLEND_CUSTOM_SEPARATE`

```ruby
Raylib::RL_BLEND_CUSTOM_SEPARATE
# ->  7
```

Member of `enum rlBlendMode`, "Color blending modes (pre-defined)".

Blend textures using custom src/dst factors (use rlSetBlendFactorsSeparate())


### `RL_SHADER_LOC_VERTEX_POSITION`

```ruby
Raylib::RL_SHADER_LOC_VERTEX_POSITION
# ->  0
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vertex attribute: position


### `RL_SHADER_LOC_VERTEX_TEXCOORD01`

```ruby
Raylib::RL_SHADER_LOC_VERTEX_TEXCOORD01
# ->  1
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vertex attribute: texcoord01


### `RL_SHADER_LOC_VERTEX_TEXCOORD02`

```ruby
Raylib::RL_SHADER_LOC_VERTEX_TEXCOORD02
# ->  2
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vertex attribute: texcoord02


### `RL_SHADER_LOC_VERTEX_NORMAL`

```ruby
Raylib::RL_SHADER_LOC_VERTEX_NORMAL
# ->  3
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vertex attribute: normal


### `RL_SHADER_LOC_VERTEX_TANGENT`

```ruby
Raylib::RL_SHADER_LOC_VERTEX_TANGENT
# ->  4
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vertex attribute: tangent


### `RL_SHADER_LOC_VERTEX_COLOR`

```ruby
Raylib::RL_SHADER_LOC_VERTEX_COLOR
# ->  5
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vertex attribute: color


### `RL_SHADER_LOC_MATRIX_MVP`

```ruby
Raylib::RL_SHADER_LOC_MATRIX_MVP
# ->  6
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: matrix uniform: model-view-projection


### `RL_SHADER_LOC_MATRIX_VIEW`

```ruby
Raylib::RL_SHADER_LOC_MATRIX_VIEW
# ->  7
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: matrix uniform: view (camera transform)


### `RL_SHADER_LOC_MATRIX_PROJECTION`

```ruby
Raylib::RL_SHADER_LOC_MATRIX_PROJECTION
# ->  8
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: matrix uniform: projection


### `RL_SHADER_LOC_MATRIX_MODEL`

```ruby
Raylib::RL_SHADER_LOC_MATRIX_MODEL
# ->  9
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: matrix uniform: model (transform)


### `RL_SHADER_LOC_MATRIX_NORMAL`

```ruby
Raylib::RL_SHADER_LOC_MATRIX_NORMAL
# ->  10
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: matrix uniform: normal


### `RL_SHADER_LOC_VECTOR_VIEW`

```ruby
Raylib::RL_SHADER_LOC_VECTOR_VIEW
# ->  11
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vector uniform: view


### `RL_SHADER_LOC_COLOR_DIFFUSE`

```ruby
Raylib::RL_SHADER_LOC_COLOR_DIFFUSE
# ->  12
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vector uniform: diffuse color


### `RL_SHADER_LOC_COLOR_SPECULAR`

```ruby
Raylib::RL_SHADER_LOC_COLOR_SPECULAR
# ->  13
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vector uniform: specular color


### `RL_SHADER_LOC_COLOR_AMBIENT`

```ruby
Raylib::RL_SHADER_LOC_COLOR_AMBIENT
# ->  14
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: vector uniform: ambient color


### `RL_SHADER_LOC_MAP_ALBEDO`

```ruby
Raylib::RL_SHADER_LOC_MAP_ALBEDO
# ->  15
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: sampler2d texture: albedo (same as: RL_SHADER_LOC_MAP_DIFFUSE)


### `RL_SHADER_LOC_MAP_METALNESS`

```ruby
Raylib::RL_SHADER_LOC_MAP_METALNESS
# ->  16
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: sampler2d texture: metalness (same as: RL_SHADER_LOC_MAP_SPECULAR)


### `RL_SHADER_LOC_MAP_NORMAL`

```ruby
Raylib::RL_SHADER_LOC_MAP_NORMAL
# ->  17
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: sampler2d texture: normal


### `RL_SHADER_LOC_MAP_ROUGHNESS`

```ruby
Raylib::RL_SHADER_LOC_MAP_ROUGHNESS
# ->  18
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: sampler2d texture: roughness


### `RL_SHADER_LOC_MAP_OCCLUSION`

```ruby
Raylib::RL_SHADER_LOC_MAP_OCCLUSION
# ->  19
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: sampler2d texture: occlusion


### `RL_SHADER_LOC_MAP_EMISSION`

```ruby
Raylib::RL_SHADER_LOC_MAP_EMISSION
# ->  20
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: sampler2d texture: emission


### `RL_SHADER_LOC_MAP_HEIGHT`

```ruby
Raylib::RL_SHADER_LOC_MAP_HEIGHT
# ->  21
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: sampler2d texture: height


### `RL_SHADER_LOC_MAP_CUBEMAP`

```ruby
Raylib::RL_SHADER_LOC_MAP_CUBEMAP
# ->  22
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: samplerCube texture: cubemap


### `RL_SHADER_LOC_MAP_IRRADIANCE`

```ruby
Raylib::RL_SHADER_LOC_MAP_IRRADIANCE
# ->  23
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: samplerCube texture: irradiance


### `RL_SHADER_LOC_MAP_PREFILTER`

```ruby
Raylib::RL_SHADER_LOC_MAP_PREFILTER
# ->  24
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: samplerCube texture: prefilter


### `RL_SHADER_LOC_MAP_BRDF`

```ruby
Raylib::RL_SHADER_LOC_MAP_BRDF
# ->  25
```

Member of `enum rlShaderLocationIndex`, "Shader location point type".

Shader location: sampler2d texture: brdf


### `RL_SHADER_LOC_MAP_DIFFUSE`

<div class="lang_hdr">

```ruby
Raylib::RL_SHADER_LOC_MAP_DIFFUSE
```

```c
#define RL_SHADER_LOC_MAP_DIFFUSE RL_SHADER_LOC_MAP_ALBEDO
```


</div>

Shader location (same as [`RL_SHADER_LOC_MAP_ALBEDO`](#rl_shader_loc_map_albedo)


### `RL_SHADER_LOC_MAP_SPECULAR`

<div class="lang_hdr">

```ruby
Raylib::RL_SHADER_LOC_MAP_SPECULAR
```

```c
#define RL_SHADER_LOC_MAP_SPECULAR RL_SHADER_LOC_MAP_METALNESS
```


</div>

Shader location (same as [`RL_SHADER_LOC_MAP_METALNESS`](#rl_shader_loc_map_metalness)


### `RL_SHADER_UNIFORM_FLOAT`

```ruby
Raylib::RL_SHADER_UNIFORM_FLOAT
# ->  0
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: float


### `RL_SHADER_UNIFORM_VEC2`

```ruby
Raylib::RL_SHADER_UNIFORM_VEC2
# ->  1
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: vec2 (2 float)


### `RL_SHADER_UNIFORM_VEC3`

```ruby
Raylib::RL_SHADER_UNIFORM_VEC3
# ->  2
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: vec3 (3 float)


### `RL_SHADER_UNIFORM_VEC4`

```ruby
Raylib::RL_SHADER_UNIFORM_VEC4
# ->  3
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: vec4 (4 float)


### `RL_SHADER_UNIFORM_INT`

```ruby
Raylib::RL_SHADER_UNIFORM_INT
# ->  4
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: int


### `RL_SHADER_UNIFORM_IVEC2`

```ruby
Raylib::RL_SHADER_UNIFORM_IVEC2
# ->  5
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: ivec2 (2 int)


### `RL_SHADER_UNIFORM_IVEC3`

```ruby
Raylib::RL_SHADER_UNIFORM_IVEC3
# ->  6
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: ivec3 (3 int)


### `RL_SHADER_UNIFORM_IVEC4`

```ruby
Raylib::RL_SHADER_UNIFORM_IVEC4
# ->  7
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: ivec4 (4 int)


### `RL_SHADER_UNIFORM_UINT`

```ruby
Raylib::RL_SHADER_UNIFORM_UINT
# ->  8
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: unsigned int


### `RL_SHADER_UNIFORM_UIVEC2`

```ruby
Raylib::RL_SHADER_UNIFORM_UIVEC2
# ->  9
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: uivec2 (2 unsigned int)


### `RL_SHADER_UNIFORM_UIVEC3`

```ruby
Raylib::RL_SHADER_UNIFORM_UIVEC3
# ->  10
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: uivec3 (3 unsigned int)


### `RL_SHADER_UNIFORM_UIVEC4`

```ruby
Raylib::RL_SHADER_UNIFORM_UIVEC4
# ->  11
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: uivec4 (4 unsigned int)


### `RL_SHADER_UNIFORM_SAMPLER2D`

```ruby
Raylib::RL_SHADER_UNIFORM_SAMPLER2D
# ->  12
```

Member of `enum rlShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: sampler2d


### `RL_SHADER_ATTRIB_FLOAT`

```ruby
Raylib::RL_SHADER_ATTRIB_FLOAT
# ->  0
```

Member of `enum rlShaderAttributeDataType`, "Shader attribute data types".

Shader attribute type: float


### `RL_SHADER_ATTRIB_VEC2`

```ruby
Raylib::RL_SHADER_ATTRIB_VEC2
# ->  1
```

Member of `enum rlShaderAttributeDataType`, "Shader attribute data types".

Shader attribute type: vec2 (2 float)


### `RL_SHADER_ATTRIB_VEC3`

```ruby
Raylib::RL_SHADER_ATTRIB_VEC3
# ->  2
```

Member of `enum rlShaderAttributeDataType`, "Shader attribute data types".

Shader attribute type: vec3 (3 float)


### `RL_SHADER_ATTRIB_VEC4`

```ruby
Raylib::RL_SHADER_ATTRIB_VEC4
# ->  3
```

Member of `enum rlShaderAttributeDataType`, "Shader attribute data types".

Shader attribute type: vec4 (4 float)


### `RL_ATTACHMENT_COLOR_CHANNEL0`

```ruby
Raylib::RL_ATTACHMENT_COLOR_CHANNEL0
# ->  0
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: color 0


### `RL_ATTACHMENT_COLOR_CHANNEL1`

```ruby
Raylib::RL_ATTACHMENT_COLOR_CHANNEL1
# ->  1
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: color 1


### `RL_ATTACHMENT_COLOR_CHANNEL2`

```ruby
Raylib::RL_ATTACHMENT_COLOR_CHANNEL2
# ->  2
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: color 2


### `RL_ATTACHMENT_COLOR_CHANNEL3`

```ruby
Raylib::RL_ATTACHMENT_COLOR_CHANNEL3
# ->  3
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: color 3


### `RL_ATTACHMENT_COLOR_CHANNEL4`

```ruby
Raylib::RL_ATTACHMENT_COLOR_CHANNEL4
# ->  4
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: color 4


### `RL_ATTACHMENT_COLOR_CHANNEL5`

```ruby
Raylib::RL_ATTACHMENT_COLOR_CHANNEL5
# ->  5
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: color 5


### `RL_ATTACHMENT_COLOR_CHANNEL6`

```ruby
Raylib::RL_ATTACHMENT_COLOR_CHANNEL6
# ->  6
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: color 6


### `RL_ATTACHMENT_COLOR_CHANNEL7`

```ruby
Raylib::RL_ATTACHMENT_COLOR_CHANNEL7
# ->  7
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: color 7


### `RL_ATTACHMENT_DEPTH`

```ruby
Raylib::RL_ATTACHMENT_DEPTH
# ->  100
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: depth


### `RL_ATTACHMENT_STENCIL`

```ruby
Raylib::RL_ATTACHMENT_STENCIL
# ->  200
```

Member of `enum rlFramebufferAttachType`, "Framebuffer attachment type".

Framebuffer attachment type: stencil


### `RL_ATTACHMENT_CUBEMAP_POSITIVE_X`

```ruby
Raylib::RL_ATTACHMENT_CUBEMAP_POSITIVE_X
# ->  0
```

Member of `enum rlFramebufferAttachTextureType`, "Framebuffer texture attachment type".

Framebuffer texture attachment type: cubemap, +X side


### `RL_ATTACHMENT_CUBEMAP_NEGATIVE_X`

```ruby
Raylib::RL_ATTACHMENT_CUBEMAP_NEGATIVE_X
# ->  1
```

Member of `enum rlFramebufferAttachTextureType`, "Framebuffer texture attachment type".

Framebuffer texture attachment type: cubemap, -X side


### `RL_ATTACHMENT_CUBEMAP_POSITIVE_Y`

```ruby
Raylib::RL_ATTACHMENT_CUBEMAP_POSITIVE_Y
# ->  2
```

Member of `enum rlFramebufferAttachTextureType`, "Framebuffer texture attachment type".

Framebuffer texture attachment type: cubemap, +Y side


### `RL_ATTACHMENT_CUBEMAP_NEGATIVE_Y`

```ruby
Raylib::RL_ATTACHMENT_CUBEMAP_NEGATIVE_Y
# ->  3
```

Member of `enum rlFramebufferAttachTextureType`, "Framebuffer texture attachment type".

Framebuffer texture attachment type: cubemap, -Y side


### `RL_ATTACHMENT_CUBEMAP_POSITIVE_Z`

```ruby
Raylib::RL_ATTACHMENT_CUBEMAP_POSITIVE_Z
# ->  4
```

Member of `enum rlFramebufferAttachTextureType`, "Framebuffer texture attachment type".

Framebuffer texture attachment type: cubemap, +Z side


### `RL_ATTACHMENT_CUBEMAP_NEGATIVE_Z`

```ruby
Raylib::RL_ATTACHMENT_CUBEMAP_NEGATIVE_Z
# ->  5
```

Member of `enum rlFramebufferAttachTextureType`, "Framebuffer texture attachment type".

Framebuffer texture attachment type: cubemap, -Z side


### `RL_ATTACHMENT_TEXTURE2D`

```ruby
Raylib::RL_ATTACHMENT_TEXTURE2D
# ->  100
```

Member of `enum rlFramebufferAttachTextureType`, "Framebuffer texture attachment type".

Framebuffer texture attachment type: texture2d


### `RL_ATTACHMENT_RENDERBUFFER`

```ruby
Raylib::RL_ATTACHMENT_RENDERBUFFER
# ->  200
```

Member of `enum rlFramebufferAttachTextureType`, "Framebuffer texture attachment type".

Framebuffer texture attachment type: renderbuffer


### `RL_CULL_FACE_FRONT`

```ruby
Raylib::RL_CULL_FACE_FRONT
# ->  0
```

Member of `enum rlCullMode`, "Face culling mode".

Cull FRONT faces


### `RL_CULL_FACE_BACK`

```ruby
Raylib::RL_CULL_FACE_BACK
# ->  1
```

Member of `enum rlCullMode`, "Face culling mode".

Cull BACK faces


