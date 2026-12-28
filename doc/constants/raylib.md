# raylib

## Constants

### `RAYLIB_VERSION_MAJOR`

<div class="lang_hdr">

```ruby
Raylib::RAYLIB_VERSION_MAJOR
```

```c
#define RAYLIB_VERSION_MAJOR 6
```


</div>




### `RAYLIB_VERSION_MINOR`

<div class="lang_hdr">

```ruby
Raylib::RAYLIB_VERSION_MINOR
```

```c
#define RAYLIB_VERSION_MINOR 2
```


</div>




### `RAYLIB_VERSION_PATCH`

<div class="lang_hdr">

```ruby
Raylib::RAYLIB_VERSION_PATCH
```

```c
#define RAYLIB_VERSION_PATCH 0
```


</div>




### `RAYLIB_VERSION`

<div class="lang_hdr">

```ruby
Raylib::RAYLIB_VERSION
```

```c
#define RAYLIB_VERSION 6.2
```


</div>




### `DEG2RAD`

<div class="lang_hdr">

```ruby
Raylib::DEG2RAD
```

```c
#define DEG2RAD (PI/180.0f)
```


</div>

Degrees to radians conversion constant


### `RAD2DEG`

<div class="lang_hdr">

```ruby
Raylib::RAD2DEG
```

```c
#define RAD2DEG (180.0f/PI)
```


</div>

Radians to degrees conversion constant


### `FLAG_VSYNC_HINT`

```ruby
Raylib::FLAG_VSYNC_HINT
# ->  64
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to try enabling V-Sync on GPU


### `FLAG_FULLSCREEN_MODE`

```ruby
Raylib::FLAG_FULLSCREEN_MODE
# ->  2
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to run program in fullscreen


### `FLAG_WINDOW_RESIZABLE`

```ruby
Raylib::FLAG_WINDOW_RESIZABLE
# ->  4
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to allow resizable window


### `FLAG_WINDOW_UNDECORATED`

```ruby
Raylib::FLAG_WINDOW_UNDECORATED
# ->  8
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to disable window decoration (frame and buttons)


### `FLAG_WINDOW_HIDDEN`

```ruby
Raylib::FLAG_WINDOW_HIDDEN
# ->  128
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to hide window


### `FLAG_WINDOW_MINIMIZED`

```ruby
Raylib::FLAG_WINDOW_MINIMIZED
# ->  512
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to minimize window (iconify)


### `FLAG_WINDOW_MAXIMIZED`

```ruby
Raylib::FLAG_WINDOW_MAXIMIZED
# ->  1024
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to maximize window (expanded to monitor)


### `FLAG_WINDOW_UNFOCUSED`

```ruby
Raylib::FLAG_WINDOW_UNFOCUSED
# ->  2048
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to window non focused


### `FLAG_WINDOW_TOPMOST`

```ruby
Raylib::FLAG_WINDOW_TOPMOST
# ->  4096
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to window always on top


### `FLAG_WINDOW_ALWAYS_RUN`

```ruby
Raylib::FLAG_WINDOW_ALWAYS_RUN
# ->  256
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to allow windows running while minimized


### `FLAG_WINDOW_TRANSPARENT`

```ruby
Raylib::FLAG_WINDOW_TRANSPARENT
# ->  16
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to allow transparent framebuffer


### `FLAG_WINDOW_HIGHDPI`

```ruby
Raylib::FLAG_WINDOW_HIGHDPI
# ->  8192
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to support HighDPI


### `FLAG_WINDOW_MOUSE_PASSTHROUGH`

```ruby
Raylib::FLAG_WINDOW_MOUSE_PASSTHROUGH
# ->  16384
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to support mouse passthrough, only supported when FLAG_WINDOW_UNDECORATED


### `FLAG_BORDERLESS_WINDOWED_MODE`

```ruby
Raylib::FLAG_BORDERLESS_WINDOWED_MODE
# ->  32768
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to run program in borderless windowed mode


### `FLAG_MSAA_4X_HINT`

```ruby
Raylib::FLAG_MSAA_4X_HINT
# ->  32
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to try enabling MSAA 4X


### `FLAG_INTERLACED_HINT`

```ruby
Raylib::FLAG_INTERLACED_HINT
# ->  65536
```

Member of `enum ConfigFlags`, "System/Window config flags".

Set to try enabling interlaced video format (for V3D)


### `LOG_ALL`

```ruby
Raylib::LOG_ALL
# ->  0
```

Member of `enum TraceLogLevel`, "Trace log level".

Display all logs


### `LOG_TRACE`

```ruby
Raylib::LOG_TRACE
# ->  1
```

Member of `enum TraceLogLevel`, "Trace log level".

Trace logging, intended for internal use only


### `LOG_DEBUG`

```ruby
Raylib::LOG_DEBUG
# ->  2
```

Member of `enum TraceLogLevel`, "Trace log level".

Debug logging, used for internal debugging, it should be disabled on release builds


### `LOG_INFO`

```ruby
Raylib::LOG_INFO
# ->  3
```

Member of `enum TraceLogLevel`, "Trace log level".

Info logging, used for program execution info


### `LOG_WARNING`

```ruby
Raylib::LOG_WARNING
# ->  4
```

Member of `enum TraceLogLevel`, "Trace log level".

Warning logging, used on recoverable failures


### `LOG_ERROR`

```ruby
Raylib::LOG_ERROR
# ->  5
```

Member of `enum TraceLogLevel`, "Trace log level".

Error logging, used on unrecoverable failures


### `LOG_FATAL`

```ruby
Raylib::LOG_FATAL
# ->  6
```

Member of `enum TraceLogLevel`, "Trace log level".

Fatal logging, used to abort program: exit(EXIT_FAILURE)


### `LOG_NONE`

```ruby
Raylib::LOG_NONE
# ->  7
```

Member of `enum TraceLogLevel`, "Trace log level".

Disable logging


### `MOUSE_BUTTON_LEFT`

```ruby
Raylib::MOUSE_BUTTON_LEFT
# ->  0
```

Member of `enum MouseButton`, "Mouse buttons".

Mouse button left


### `MOUSE_BUTTON_RIGHT`

```ruby
Raylib::MOUSE_BUTTON_RIGHT
# ->  1
```

Member of `enum MouseButton`, "Mouse buttons".

Mouse button right


### `MOUSE_BUTTON_MIDDLE`

```ruby
Raylib::MOUSE_BUTTON_MIDDLE
# ->  2
```

Member of `enum MouseButton`, "Mouse buttons".

Mouse button middle (pressed wheel)


### `MOUSE_BUTTON_SIDE`

```ruby
Raylib::MOUSE_BUTTON_SIDE
# ->  3
```

Member of `enum MouseButton`, "Mouse buttons".

Mouse button side (advanced mouse device)


### `MOUSE_BUTTON_EXTRA`

```ruby
Raylib::MOUSE_BUTTON_EXTRA
# ->  4
```

Member of `enum MouseButton`, "Mouse buttons".

Mouse button extra (advanced mouse device)


### `MOUSE_BUTTON_FORWARD`

```ruby
Raylib::MOUSE_BUTTON_FORWARD
# ->  5
```

Member of `enum MouseButton`, "Mouse buttons".

Mouse button forward (advanced mouse device)


### `MOUSE_BUTTON_BACK`

```ruby
Raylib::MOUSE_BUTTON_BACK
# ->  6
```

Member of `enum MouseButton`, "Mouse buttons".

Mouse button back (advanced mouse device)


### `MOUSE_LEFT_BUTTON`

<div class="lang_hdr">

```ruby
Raylib::MOUSE_LEFT_BUTTON
```

```c
#define MOUSE_LEFT_BUTTON 0
```


</div>




### `MOUSE_RIGHT_BUTTON`

<div class="lang_hdr">

```ruby
Raylib::MOUSE_RIGHT_BUTTON
```

```c
#define MOUSE_RIGHT_BUTTON MOUSE_BUTTON_RIGHT
```


</div>




### `MOUSE_MIDDLE_BUTTON`

<div class="lang_hdr">

```ruby
Raylib::MOUSE_MIDDLE_BUTTON
```

```c
#define MOUSE_MIDDLE_BUTTON MOUSE_BUTTON_MIDDLE
```


</div>




### `MOUSE_CURSOR_DEFAULT`

```ruby
Raylib::MOUSE_CURSOR_DEFAULT
# ->  0
```

Member of `enum MouseCursor`, "Mouse cursor".

Default pointer shape


### `MOUSE_CURSOR_ARROW`

```ruby
Raylib::MOUSE_CURSOR_ARROW
# ->  1
```

Member of `enum MouseCursor`, "Mouse cursor".

Arrow shape


### `MOUSE_CURSOR_IBEAM`

```ruby
Raylib::MOUSE_CURSOR_IBEAM
# ->  2
```

Member of `enum MouseCursor`, "Mouse cursor".

Text writing cursor shape


### `MOUSE_CURSOR_CROSSHAIR`

```ruby
Raylib::MOUSE_CURSOR_CROSSHAIR
# ->  3
```

Member of `enum MouseCursor`, "Mouse cursor".

Cross shape


### `MOUSE_CURSOR_POINTING_HAND`

```ruby
Raylib::MOUSE_CURSOR_POINTING_HAND
# ->  4
```

Member of `enum MouseCursor`, "Mouse cursor".

Pointing hand cursor


### `MOUSE_CURSOR_RESIZE_EW`

```ruby
Raylib::MOUSE_CURSOR_RESIZE_EW
# ->  5
```

Member of `enum MouseCursor`, "Mouse cursor".

Horizontal resize/move arrow shape


### `MOUSE_CURSOR_RESIZE_NS`

```ruby
Raylib::MOUSE_CURSOR_RESIZE_NS
# ->  6
```

Member of `enum MouseCursor`, "Mouse cursor".

Vertical resize/move arrow shape


### `MOUSE_CURSOR_RESIZE_NWSE`

```ruby
Raylib::MOUSE_CURSOR_RESIZE_NWSE
# ->  7
```

Member of `enum MouseCursor`, "Mouse cursor".

Top-left to bottom-right diagonal resize/move arrow shape


### `MOUSE_CURSOR_RESIZE_NESW`

```ruby
Raylib::MOUSE_CURSOR_RESIZE_NESW
# ->  8
```

Member of `enum MouseCursor`, "Mouse cursor".

The top-right to bottom-left diagonal resize/move arrow shape


### `MOUSE_CURSOR_RESIZE_ALL`

```ruby
Raylib::MOUSE_CURSOR_RESIZE_ALL
# ->  9
```

Member of `enum MouseCursor`, "Mouse cursor".

The omnidirectional resize/move cursor shape


### `MOUSE_CURSOR_NOT_ALLOWED`

```ruby
Raylib::MOUSE_CURSOR_NOT_ALLOWED
# ->  10
```

Member of `enum MouseCursor`, "Mouse cursor".

The operation-not-allowed shape


### `GAMEPAD_BUTTON_UNKNOWN`

```ruby
Raylib::GAMEPAD_BUTTON_UNKNOWN
# ->  0
```

Member of `enum GamepadButton`, "Gamepad buttons".

Unknown button, for error checking


### `GAMEPAD_BUTTON_LEFT_FACE_UP`

```ruby
Raylib::GAMEPAD_BUTTON_LEFT_FACE_UP
# ->  1
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad left DPAD up button


### `GAMEPAD_BUTTON_LEFT_FACE_RIGHT`

```ruby
Raylib::GAMEPAD_BUTTON_LEFT_FACE_RIGHT
# ->  2
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad left DPAD right button


### `GAMEPAD_BUTTON_LEFT_FACE_DOWN`

```ruby
Raylib::GAMEPAD_BUTTON_LEFT_FACE_DOWN
# ->  3
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad left DPAD down button


### `GAMEPAD_BUTTON_LEFT_FACE_LEFT`

```ruby
Raylib::GAMEPAD_BUTTON_LEFT_FACE_LEFT
# ->  4
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad left DPAD left button


### `GAMEPAD_BUTTON_RIGHT_FACE_UP`

```ruby
Raylib::GAMEPAD_BUTTON_RIGHT_FACE_UP
# ->  5
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad right button up (i.e. PS3: Triangle, Xbox: Y)


### `GAMEPAD_BUTTON_RIGHT_FACE_RIGHT`

```ruby
Raylib::GAMEPAD_BUTTON_RIGHT_FACE_RIGHT
# ->  6
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad right button right (i.e. PS3: Circle, Xbox: B)


### `GAMEPAD_BUTTON_RIGHT_FACE_DOWN`

```ruby
Raylib::GAMEPAD_BUTTON_RIGHT_FACE_DOWN
# ->  7
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad right button down (i.e. PS3: Cross, Xbox: A)


### `GAMEPAD_BUTTON_RIGHT_FACE_LEFT`

```ruby
Raylib::GAMEPAD_BUTTON_RIGHT_FACE_LEFT
# ->  8
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad right button left (i.e. PS3: Square, Xbox: X)


### `GAMEPAD_BUTTON_LEFT_TRIGGER_1`

```ruby
Raylib::GAMEPAD_BUTTON_LEFT_TRIGGER_1
# ->  9
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad top/back trigger left (first), it could be a trailing button


### `GAMEPAD_BUTTON_LEFT_TRIGGER_2`

```ruby
Raylib::GAMEPAD_BUTTON_LEFT_TRIGGER_2
# ->  10
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad top/back trigger left (second), it could be a trailing button


### `GAMEPAD_BUTTON_RIGHT_TRIGGER_1`

```ruby
Raylib::GAMEPAD_BUTTON_RIGHT_TRIGGER_1
# ->  11
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad top/back trigger right (first), it could be a trailing button


### `GAMEPAD_BUTTON_RIGHT_TRIGGER_2`

```ruby
Raylib::GAMEPAD_BUTTON_RIGHT_TRIGGER_2
# ->  12
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad top/back trigger right (second), it could be a trailing button


### `GAMEPAD_BUTTON_MIDDLE_LEFT`

```ruby
Raylib::GAMEPAD_BUTTON_MIDDLE_LEFT
# ->  13
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad center buttons, left one (i.e. PS3: Select)


### `GAMEPAD_BUTTON_MIDDLE`

```ruby
Raylib::GAMEPAD_BUTTON_MIDDLE
# ->  14
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad center buttons, middle one (i.e. PS3: PS, Xbox: XBOX)


### `GAMEPAD_BUTTON_MIDDLE_RIGHT`

```ruby
Raylib::GAMEPAD_BUTTON_MIDDLE_RIGHT
# ->  15
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad center buttons, right one (i.e. PS3: Start)


### `GAMEPAD_BUTTON_LEFT_THUMB`

```ruby
Raylib::GAMEPAD_BUTTON_LEFT_THUMB
# ->  16
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad joystick pressed button left


### `GAMEPAD_BUTTON_RIGHT_THUMB`

```ruby
Raylib::GAMEPAD_BUTTON_RIGHT_THUMB
# ->  17
```

Member of `enum GamepadButton`, "Gamepad buttons".

Gamepad joystick pressed button right


### `GAMEPAD_AXIS_LEFT_X`

```ruby
Raylib::GAMEPAD_AXIS_LEFT_X
# ->  0
```

Member of `enum GamepadAxis`, "Gamepad axes".

Gamepad left stick X axis


### `GAMEPAD_AXIS_LEFT_Y`

```ruby
Raylib::GAMEPAD_AXIS_LEFT_Y
# ->  1
```

Member of `enum GamepadAxis`, "Gamepad axes".

Gamepad left stick Y axis


### `GAMEPAD_AXIS_RIGHT_X`

```ruby
Raylib::GAMEPAD_AXIS_RIGHT_X
# ->  2
```

Member of `enum GamepadAxis`, "Gamepad axes".

Gamepad right stick X axis


### `GAMEPAD_AXIS_RIGHT_Y`

```ruby
Raylib::GAMEPAD_AXIS_RIGHT_Y
# ->  3
```

Member of `enum GamepadAxis`, "Gamepad axes".

Gamepad right stick Y axis


### `GAMEPAD_AXIS_LEFT_TRIGGER`

```ruby
Raylib::GAMEPAD_AXIS_LEFT_TRIGGER
# ->  4
```

Member of `enum GamepadAxis`, "Gamepad axes".

Gamepad back trigger left, pressure level: [1..-1]


### `GAMEPAD_AXIS_RIGHT_TRIGGER`

```ruby
Raylib::GAMEPAD_AXIS_RIGHT_TRIGGER
# ->  5
```

Member of `enum GamepadAxis`, "Gamepad axes".

Gamepad back trigger right, pressure level: [1..-1]


### `MATERIAL_MAP_ALBEDO`

```ruby
Raylib::MATERIAL_MAP_ALBEDO
# ->  0
```

Member of `enum MaterialMapIndex`, "Material map index".

Albedo material (same as: MATERIAL_MAP_DIFFUSE)


### `MATERIAL_MAP_METALNESS`

```ruby
Raylib::MATERIAL_MAP_METALNESS
# ->  1
```

Member of `enum MaterialMapIndex`, "Material map index".

Metalness material (same as: MATERIAL_MAP_SPECULAR)


### `MATERIAL_MAP_NORMAL`

```ruby
Raylib::MATERIAL_MAP_NORMAL
# ->  2
```

Member of `enum MaterialMapIndex`, "Material map index".

Normal material


### `MATERIAL_MAP_ROUGHNESS`

```ruby
Raylib::MATERIAL_MAP_ROUGHNESS
# ->  3
```

Member of `enum MaterialMapIndex`, "Material map index".

Roughness material


### `MATERIAL_MAP_OCCLUSION`

```ruby
Raylib::MATERIAL_MAP_OCCLUSION
# ->  4
```

Member of `enum MaterialMapIndex`, "Material map index".

Ambient occlusion material


### `MATERIAL_MAP_EMISSION`

```ruby
Raylib::MATERIAL_MAP_EMISSION
# ->  5
```

Member of `enum MaterialMapIndex`, "Material map index".

Emission material


### `MATERIAL_MAP_HEIGHT`

```ruby
Raylib::MATERIAL_MAP_HEIGHT
# ->  6
```

Member of `enum MaterialMapIndex`, "Material map index".

Heightmap material


### `MATERIAL_MAP_CUBEMAP`

```ruby
Raylib::MATERIAL_MAP_CUBEMAP
# ->  7
```

Member of `enum MaterialMapIndex`, "Material map index".

Cubemap material (NOTE: Uses GL_TEXTURE_CUBE_MAP)


### `MATERIAL_MAP_IRRADIANCE`

```ruby
Raylib::MATERIAL_MAP_IRRADIANCE
# ->  8
```

Member of `enum MaterialMapIndex`, "Material map index".

Irradiance material (NOTE: Uses GL_TEXTURE_CUBE_MAP)


### `MATERIAL_MAP_PREFILTER`

```ruby
Raylib::MATERIAL_MAP_PREFILTER
# ->  9
```

Member of `enum MaterialMapIndex`, "Material map index".

Prefilter material (NOTE: Uses GL_TEXTURE_CUBE_MAP)


### `MATERIAL_MAP_BRDF`

```ruby
Raylib::MATERIAL_MAP_BRDF
# ->  10
```

Member of `enum MaterialMapIndex`, "Material map index".

Brdf material


### `MATERIAL_MAP_DIFFUSE`

<div class="lang_hdr">

```ruby
Raylib::MATERIAL_MAP_DIFFUSE
```

```c
#define MATERIAL_MAP_DIFFUSE MATERIAL_MAP_ALBEDO
```


</div>

Diffuse material (same as [`MATERIAL_MAP_ALBEDO`](#material_map_albedo))


### `MATERIAL_MAP_SPECULAR`

<div class="lang_hdr">

```ruby
Raylib::MATERIAL_MAP_SPECULAR
```

```c
#define MATERIAL_MAP_SPECULAR MATERIAL_MAP_METALNESS
```


</div>

Specular material (same as [`MATERIAL_MAP_METALNESS`](#material_map_metalness))


### `SHADER_LOC_VERTEX_POSITION`

```ruby
Raylib::SHADER_LOC_VERTEX_POSITION
# ->  0
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vertex attribute: position


### `SHADER_LOC_VERTEX_TEXCOORD01`

```ruby
Raylib::SHADER_LOC_VERTEX_TEXCOORD01
# ->  1
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vertex attribute: texcoord01


### `SHADER_LOC_VERTEX_TEXCOORD02`

```ruby
Raylib::SHADER_LOC_VERTEX_TEXCOORD02
# ->  2
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vertex attribute: texcoord02


### `SHADER_LOC_VERTEX_NORMAL`

```ruby
Raylib::SHADER_LOC_VERTEX_NORMAL
# ->  3
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vertex attribute: normal


### `SHADER_LOC_VERTEX_TANGENT`

```ruby
Raylib::SHADER_LOC_VERTEX_TANGENT
# ->  4
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vertex attribute: tangent


### `SHADER_LOC_VERTEX_COLOR`

```ruby
Raylib::SHADER_LOC_VERTEX_COLOR
# ->  5
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vertex attribute: color


### `SHADER_LOC_MATRIX_MVP`

```ruby
Raylib::SHADER_LOC_MATRIX_MVP
# ->  6
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: matrix uniform: model-view-projection


### `SHADER_LOC_MATRIX_VIEW`

```ruby
Raylib::SHADER_LOC_MATRIX_VIEW
# ->  7
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: matrix uniform: view (camera transform)


### `SHADER_LOC_MATRIX_PROJECTION`

```ruby
Raylib::SHADER_LOC_MATRIX_PROJECTION
# ->  8
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: matrix uniform: projection


### `SHADER_LOC_MATRIX_MODEL`

```ruby
Raylib::SHADER_LOC_MATRIX_MODEL
# ->  9
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: matrix uniform: model (transform)


### `SHADER_LOC_MATRIX_NORMAL`

```ruby
Raylib::SHADER_LOC_MATRIX_NORMAL
# ->  10
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: matrix uniform: normal


### `SHADER_LOC_VECTOR_VIEW`

```ruby
Raylib::SHADER_LOC_VECTOR_VIEW
# ->  11
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vector uniform: view


### `SHADER_LOC_COLOR_DIFFUSE`

```ruby
Raylib::SHADER_LOC_COLOR_DIFFUSE
# ->  12
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vector uniform: diffuse color


### `SHADER_LOC_COLOR_SPECULAR`

```ruby
Raylib::SHADER_LOC_COLOR_SPECULAR
# ->  13
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vector uniform: specular color


### `SHADER_LOC_COLOR_AMBIENT`

```ruby
Raylib::SHADER_LOC_COLOR_AMBIENT
# ->  14
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vector uniform: ambient color


### `SHADER_LOC_MAP_ALBEDO`

```ruby
Raylib::SHADER_LOC_MAP_ALBEDO
# ->  15
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: sampler2d texture: albedo (same as: SHADER_LOC_MAP_DIFFUSE)


### `SHADER_LOC_MAP_METALNESS`

```ruby
Raylib::SHADER_LOC_MAP_METALNESS
# ->  16
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: sampler2d texture: metalness (same as: SHADER_LOC_MAP_SPECULAR)


### `SHADER_LOC_MAP_NORMAL`

```ruby
Raylib::SHADER_LOC_MAP_NORMAL
# ->  17
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: sampler2d texture: normal


### `SHADER_LOC_MAP_ROUGHNESS`

```ruby
Raylib::SHADER_LOC_MAP_ROUGHNESS
# ->  18
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: sampler2d texture: roughness


### `SHADER_LOC_MAP_OCCLUSION`

```ruby
Raylib::SHADER_LOC_MAP_OCCLUSION
# ->  19
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: sampler2d texture: occlusion


### `SHADER_LOC_MAP_EMISSION`

```ruby
Raylib::SHADER_LOC_MAP_EMISSION
# ->  20
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: sampler2d texture: emission


### `SHADER_LOC_MAP_HEIGHT`

```ruby
Raylib::SHADER_LOC_MAP_HEIGHT
# ->  21
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: sampler2d texture: heightmap


### `SHADER_LOC_MAP_CUBEMAP`

```ruby
Raylib::SHADER_LOC_MAP_CUBEMAP
# ->  22
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: samplerCube texture: cubemap


### `SHADER_LOC_MAP_IRRADIANCE`

```ruby
Raylib::SHADER_LOC_MAP_IRRADIANCE
# ->  23
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: samplerCube texture: irradiance


### `SHADER_LOC_MAP_PREFILTER`

```ruby
Raylib::SHADER_LOC_MAP_PREFILTER
# ->  24
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: samplerCube texture: prefilter


### `SHADER_LOC_MAP_BRDF`

```ruby
Raylib::SHADER_LOC_MAP_BRDF
# ->  25
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: sampler2d texture: brdf


### `SHADER_LOC_VERTEX_BONEIDS`

```ruby
Raylib::SHADER_LOC_VERTEX_BONEIDS
# ->  26
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vertex attribute: bone indices


### `SHADER_LOC_VERTEX_BONEWEIGHTS`

```ruby
Raylib::SHADER_LOC_VERTEX_BONEWEIGHTS
# ->  27
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vertex attribute: bone weights


### `SHADER_LOC_MATRIX_BONETRANSFORMS`

```ruby
Raylib::SHADER_LOC_MATRIX_BONETRANSFORMS
# ->  28
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: matrix attribute: bone transforms (animation)


### `SHADER_LOC_VERTEX_INSTANCETRANSFORM`

```ruby
Raylib::SHADER_LOC_VERTEX_INSTANCETRANSFORM
# ->  29
```

Member of `enum ShaderLocationIndex`, "Shader location index".

Shader location: vertex attribute: instance transforms


### `SHADER_LOC_MAP_DIFFUSE`

<div class="lang_hdr">

```ruby
Raylib::SHADER_LOC_MAP_DIFFUSE
```

```c
#define SHADER_LOC_MAP_DIFFUSE SHADER_LOC_MAP_ALBEDO
```


</div>

Shader location (same as [`SHADER_LOC_MAP_ALBEDO`](#shader_loc_map_albedo))


### `SHADER_LOC_MAP_SPECULAR`

<div class="lang_hdr">

```ruby
Raylib::SHADER_LOC_MAP_SPECULAR
```

```c
#define SHADER_LOC_MAP_SPECULAR SHADER_LOC_MAP_METALNESS
```


</div>

Shader location (same as [`SHADER_LOC_MAP_METALNESS`](#shader_loc_map_metalness))


### `SHADER_UNIFORM_FLOAT`

```ruby
Raylib::SHADER_UNIFORM_FLOAT
# ->  0
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: float


### `SHADER_UNIFORM_VEC2`

```ruby
Raylib::SHADER_UNIFORM_VEC2
# ->  1
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: vec2 (2 float)


### `SHADER_UNIFORM_VEC3`

```ruby
Raylib::SHADER_UNIFORM_VEC3
# ->  2
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: vec3 (3 float)


### `SHADER_UNIFORM_VEC4`

```ruby
Raylib::SHADER_UNIFORM_VEC4
# ->  3
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: vec4 (4 float)


### `SHADER_UNIFORM_INT`

```ruby
Raylib::SHADER_UNIFORM_INT
# ->  4
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: int


### `SHADER_UNIFORM_IVEC2`

```ruby
Raylib::SHADER_UNIFORM_IVEC2
# ->  5
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: ivec2 (2 int)


### `SHADER_UNIFORM_IVEC3`

```ruby
Raylib::SHADER_UNIFORM_IVEC3
# ->  6
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: ivec3 (3 int)


### `SHADER_UNIFORM_IVEC4`

```ruby
Raylib::SHADER_UNIFORM_IVEC4
# ->  7
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: ivec4 (4 int)


### `SHADER_UNIFORM_UINT`

```ruby
Raylib::SHADER_UNIFORM_UINT
# ->  8
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: unsigned int


### `SHADER_UNIFORM_UIVEC2`

```ruby
Raylib::SHADER_UNIFORM_UIVEC2
# ->  9
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: uivec2 (2 unsigned int)


### `SHADER_UNIFORM_UIVEC3`

```ruby
Raylib::SHADER_UNIFORM_UIVEC3
# ->  10
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: uivec3 (3 unsigned int)


### `SHADER_UNIFORM_UIVEC4`

```ruby
Raylib::SHADER_UNIFORM_UIVEC4
# ->  11
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: uivec4 (4 unsigned int)


### `SHADER_UNIFORM_SAMPLER2D`

```ruby
Raylib::SHADER_UNIFORM_SAMPLER2D
# ->  12
```

Member of `enum ShaderUniformDataType`, "Shader uniform data type".

Shader uniform type: sampler2d


### `SHADER_ATTRIB_FLOAT`

```ruby
Raylib::SHADER_ATTRIB_FLOAT
# ->  0
```

Member of `enum ShaderAttributeDataType`, "Shader attribute data types".

Shader attribute type: float


### `SHADER_ATTRIB_VEC2`

```ruby
Raylib::SHADER_ATTRIB_VEC2
# ->  1
```

Member of `enum ShaderAttributeDataType`, "Shader attribute data types".

Shader attribute type: vec2 (2 float)


### `SHADER_ATTRIB_VEC3`

```ruby
Raylib::SHADER_ATTRIB_VEC3
# ->  2
```

Member of `enum ShaderAttributeDataType`, "Shader attribute data types".

Shader attribute type: vec3 (3 float)


### `SHADER_ATTRIB_VEC4`

```ruby
Raylib::SHADER_ATTRIB_VEC4
# ->  3
```

Member of `enum ShaderAttributeDataType`, "Shader attribute data types".

Shader attribute type: vec4 (4 float)


### `PIXELFORMAT_UNCOMPRESSED_GRAYSCALE`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_GRAYSCALE
# ->  1
```

Member of `enum PixelFormat`, "Pixel formats".

8 bit per pixel (no alpha)


### `PIXELFORMAT_UNCOMPRESSED_GRAY_ALPHA`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_GRAY_ALPHA
# ->  2
```

Member of `enum PixelFormat`, "Pixel formats".

8*2 bpp (2 channels)


### `PIXELFORMAT_UNCOMPRESSED_R5G6B5`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R5G6B5
# ->  3
```

Member of `enum PixelFormat`, "Pixel formats".

16 bpp


### `PIXELFORMAT_UNCOMPRESSED_R8G8B8`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R8G8B8
# ->  4
```

Member of `enum PixelFormat`, "Pixel formats".

24 bpp


### `PIXELFORMAT_UNCOMPRESSED_R5G5B5A1`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R5G5B5A1
# ->  5
```

Member of `enum PixelFormat`, "Pixel formats".

16 bpp (1 bit alpha)


### `PIXELFORMAT_UNCOMPRESSED_R4G4B4A4`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R4G4B4A4
# ->  6
```

Member of `enum PixelFormat`, "Pixel formats".

16 bpp (4 bit alpha)


### `PIXELFORMAT_UNCOMPRESSED_R8G8B8A8`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R8G8B8A8
# ->  7
```

Member of `enum PixelFormat`, "Pixel formats".

32 bpp


### `PIXELFORMAT_UNCOMPRESSED_R32`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R32
# ->  8
```

Member of `enum PixelFormat`, "Pixel formats".

32 bpp (1 channel - float)


### `PIXELFORMAT_UNCOMPRESSED_R32G32B32`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R32G32B32
# ->  9
```

Member of `enum PixelFormat`, "Pixel formats".

32*3 bpp (3 channels - float)


### `PIXELFORMAT_UNCOMPRESSED_R32G32B32A32`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R32G32B32A32
# ->  10
```

Member of `enum PixelFormat`, "Pixel formats".

32*4 bpp (4 channels - float)


### `PIXELFORMAT_UNCOMPRESSED_R16`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R16
# ->  11
```

Member of `enum PixelFormat`, "Pixel formats".

16 bpp (1 channel - half float)


### `PIXELFORMAT_UNCOMPRESSED_R16G16B16`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R16G16B16
# ->  12
```

Member of `enum PixelFormat`, "Pixel formats".

16*3 bpp (3 channels - half float)


### `PIXELFORMAT_UNCOMPRESSED_R16G16B16A16`

```ruby
Raylib::PIXELFORMAT_UNCOMPRESSED_R16G16B16A16
# ->  13
```

Member of `enum PixelFormat`, "Pixel formats".

16*4 bpp (4 channels - half float)


### `PIXELFORMAT_COMPRESSED_DXT1_RGB`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_DXT1_RGB
# ->  14
```

Member of `enum PixelFormat`, "Pixel formats".

4 bpp (no alpha)


### `PIXELFORMAT_COMPRESSED_DXT1_RGBA`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_DXT1_RGBA
# ->  15
```

Member of `enum PixelFormat`, "Pixel formats".

4 bpp (1 bit alpha)


### `PIXELFORMAT_COMPRESSED_DXT3_RGBA`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_DXT3_RGBA
# ->  16
```

Member of `enum PixelFormat`, "Pixel formats".

8 bpp


### `PIXELFORMAT_COMPRESSED_DXT5_RGBA`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_DXT5_RGBA
# ->  17
```

Member of `enum PixelFormat`, "Pixel formats".

8 bpp


### `PIXELFORMAT_COMPRESSED_ETC1_RGB`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_ETC1_RGB
# ->  18
```

Member of `enum PixelFormat`, "Pixel formats".

4 bpp


### `PIXELFORMAT_COMPRESSED_ETC2_RGB`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_ETC2_RGB
# ->  19
```

Member of `enum PixelFormat`, "Pixel formats".

4 bpp


### `PIXELFORMAT_COMPRESSED_ETC2_EAC_RGBA`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_ETC2_EAC_RGBA
# ->  20
```

Member of `enum PixelFormat`, "Pixel formats".

8 bpp


### `PIXELFORMAT_COMPRESSED_PVRT_RGB`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_PVRT_RGB
# ->  21
```

Member of `enum PixelFormat`, "Pixel formats".

4 bpp


### `PIXELFORMAT_COMPRESSED_PVRT_RGBA`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_PVRT_RGBA
# ->  22
```

Member of `enum PixelFormat`, "Pixel formats".

4 bpp


### `PIXELFORMAT_COMPRESSED_ASTC_4x4_RGBA`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_ASTC_4x4_RGBA
# ->  23
```

Member of `enum PixelFormat`, "Pixel formats".

8 bpp


### `PIXELFORMAT_COMPRESSED_ASTC_8x8_RGBA`

```ruby
Raylib::PIXELFORMAT_COMPRESSED_ASTC_8x8_RGBA
# ->  24
```

Member of `enum PixelFormat`, "Pixel formats".

2 bpp


### `TEXTURE_FILTER_POINT`

```ruby
Raylib::TEXTURE_FILTER_POINT
# ->  0
```

Member of `enum TextureFilter`, "Texture parameters: filter mode".

No filter, pixel approximation


### `TEXTURE_FILTER_BILINEAR`

```ruby
Raylib::TEXTURE_FILTER_BILINEAR
# ->  1
```

Member of `enum TextureFilter`, "Texture parameters: filter mode".

Linear filtering


### `TEXTURE_FILTER_TRILINEAR`

```ruby
Raylib::TEXTURE_FILTER_TRILINEAR
# ->  2
```

Member of `enum TextureFilter`, "Texture parameters: filter mode".

Trilinear filtering (linear with mipmaps)


### `TEXTURE_FILTER_ANISOTROPIC_4X`

```ruby
Raylib::TEXTURE_FILTER_ANISOTROPIC_4X
# ->  3
```

Member of `enum TextureFilter`, "Texture parameters: filter mode".

Anisotropic filtering 4x


### `TEXTURE_FILTER_ANISOTROPIC_8X`

```ruby
Raylib::TEXTURE_FILTER_ANISOTROPIC_8X
# ->  4
```

Member of `enum TextureFilter`, "Texture parameters: filter mode".

Anisotropic filtering 8x


### `TEXTURE_FILTER_ANISOTROPIC_16X`

```ruby
Raylib::TEXTURE_FILTER_ANISOTROPIC_16X
# ->  5
```

Member of `enum TextureFilter`, "Texture parameters: filter mode".

Anisotropic filtering 16x


### `TEXTURE_WRAP_REPEAT`

```ruby
Raylib::TEXTURE_WRAP_REPEAT
# ->  0
```

Member of `enum TextureWrap`, "Texture parameters: wrap mode".

Repeats texture in tiled mode


### `TEXTURE_WRAP_CLAMP`

```ruby
Raylib::TEXTURE_WRAP_CLAMP
# ->  1
```

Member of `enum TextureWrap`, "Texture parameters: wrap mode".

Clamps texture to edge pixel in tiled mode


### `TEXTURE_WRAP_MIRROR_REPEAT`

```ruby
Raylib::TEXTURE_WRAP_MIRROR_REPEAT
# ->  2
```

Member of `enum TextureWrap`, "Texture parameters: wrap mode".

Mirrors and repeats the texture in tiled mode


### `TEXTURE_WRAP_MIRROR_CLAMP`

```ruby
Raylib::TEXTURE_WRAP_MIRROR_CLAMP
# ->  3
```

Member of `enum TextureWrap`, "Texture parameters: wrap mode".

Mirrors and clamps to border the texture in tiled mode


### `CUBEMAP_LAYOUT_AUTO_DETECT`

```ruby
Raylib::CUBEMAP_LAYOUT_AUTO_DETECT
# ->  0
```

Member of `enum CubemapLayout`, "Cubemap layouts".

Automatically detect layout type


### `CUBEMAP_LAYOUT_LINE_VERTICAL`

```ruby
Raylib::CUBEMAP_LAYOUT_LINE_VERTICAL
# ->  1
```

Member of `enum CubemapLayout`, "Cubemap layouts".

Layout is defined by a vertical line with faces


### `CUBEMAP_LAYOUT_LINE_HORIZONTAL`

```ruby
Raylib::CUBEMAP_LAYOUT_LINE_HORIZONTAL
# ->  2
```

Member of `enum CubemapLayout`, "Cubemap layouts".

Layout is defined by a horizontal line with faces


### `CUBEMAP_LAYOUT_CROSS_THREE_BY_FOUR`

```ruby
Raylib::CUBEMAP_LAYOUT_CROSS_THREE_BY_FOUR
# ->  3
```

Member of `enum CubemapLayout`, "Cubemap layouts".

Layout is defined by a 3x4 cross with cubemap faces


### `CUBEMAP_LAYOUT_CROSS_FOUR_BY_THREE`

```ruby
Raylib::CUBEMAP_LAYOUT_CROSS_FOUR_BY_THREE
# ->  4
```

Member of `enum CubemapLayout`, "Cubemap layouts".

Layout is defined by a 4x3 cross with cubemap faces


### `FONT_DEFAULT`

```ruby
Raylib::FONT_DEFAULT
# ->  0
```

Member of `enum FontType`, "Font type, defines generation method".

Default font generation, anti-aliased


### `FONT_BITMAP`

```ruby
Raylib::FONT_BITMAP
# ->  1
```

Member of `enum FontType`, "Font type, defines generation method".

Bitmap font generation, no anti-aliasing


### `FONT_SDF`

```ruby
Raylib::FONT_SDF
# ->  2
```

Member of `enum FontType`, "Font type, defines generation method".

SDF font generation, requires external shader


### `BLEND_ALPHA`

```ruby
Raylib::BLEND_ALPHA
# ->  0
```

Member of `enum BlendMode`, "Color blending modes (pre-defined)".

Blend textures considering alpha (default)


### `BLEND_ADDITIVE`

```ruby
Raylib::BLEND_ADDITIVE
# ->  1
```

Member of `enum BlendMode`, "Color blending modes (pre-defined)".

Blend textures adding colors


### `BLEND_MULTIPLIED`

```ruby
Raylib::BLEND_MULTIPLIED
# ->  2
```

Member of `enum BlendMode`, "Color blending modes (pre-defined)".

Blend textures multiplying colors


### `BLEND_ADD_COLORS`

```ruby
Raylib::BLEND_ADD_COLORS
# ->  3
```

Member of `enum BlendMode`, "Color blending modes (pre-defined)".

Blend textures adding colors (alternative)


### `BLEND_SUBTRACT_COLORS`

```ruby
Raylib::BLEND_SUBTRACT_COLORS
# ->  4
```

Member of `enum BlendMode`, "Color blending modes (pre-defined)".

Blend textures subtracting colors (alternative)


### `BLEND_ALPHA_PREMULTIPLY`

```ruby
Raylib::BLEND_ALPHA_PREMULTIPLY
# ->  5
```

Member of `enum BlendMode`, "Color blending modes (pre-defined)".

Blend premultiplied textures considering alpha


### `BLEND_CUSTOM`

```ruby
Raylib::BLEND_CUSTOM
# ->  6
```

Member of `enum BlendMode`, "Color blending modes (pre-defined)".

Blend textures using custom src/dst factors (use rlSetBlendFactors())


### `BLEND_CUSTOM_SEPARATE`

```ruby
Raylib::BLEND_CUSTOM_SEPARATE
# ->  7
```

Member of `enum BlendMode`, "Color blending modes (pre-defined)".

Blend textures using custom rgb/alpha separate src/dst factors (use rlSetBlendFactorsSeparate())


### `GESTURE_NONE`

```ruby
Raylib::GESTURE_NONE
# ->  0
```

Member of `enum Gesture`, "Gesture".

No gesture


### `GESTURE_TAP`

```ruby
Raylib::GESTURE_TAP
# ->  1
```

Member of `enum Gesture`, "Gesture".

Tap gesture


### `GESTURE_DOUBLETAP`

```ruby
Raylib::GESTURE_DOUBLETAP
# ->  2
```

Member of `enum Gesture`, "Gesture".

Double tap gesture


### `GESTURE_HOLD`

```ruby
Raylib::GESTURE_HOLD
# ->  4
```

Member of `enum Gesture`, "Gesture".

Hold gesture


### `GESTURE_DRAG`

```ruby
Raylib::GESTURE_DRAG
# ->  8
```

Member of `enum Gesture`, "Gesture".

Drag gesture


### `GESTURE_SWIPE_RIGHT`

```ruby
Raylib::GESTURE_SWIPE_RIGHT
# ->  16
```

Member of `enum Gesture`, "Gesture".

Swipe right gesture


### `GESTURE_SWIPE_LEFT`

```ruby
Raylib::GESTURE_SWIPE_LEFT
# ->  32
```

Member of `enum Gesture`, "Gesture".

Swipe left gesture


### `GESTURE_SWIPE_UP`

```ruby
Raylib::GESTURE_SWIPE_UP
# ->  64
```

Member of `enum Gesture`, "Gesture".

Swipe up gesture


### `GESTURE_SWIPE_DOWN`

```ruby
Raylib::GESTURE_SWIPE_DOWN
# ->  128
```

Member of `enum Gesture`, "Gesture".

Swipe down gesture


### `GESTURE_PINCH_IN`

```ruby
Raylib::GESTURE_PINCH_IN
# ->  256
```

Member of `enum Gesture`, "Gesture".

Pinch in gesture


### `GESTURE_PINCH_OUT`

```ruby
Raylib::GESTURE_PINCH_OUT
# ->  512
```

Member of `enum Gesture`, "Gesture".

Pinch out gesture


### `CAMERA_CUSTOM`

```ruby
Raylib::CAMERA_CUSTOM
# ->  0
```

Member of `enum CameraMode`, "Camera system modes".

Camera custom, controlled by user (UpdateCamera() does nothing)


### `CAMERA_FREE`

```ruby
Raylib::CAMERA_FREE
# ->  1
```

Member of `enum CameraMode`, "Camera system modes".

Camera free mode


### `CAMERA_ORBITAL`

```ruby
Raylib::CAMERA_ORBITAL
# ->  2
```

Member of `enum CameraMode`, "Camera system modes".

Camera orbital, around target, zoom supported


### `CAMERA_FIRST_PERSON`

```ruby
Raylib::CAMERA_FIRST_PERSON
# ->  3
```

Member of `enum CameraMode`, "Camera system modes".

Camera first person


### `CAMERA_THIRD_PERSON`

```ruby
Raylib::CAMERA_THIRD_PERSON
# ->  4
```

Member of `enum CameraMode`, "Camera system modes".

Camera third person


### `CAMERA_PERSPECTIVE`

```ruby
Raylib::CAMERA_PERSPECTIVE
# ->  0
```

Member of `enum CameraProjection`, "Camera projection".

Perspective projection


### `CAMERA_ORTHOGRAPHIC`

```ruby
Raylib::CAMERA_ORTHOGRAPHIC
# ->  1
```

Member of `enum CameraProjection`, "Camera projection".

Orthographic projection


### `NPATCH_NINE_PATCH`

```ruby
Raylib::NPATCH_NINE_PATCH
# ->  0
```

Member of `enum NPatchLayout`, "N-patch layout".

Npatch layout: 3x3 tiles


### `NPATCH_THREE_PATCH_VERTICAL`

```ruby
Raylib::NPATCH_THREE_PATCH_VERTICAL
# ->  1
```

Member of `enum NPatchLayout`, "N-patch layout".

Npatch layout: 1x3 tiles


### `NPATCH_THREE_PATCH_HORIZONTAL`

```ruby
Raylib::NPATCH_THREE_PATCH_HORIZONTAL
# ->  2
```

Member of `enum NPatchLayout`, "N-patch layout".

Npatch layout: 3x1 tiles


### `KEY_NULL`

```ruby
Raylib::KEY_NULL
# ->  0
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: NULL, used for no key pressed


### `KEY_APOSTROPHE`

```ruby
Raylib::KEY_APOSTROPHE
# ->  39
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: '


### `KEY_COMMA`

```ruby
Raylib::KEY_COMMA
# ->  44
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: ,


### `KEY_MINUS`

```ruby
Raylib::KEY_MINUS
# ->  45
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: -


### `KEY_PERIOD`

```ruby
Raylib::KEY_PERIOD
# ->  46
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: .


### `KEY_SLASH`

```ruby
Raylib::KEY_SLASH
# ->  47
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: /


### `KEY_ZERO`

```ruby
Raylib::KEY_ZERO
# ->  48
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 0


### `KEY_ONE`

```ruby
Raylib::KEY_ONE
# ->  49
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 1


### `KEY_TWO`

```ruby
Raylib::KEY_TWO
# ->  50
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 2


### `KEY_THREE`

```ruby
Raylib::KEY_THREE
# ->  51
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 3


### `KEY_FOUR`

```ruby
Raylib::KEY_FOUR
# ->  52
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 4


### `KEY_FIVE`

```ruby
Raylib::KEY_FIVE
# ->  53
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 5


### `KEY_SIX`

```ruby
Raylib::KEY_SIX
# ->  54
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 6


### `KEY_SEVEN`

```ruby
Raylib::KEY_SEVEN
# ->  55
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 7


### `KEY_EIGHT`

```ruby
Raylib::KEY_EIGHT
# ->  56
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 8


### `KEY_NINE`

```ruby
Raylib::KEY_NINE
# ->  57
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: 9


### `KEY_SEMICOLON`

```ruby
Raylib::KEY_SEMICOLON
# ->  59
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: ;


### `KEY_EQUAL`

```ruby
Raylib::KEY_EQUAL
# ->  61
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: =


### `KEY_A`

```ruby
Raylib::KEY_A
# ->  65
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: A | a


### `KEY_B`

```ruby
Raylib::KEY_B
# ->  66
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: B | b


### `KEY_C`

```ruby
Raylib::KEY_C
# ->  67
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: C | c


### `KEY_D`

```ruby
Raylib::KEY_D
# ->  68
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: D | d


### `KEY_E`

```ruby
Raylib::KEY_E
# ->  69
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: E | e


### `KEY_F`

```ruby
Raylib::KEY_F
# ->  70
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F | f


### `KEY_G`

```ruby
Raylib::KEY_G
# ->  71
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: G | g


### `KEY_H`

```ruby
Raylib::KEY_H
# ->  72
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: H | h


### `KEY_I`

```ruby
Raylib::KEY_I
# ->  73
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: I | i


### `KEY_J`

```ruby
Raylib::KEY_J
# ->  74
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: J | j


### `KEY_K`

```ruby
Raylib::KEY_K
# ->  75
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: K | k


### `KEY_L`

```ruby
Raylib::KEY_L
# ->  76
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: L | l


### `KEY_M`

```ruby
Raylib::KEY_M
# ->  77
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: M | m


### `KEY_N`

```ruby
Raylib::KEY_N
# ->  78
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: N | n


### `KEY_O`

```ruby
Raylib::KEY_O
# ->  79
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: O | o


### `KEY_P`

```ruby
Raylib::KEY_P
# ->  80
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: P | p


### `KEY_Q`

```ruby
Raylib::KEY_Q
# ->  81
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Q | q


### `KEY_R`

```ruby
Raylib::KEY_R
# ->  82
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: R | r


### `KEY_S`

```ruby
Raylib::KEY_S
# ->  83
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: S | s


### `KEY_T`

```ruby
Raylib::KEY_T
# ->  84
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: T | t


### `KEY_U`

```ruby
Raylib::KEY_U
# ->  85
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: U | u


### `KEY_V`

```ruby
Raylib::KEY_V
# ->  86
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: V | v


### `KEY_W`

```ruby
Raylib::KEY_W
# ->  87
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: W | w


### `KEY_X`

```ruby
Raylib::KEY_X
# ->  88
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: X | x


### `KEY_Y`

```ruby
Raylib::KEY_Y
# ->  89
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Y | y


### `KEY_Z`

```ruby
Raylib::KEY_Z
# ->  90
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Z | z


### `KEY_LEFT_BRACKET`

```ruby
Raylib::KEY_LEFT_BRACKET
# ->  91
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: [


### `KEY_BACKSLASH`

```ruby
Raylib::KEY_BACKSLASH
# ->  92
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: '\'


### `KEY_RIGHT_BRACKET`

```ruby
Raylib::KEY_RIGHT_BRACKET
# ->  93
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: ]


### `KEY_GRAVE`

```ruby
Raylib::KEY_GRAVE
# ->  96
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: `


### `KEY_SPACE`

```ruby
Raylib::KEY_SPACE
# ->  32
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Space


### `KEY_ESCAPE`

```ruby
Raylib::KEY_ESCAPE
# ->  256
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Esc


### `KEY_ENTER`

```ruby
Raylib::KEY_ENTER
# ->  257
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Enter


### `KEY_TAB`

```ruby
Raylib::KEY_TAB
# ->  258
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Tab


### `KEY_BACKSPACE`

```ruby
Raylib::KEY_BACKSPACE
# ->  259
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Backspace


### `KEY_INSERT`

```ruby
Raylib::KEY_INSERT
# ->  260
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Ins


### `KEY_DELETE`

```ruby
Raylib::KEY_DELETE
# ->  261
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Del


### `KEY_RIGHT`

```ruby
Raylib::KEY_RIGHT
# ->  262
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Cursor right


### `KEY_LEFT`

```ruby
Raylib::KEY_LEFT
# ->  263
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Cursor left


### `KEY_DOWN`

```ruby
Raylib::KEY_DOWN
# ->  264
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Cursor down


### `KEY_UP`

```ruby
Raylib::KEY_UP
# ->  265
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Cursor up


### `KEY_PAGE_UP`

```ruby
Raylib::KEY_PAGE_UP
# ->  266
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Page up


### `KEY_PAGE_DOWN`

```ruby
Raylib::KEY_PAGE_DOWN
# ->  267
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Page down


### `KEY_HOME`

```ruby
Raylib::KEY_HOME
# ->  268
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Home


### `KEY_END`

```ruby
Raylib::KEY_END
# ->  269
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: End


### `KEY_CAPS_LOCK`

```ruby
Raylib::KEY_CAPS_LOCK
# ->  280
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Caps lock


### `KEY_SCROLL_LOCK`

```ruby
Raylib::KEY_SCROLL_LOCK
# ->  281
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Scroll down


### `KEY_NUM_LOCK`

```ruby
Raylib::KEY_NUM_LOCK
# ->  282
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Num lock


### `KEY_PRINT_SCREEN`

```ruby
Raylib::KEY_PRINT_SCREEN
# ->  283
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Print screen


### `KEY_PAUSE`

```ruby
Raylib::KEY_PAUSE
# ->  284
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Pause


### `KEY_F1`

```ruby
Raylib::KEY_F1
# ->  290
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F1


### `KEY_F2`

```ruby
Raylib::KEY_F2
# ->  291
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F2


### `KEY_F3`

```ruby
Raylib::KEY_F3
# ->  292
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F3


### `KEY_F4`

```ruby
Raylib::KEY_F4
# ->  293
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F4


### `KEY_F5`

```ruby
Raylib::KEY_F5
# ->  294
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F5


### `KEY_F6`

```ruby
Raylib::KEY_F6
# ->  295
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F6


### `KEY_F7`

```ruby
Raylib::KEY_F7
# ->  296
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F7


### `KEY_F8`

```ruby
Raylib::KEY_F8
# ->  297
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F8


### `KEY_F9`

```ruby
Raylib::KEY_F9
# ->  298
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F9


### `KEY_F10`

```ruby
Raylib::KEY_F10
# ->  299
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F10


### `KEY_F11`

```ruby
Raylib::KEY_F11
# ->  300
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F11


### `KEY_F12`

```ruby
Raylib::KEY_F12
# ->  301
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: F12


### `KEY_LEFT_SHIFT`

```ruby
Raylib::KEY_LEFT_SHIFT
# ->  340
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Shift left


### `KEY_LEFT_CONTROL`

```ruby
Raylib::KEY_LEFT_CONTROL
# ->  341
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Control left


### `KEY_LEFT_ALT`

```ruby
Raylib::KEY_LEFT_ALT
# ->  342
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Alt left


### `KEY_LEFT_SUPER`

```ruby
Raylib::KEY_LEFT_SUPER
# ->  343
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Super left


### `KEY_RIGHT_SHIFT`

```ruby
Raylib::KEY_RIGHT_SHIFT
# ->  344
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Shift right


### `KEY_RIGHT_CONTROL`

```ruby
Raylib::KEY_RIGHT_CONTROL
# ->  345
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Control right


### `KEY_RIGHT_ALT`

```ruby
Raylib::KEY_RIGHT_ALT
# ->  346
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Alt right


### `KEY_RIGHT_SUPER`

```ruby
Raylib::KEY_RIGHT_SUPER
# ->  347
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Super right


### `KEY_KB_MENU`

```ruby
Raylib::KEY_KB_MENU
# ->  348
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: KB menu


### `KEY_KP_0`

```ruby
Raylib::KEY_KP_0
# ->  320
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 0


### `KEY_KP_1`

```ruby
Raylib::KEY_KP_1
# ->  321
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 1


### `KEY_KP_2`

```ruby
Raylib::KEY_KP_2
# ->  322
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 2


### `KEY_KP_3`

```ruby
Raylib::KEY_KP_3
# ->  323
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 3


### `KEY_KP_4`

```ruby
Raylib::KEY_KP_4
# ->  324
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 4


### `KEY_KP_5`

```ruby
Raylib::KEY_KP_5
# ->  325
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 5


### `KEY_KP_6`

```ruby
Raylib::KEY_KP_6
# ->  326
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 6


### `KEY_KP_7`

```ruby
Raylib::KEY_KP_7
# ->  327
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 7


### `KEY_KP_8`

```ruby
Raylib::KEY_KP_8
# ->  328
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 8


### `KEY_KP_9`

```ruby
Raylib::KEY_KP_9
# ->  329
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad 9


### `KEY_KP_DECIMAL`

```ruby
Raylib::KEY_KP_DECIMAL
# ->  330
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad .


### `KEY_KP_DIVIDE`

```ruby
Raylib::KEY_KP_DIVIDE
# ->  331
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad /


### `KEY_KP_MULTIPLY`

```ruby
Raylib::KEY_KP_MULTIPLY
# ->  332
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad *


### `KEY_KP_SUBTRACT`

```ruby
Raylib::KEY_KP_SUBTRACT
# ->  333
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad -


### `KEY_KP_ADD`

```ruby
Raylib::KEY_KP_ADD
# ->  334
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad +


### `KEY_KP_ENTER`

```ruby
Raylib::KEY_KP_ENTER
# ->  335
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad Enter


### `KEY_KP_EQUAL`

```ruby
Raylib::KEY_KP_EQUAL
# ->  336
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Keypad =


### `KEY_BACK`

```ruby
Raylib::KEY_BACK
# ->  4
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Android back button


### `KEY_MENU`

```ruby
Raylib::KEY_MENU
# ->  5
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Android menu button


### `KEY_VOLUME_UP`

```ruby
Raylib::KEY_VOLUME_UP
# ->  24
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Android volume up button


### `KEY_VOLUME_DOWN`

```ruby
Raylib::KEY_VOLUME_DOWN
# ->  25
```

Member of `enum KeyboardKey`, "Keyboard keys (US keyboard layout)".

Key: Android volume down button


### `RLGL_ENABLE_OPENGL_DEBUG_CONTEXT`

```ruby
Raylib::RLGL_ENABLE_OPENGL_DEBUG_CONTEXT
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-opengl-debug-context`
**Disable** | `--disable-opengl-debug-context`

Default build state: **Disabled**


### `RLGL_SHOW_GL_DETAILS_INFO`

```ruby
Raylib::RLGL_SHOW_GL_DETAILS_INFO
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-show-gl-details-info`
**Disable** | `--disable-show-gl-details-info`

Default build state: **Disabled**


### `SUPPORT_GPU_SKINNING`

```ruby
Raylib::SUPPORT_GPU_SKINNING
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-gpu-skinning`
**Disable** | `--disable-gpu-skinning`

Default build state: **Disabled**


### `SUPPORT_QUADS_DRAW_MODE`

```ruby
Raylib::SUPPORT_QUADS_DRAW_MODE
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-quads-draw-mode`
**Disable** | `--disable-quads-draw-mode`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_PMG`

```ruby
Raylib::SUPPORT_FILEFORMAT_PMG
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-png`
**Disable** | `--disable-fileformat-png`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_GIF`

```ruby
Raylib::SUPPORT_FILEFORMAT_GIF
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-gif`
**Disable** | `--disable-fileformat-gif`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_BMP`

```ruby
Raylib::SUPPORT_FILEFORMAT_BMP
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-bmp`
**Disable** | `--disable-fileformat-bmp`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_TGA`

```ruby
Raylib::SUPPORT_FILEFORMAT_TGA
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-tga`
**Disable** | `--disable-fileformat-tga`

Default build state: **Disabled**


### `SUPPORT_FILEFORMAT_QOI`

```ruby
Raylib::SUPPORT_FILEFORMAT_QOI
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-qoi`
**Disable** | `--disable-fileformat-qoi`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_PSD`

```ruby
Raylib::SUPPORT_FILEFORMAT_PSD
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-psd`
**Disable** | `--disable-fileformat-psd`

Default build state: **Disabled**


### `SUPPORT_FILEFORMAT_JPG`

```ruby
Raylib::SUPPORT_FILEFORMAT_JPG
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-jpg`
**Disable** | `--disable-fileformat-jpg`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_DDS`

```ruby
Raylib::SUPPORT_FILEFORMAT_DDS
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-dds`
**Disable** | `--disable-fileformat-dds`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_HDR`

```ruby
Raylib::SUPPORT_FILEFORMAT_HDR
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-hdr`
**Disable** | `--disable-fileformat-hdr`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_PIC`

```ruby
Raylib::SUPPORT_FILEFORMAT_PIC
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-pic`
**Disable** | `--disable-fileformat-pic`

Default build state: **Disabled**


### `SUPPORT_FILEFORMAT_PNM`

```ruby
Raylib::SUPPORT_FILEFORMAT_PNM
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-pnm`
**Disable** | `--disable-fileformat-pnm`

Default build state: **Disabled**


### `SUPPORT_FILEFORMAT_KTX`

```ruby
Raylib::SUPPORT_FILEFORMAT_KTX
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-ktx`
**Disable** | `--disable-fileformat-ktx`

Default build state: **Disabled**


### `SUPPORT_FILEFORMAT_ASTC`

```ruby
Raylib::SUPPORT_FILEFORMAT_ASTC
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-astc`
**Disable** | `--disable-fileformat-astc`

Default build state: **Disabled**


### `SUPPORT_FILEFORMAT_PKM`

```ruby
Raylib::SUPPORT_FILEFORMAT_PKM
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-pkm`
**Disable** | `--disable-fileformat-pkm`

Default build state: **Disabled**


### `SUPPORT_FILEFORMAT_PVR`

```ruby
Raylib::SUPPORT_FILEFORMAT_PVR
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-pvr`
**Disable** | `--disable-fileformat-pvr`

Default build state: **Disabled**


### `SUPPORT_FILEFORMAT_TTF`

```ruby
Raylib::SUPPORT_FILEFORMAT_TTF
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-ttf`
**Disable** | `--disable-fileformat-ttf`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_FNT`

```ruby
Raylib::SUPPORT_FILEFORMAT_FNT
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-fnt`
**Disable** | `--disable-fileformat-fnt`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_BDF`

```ruby
Raylib::SUPPORT_FILEFORMAT_BDF
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-bdf`
**Disable** | `--disable-fileformat-bdf`

Default build state: **Disabled**


### `SUPPORT_FILEFORMAT_OBJ`

```ruby
Raylib::SUPPORT_FILEFORMAT_OBJ
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-obj`
**Disable** | `--disable-fileformat-obj`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_MTL`

```ruby
Raylib::SUPPORT_FILEFORMAT_MTL
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-mtl`
**Disable** | `--disable-fileformat-mtl`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_GLTF`

```ruby
Raylib::SUPPORT_FILEFORMAT_GLTF
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-gltf`
**Disable** | `--disable-fileformat-gltf`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_VOX`

```ruby
Raylib::SUPPORT_FILEFORMAT_VOX
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-vox`
**Disable** | `--disable-fileformat-vox`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_M3D`

```ruby
Raylib::SUPPORT_FILEFORMAT_M3D
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-m3d`
**Disable** | `--disable-fileformat-m3d`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_WAV`

```ruby
Raylib::SUPPORT_FILEFORMAT_WAV
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-wav`
**Disable** | `--disable-fileformat-wav`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_OGG`

```ruby
Raylib::SUPPORT_FILEFORMAT_OGG
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-ogg`
**Disable** | `--disable-fileformat-ogg`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_MP3`

```ruby
Raylib::SUPPORT_FILEFORMAT_MP3
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-mp3`
**Disable** | `--disable-fileformat-mp3`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_QOA`

```ruby
Raylib::SUPPORT_FILEFORMAT_QOA
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-qoa`
**Disable** | `--disable-fileformat-qoa`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_FLAC`

```ruby
Raylib::SUPPORT_FILEFORMAT_FLAC
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-flac`
**Disable** | `--disable-fileformat-flac`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_XM`

```ruby
Raylib::SUPPORT_FILEFORMAT_XM
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-xm`
**Disable** | `--disable-fileformat-xm`

Default build state: **Enabled**


### `SUPPORT_FILEFORMAT_MOD`

```ruby
Raylib::SUPPORT_FILEFORMAT_MOD
# ->  true or false
```

Build config flag. A boolean value indicating if a specific raylib feature
was enabled at build time. Changing this option requires rebuilding easy_raylib
with one of the following options:

&nbsp; | Option
--- | :---
**Enable** | `--enable-fileformat-mod`
**Disable** | `--disable-fileformat-mod`

Default build state: **Enabled**


