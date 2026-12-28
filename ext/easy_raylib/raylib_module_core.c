#include "easy_raylib.h"

/**********
 * window *
 **********/

static VALUE erl_InitWindow(VALUE self, VALUE width, VALUE height, VALUE title)
{
    InitWindow(FIX2INT(width), FIX2INT(height), StringValueCStr(title));
    return Qnil;
}

static VALUE erl_CloseWindow(VALUE self)
{
    CloseWindow();
    return Qnil;
}

static VALUE erl_WindowShouldClose(VALUE self)
{
    if (WindowShouldClose()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsWindowReady(VALUE self)
{
    if (IsWindowReady()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsWindowFullscreen(VALUE self)
{
    if (IsWindowFullscreen()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsWindowHidden(VALUE self)
{
    if (IsWindowHidden()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsWindowMinimized(VALUE self)
{
    if (IsWindowMinimized()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsWindowMaximized(VALUE self)
{
    if (IsWindowMaximized()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsWindowFocused(VALUE self)
{
    if (IsWindowFocused()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsWindowResized(VALUE self)
{
    if (IsWindowResized()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsWindowState(VALUE self, VALUE flags)
{
    if (IsWindowState(NUM2UINT(flags))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_SetWindowState(VALUE self, VALUE flags)
{
    SetWindowState(NUM2UINT(flags));
    return Qnil;
}

static VALUE erl_ClearWindowState(VALUE self, VALUE flags)
{
    ClearWindowState(NUM2UINT(flags));
    return Qnil;
}

static VALUE erl_ToggleFullscreen(VALUE self)
{
    ToggleFullscreen();
    return Qnil;
}

static VALUE erl_ToggleBorderlessWindowed(VALUE self)
{
    ToggleBorderlessWindowed();
    return Qnil;
}

static VALUE erl_MaximizeWindow(VALUE self)
{
    MaximizeWindow();
    return Qnil;
}

static VALUE erl_MinimizeWindow(VALUE self)
{
    MinimizeWindow();
    return Qnil;
}

static VALUE erl_RestoreWindow(VALUE self)
{
    RestoreWindow();
    return Qnil;
}

static VALUE erl_SetWindowIcon(VALUE self, VALUE image)
{
    Image *pimage = VALUE2Image(image);
    SetWindowIcon(*pimage);
    return Qnil;
}

static VALUE erl_SetWindowIcons(VALUE self, VALUE images)
{
    int count = 0;
    Image *pimages = erl_gather_Image_array(images, &count);
    SetWindowIcons(pimages, count);
    return Qnil;
}

static VALUE erl_SetWindowTitle(VALUE self, VALUE title)
{
    SetWindowTitle(StringValueCStr(title));
    return title;
}

static VALUE erl_SetWindowPosition(VALUE self, VALUE x, VALUE y)
{
    SetWindowPosition(NUM2INT(x), NUM2INT(y));
    return Qnil;
}

static VALUE erl_SetWindowMonitor(VALUE self, VALUE monitor)
{
    SetWindowMonitor(FIX2INT(monitor));
    return Qnil;
}

static VALUE erl_SetWindowMinSize(VALUE self, VALUE width, VALUE height)
{
    SetWindowMinSize(NUM2INT(width), NUM2INT(height));
    return Qnil;
}

static VALUE erl_SetWindowMaxSize(VALUE self, VALUE width, VALUE height)
{
    SetWindowMaxSize(NUM2INT(width), NUM2INT(height));
    return Qnil;
}

static VALUE erl_SetWindowSize(VALUE self, VALUE width, VALUE height)
{
    SetWindowSize(NUM2INT(width), NUM2INT(height));
    return Qnil;
}

static VALUE erl_SetWindowOpacity(VALUE self, VALUE opacity)
{
    SetWindowOpacity((float)NUM2DBL(opacity));
    return Qnil;
}

static VALUE erl_SetWindowFocused(VALUE self)
{
    SetWindowFocused();
    return Qnil;
}

static VALUE erl_GetScreenWidth(VALUE self)
{
    int ret = GetScreenWidth();
    return INT2FIX(ret);
}

static VALUE erl_GetScreenHeight(VALUE self)
{
    int ret = GetScreenHeight();
    return INT2FIX(ret);
}

static VALUE erl_GetRenderWidth(VALUE self)
{
    int ret = GetRenderWidth();
    return INT2FIX(ret);
}

static VALUE erl_GetRenderHeight(VALUE self)
{
    int ret = GetRenderHeight();
    return INT2FIX(ret);
}

static VALUE erl_GetMonitorCount(VALUE self)
{
    int ret = GetMonitorCount();
    return INT2FIX(ret);
}

static VALUE erl_GetCurrentMonitor(VALUE self)
{
    int ret = GetCurrentMonitor();
    return INT2FIX(ret);
}

static VALUE erl_GetMonitorPosition(VALUE self, VALUE monitor)
{
    Vector2 ret = GetMonitorPosition(FIX2INT(monitor));
    return Vector22VALUE(ret);
}

static VALUE erl_GetMonitorWidth(VALUE self, VALUE monitor)
{
    int ret = GetMonitorWidth(FIX2INT(monitor));
    return INT2FIX(ret);
}

static VALUE erl_GetMonitorHeight(VALUE self, VALUE monitor)
{
    int ret = GetMonitorHeight(FIX2INT(monitor));
    return INT2FIX(ret);
}

static VALUE erl_GetMonitorPhysicalWidth(VALUE self, VALUE monitor)
{
    int ret = GetMonitorPhysicalWidth(FIX2INT(monitor));
    return INT2FIX(ret);
}

static VALUE erl_GetMonitorPhysicalHeight(VALUE self, VALUE monitor)
{
    int ret = (FIX2INT(monitor));
    return INT2FIX(ret);
}

static VALUE erl_GetMonitorRefreshRate(VALUE self, VALUE monitor)
{
    int ret = GetMonitorRefreshRate(FIX2INT(monitor));
    return INT2FIX(ret);
}

static VALUE erl_GetWindowPosition(VALUE self)
{
    Vector2 ret = GetWindowPosition();
    return Vector22VALUE(ret);
}

static VALUE erl_GetWindowScaleDPI(VALUE self)
{
    Vector2 ret = GetWindowScaleDPI();
    return Vector22VALUE(ret);
}

static VALUE erl_GetMonitorName(VALUE self, VALUE monitor)
{
    const char *ret = GetMonitorName(NUM2INT(monitor));
    return rb_str_new_cstr(ret);
}

static VALUE erl_SetClipboardText(VALUE self, VALUE text)
{
    SetClipboardText(StringValueCStr(text));
    return Qnil;
}

static VALUE erl_GetClipboardText(VALUE self)
{
    const char *ret = GetClipboardText();
    return rb_str_new_cstr(ret);
}

static VALUE erl_GetClipboardImage(VALUE self)
{
    Image img = GetClipboardImage();
    VALUE ret = Image2VALUE(img);
    return ret;
}

static VALUE erl_EnableEventWaiting(VALUE self)
{
    EnableEventWaiting();
    return Qnil;
}


static VALUE erl_DisableEventWaiting(VALUE self)
{
    DisableEventWaiting();
    return Qnil;
}


/**********
 * cursor *
 **********/

static VALUE erl_ShowCursor(VALUE self)
{
    ShowCursor();
    return Qnil;
}

static VALUE erl_HideCursor(VALUE self)
{
    HideCursor();
    return Qnil;
}

static VALUE erl_IsCursorHidden(VALUE self)
{
    if (IsCursorHidden()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_EnableCursor(VALUE self)
{
    EnableCursor();
    return Qnil;
}

static VALUE erl_DisableCursor(VALUE self)
{
    DisableCursor();
    return Qnil;
}

static VALUE erl_IsCursorOnScreen(VALUE self)
{
    if (IsCursorOnScreen()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

/***********
 * drawing *
 ***********/

static VALUE erl_ClearBackground(VALUE self, VALUE color)
{
    Color *c = VALUE2Color(color);
    ClearBackground(*c);
    return Qnil;
}

static VALUE erl_BeginDrawing(VALUE self)
{
    BeginDrawing();
    return Qnil;
}

static VALUE erl_EndDrawing(VALUE self)
{
    EndDrawing();
    return Qnil;
}

static VALUE erl_BeginMode2D(VALUE self, VALUE camera)
{
    Camera2D *pcamera = VALUE2Camera2D(camera);
    BeginMode2D(*pcamera);
    return Qnil;
}

static VALUE erl_EndMode2D(VALUE self)
{
    EndMode2D();
    return Qnil;
}

static VALUE erl_BeginMode3D(VALUE self, VALUE camera)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    BeginMode3D(*pcamera);
    return Qnil;
}

static VALUE erl_EndMode3D(VALUE self)
{
    EndMode3D();
    return Qnil;
}

static VALUE erl_BeginTextureMode(VALUE self, VALUE target)
{
    RenderTexture2D *ptarget = VALUE2RenderTexture2D(target);
    BeginTextureMode(*ptarget);
    return Qnil;
}

static VALUE erl_EndTextureMode(VALUE self)
{
    EndTextureMode();
    return Qnil;
}

static VALUE erl_BeginShaderMode(VALUE self, VALUE shader)
{
    Shader *pshader = VALUE2Shader(shader);
    BeginShaderMode(*pshader);
    return Qnil;
}

static VALUE erl_EndShaderMode(VALUE self)
{
    EndShaderMode();
    return Qnil;
}

static VALUE erl_BeginBlendMode(VALUE self, VALUE mode)
{
    BeginBlendMode(FIX2INT(mode));
    return Qnil;
}

static VALUE erl_EndBlendMode(VALUE self)
{
    EndBlendMode();
    return Qnil;
}

static VALUE erl_BeginScissorMode(VALUE self, VALUE x, VALUE y, VALUE width, VALUE height)
{
    BeginScissorMode(FIX2INT(x), FIX2INT(y), FIX2INT(width), FIX2INT(height));
    return Qnil;
}

static VALUE erl_EndScissorMode(VALUE self)
{
    EndScissorMode();
    return Qnil;
}

static VALUE erl_BeginVrStereoMode(VALUE self, VALUE config)
{
    VrStereoConfig *pconfig = VALUE2VrStereoConfig(config);
    BeginVrStereoMode(*pconfig);
    return Qnil;
}

static VALUE erl_EndVrStereoMode(VALUE self)
{
    EndVrStereoMode();
    return Qnil;
}

/*************
 * VR stereo *
 *************/

static VALUE erl_LoadVrStereoConfig(VALUE self, VALUE device)
{
    VrDeviceInfo *dinfo = VALUE2VrDeviceInfo(device);
    return VrStereoConfig2VALUE(LoadVrStereoConfig(*dinfo));
}

static VALUE erl_UnloadVrStereoConfig(VALUE self, VALUE config)
{
    VrStereoConfig *vrconf = VALUE2VrStereoConfig(config);
    UnloadVrStereoConfig(*vrconf);
    return Qnil;
}

/**********
 * shader *
 **********/

static const char *shader_filename_param(VALUE filename)
{
    switch (TYPE(filename)) {
    case T_NIL:
        return NULL;

    case T_STRING:
        return StringValueCStr(filename);

    case T_FIXNUM:
        if (FIX2INT(filename) == 0) {
            /* special-casing 0 as a synonym of NULL */
            return NULL;
        }
    }

    rb_raise(rb_eTypeError, "invalid tyoe - expected a filename String or nil");
}

static VALUE erl_LoadShader(VALUE self, VALUE vsFileName, VALUE fsFileName)
{
    const char *vs = shader_filename_param(vsFileName);
    const char *fs = shader_filename_param(fsFileName);
    Shader shader = LoadShader(vs, fs);
    return Shader2VALUE(shader);
}

static VALUE erl_LoadShaderFromMemory(VALUE self, VALUE vsCode, VALUE fsCode)
{
    Shader *shader;
    VALUE obj = TypedData_Make_Struct(mRaylib_cShader, Shader, &erl_Shader_type, shader);
    *shader = LoadShaderFromMemory(StringValueCStr(vsCode), StringValueCStr(fsCode));
    return obj;
}

static VALUE erl_IsShaderValid(VALUE self, VALUE shader)
{
    Shader *s = VALUE2Shader(shader);
    if (IsShaderValid(*s)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_GetShaderLocation(VALUE self, VALUE shader, VALUE uniformName)
{
    Shader *pshader = VALUE2Shader(shader);
    int ret = GetShaderLocation(*pshader, StringValueCStr(uniformName));
    return INT2FIX(ret);
}

static VALUE erl_GetShaderLocationAttrib(VALUE self, VALUE shader, VALUE attribName)
{
    Shader *pshader = VALUE2Shader(shader);
    int ret = GetShaderLocationAttrib(*pshader, StringValueCStr(attribName));
    return INT2FIX(ret);
}

static VALUE erl_SetShaderValue(VALUE self, VALUE shader, VALUE locIndex, VALUE value, VALUE uniformType)
{
    Shader *pshader = VALUE2Shader(shader);
    int loc = FIX2INT(locIndex);
    int type = NUM2INT(uniformType);
    void *pvalue = get_uniform_pointer(value, uniformType);
    SetShaderValue(*pshader, loc, pvalue, type);
    return Qnil;
}

static VALUE erl_SetShaderValueV(VALUE self, VALUE shader, VALUE locIndex, VALUE value, VALUE uniformType, VALUE count)
{
    Shader *pshader = VALUE2Shader(shader);
    int type = NUM2INT(uniformType);
    int uniform_count = NUM2INT(count);

    int multiplier = get_uniform_multiplier(type);
    int total_vars = uniform_count * multiplier;

    void *buf = NULL;

    switch (type) {
    case SHADER_UNIFORM_VEC3:
        total_vars = uniform_count;
        buf = erl_gather_Vector3_array2(value, &total_vars, false);
        break;
    case SHADER_UNIFORM_FLOAT:
        /* fallthrough */
    case SHADER_UNIFORM_VEC2:
        /* fallthrough */
    case SHADER_UNIFORM_VEC4:
        buf = erl_gather_float_array2(value, &total_vars, false);
        break;

    case SHADER_UNIFORM_SAMPLER2D:
        /* fallthrough */
    case SHADER_UNIFORM_INT:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC2:
        /* fallthrough */
    case SHADER_UNIFORM_IVEC3: 
        /* fallthrough */
    case SHADER_UNIFORM_IVEC4:
        buf = erl_gather_int_array2(value, &total_vars, false);
        break;

    case SHADER_UNIFORM_UINT:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC2:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC3:
        /* fallthrough */
    case SHADER_UNIFORM_UIVEC4:
        buf = erl_gather_uint_array2(value, &total_vars, false);
        break;

    default:
        rb_raise(rb_eTypeError, "invalid uniform type %d", type);
    }

    SetShaderValueV(*pshader, NUM2INT(locIndex), buf, type, uniform_count);
    return Qnil;
}

static VALUE erl_SetShaderValueMatrix(VALUE self, VALUE shader, VALUE locIndex, VALUE mat)
{
    Shader *pshader = VALUE2Shader(shader);
    Matrix *pmatrix = VALUE2Matrix(mat);
    SetShaderValueMatrix(*pshader, FIX2INT(locIndex), *pmatrix);
    return Qnil;
}

static VALUE erl_SetShaderValueTexture(VALUE self, VALUE shader, VALUE locIndex, VALUE texture)
{
    Shader *pshader = VALUE2Shader(shader);
    Texture2D *ptexture = VALUE2Texture2D(texture);
    SetShaderValueTexture(*pshader, FIX2INT(locIndex), *ptexture);
    return Qnil;
}

static VALUE erl_UnloadShader(VALUE self, VALUE shader)
{
    Shader *pshader = VALUE2Shader(shader);
    UnloadShader(*pshader);
    return Qnil;
}

/****************
 * screen-space *
 ****************/

static VALUE erl_GetScreenToWorldRay(VALUE self, VALUE position, VALUE camera)
{
    Vector2 *vposition = VALUE2Vector2(position);
    Camera3D *pcamera  = VALUE2Camera3D(camera);
    Ray ret = GetScreenToWorldRay(*vposition, *pcamera);
    return Ray2VALUE(ret);
}

static VALUE erl_GetScreenToWorldRayEx(VALUE self, VALUE position, VALUE camera, VALUE x, VALUE y)
{
    Vector2 *vposition = VALUE2Vector2(position);
    Camera3D *pcamera  = VALUE2Camera3D(camera);
    Ray ret = GetScreenToWorldRayEx(*vposition, *pcamera, NUM2INT(x), NUM2INT(y));
    return Ray2VALUE(ret);
}

static VALUE erl_GetWorldToScreen(VALUE self, VALUE position, VALUE camera)
{
    Vector3 *vposition = VALUE2Vector3(position);
    Camera3D *pcamera  = VALUE2Camera3D(camera);
    Vector2 ret = GetWorldToScreen(*vposition, *pcamera);
    return Vector22VALUE(ret);
}

static VALUE erl_GetWorldToScreenEx(VALUE self, VALUE position, VALUE camera, VALUE x, VALUE y)
{
    Vector3 *vposition = VALUE2Vector3(position);
    Camera3D *pcamera  = VALUE2Camera3D(camera);
    Vector2 ret = GetWorldToScreenEx(*vposition, *pcamera, NUM2INT(x), NUM2INT(y));
    return Vector22VALUE(ret);
}

static VALUE erl_GetWorldToScreen2D(VALUE self, VALUE position, VALUE camera)
{
    Vector2 *vposition = VALUE2Vector2(position);
    Camera2D *pcamera  = VALUE2Camera2D(camera);
    Vector2 ret = GetWorldToScreen2D(*vposition, *pcamera);
    return Vector22VALUE(ret);
}

static VALUE erl_GetScreenToWorld2D(VALUE self, VALUE position, VALUE camera)
{
    Vector2 *vposition = VALUE2Vector2(position);
    Camera2D *pcamera  = VALUE2Camera2D(camera);
    Vector2 ret = GetScreenToWorld2D(*vposition, *pcamera);
    return Vector22VALUE(ret);
}

static VALUE erl_GetCameraMatrix(VALUE self, VALUE camera)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    Matrix ret = GetCameraMatrix(*pcamera);
    return Matrix2VALUE(ret);
}

static VALUE erl_GetCameraMatrix2D(VALUE self, VALUE camera)
{
    Camera2D *pcamera = VALUE2Camera2D(camera);
    Matrix ret = GetCameraMatrix2D(*pcamera);
    return Matrix2VALUE(ret);
}

/**********
 * timing *
 **********/

static VALUE erl_SetTargetFPS(VALUE self, VALUE fps)
{
    SetTargetFPS(NUM2INT(fps));
    return fps;
}

static VALUE erl_GetFrameTime(VALUE self)
{
    float frame_time = GetFrameTime();
    return DBL2NUM(frame_time);
}

static VALUE erl_GetTime(VALUE self)
{
    double time = GetTime();
    return DBL2NUM(time);
}

static VALUE erl_GetFPS(VALUE self)
{
    int fps = GetFPS();
    return INT2NUM(fps);
}

/************************
 * custom frame control *
 ************************/

static VALUE erl_SwapScreenBuffer(VALUE self)
{
    SwapScreenBuffer();
    return Qnil;
}

static VALUE erl_PollInputEvents(VALUE self)
{
    PollInputEvents();
    return Qnil;
}

static VALUE erl_WaitTime(VALUE self, VALUE seconds)
{
    WaitTime(NUM2DBL(seconds));
    return Qnil;
}

/****************************
 * random number generation *
 ****************************/

static VALUE erl_SetRandomSeed(VALUE self, VALUE seed)
{
    SetRandomSeed(NUM2UINT(seed));
    return Qnil;
}

static VALUE erl_GetRandomValue(VALUE self, VALUE min, VALUE max)
{
    int ret = GetRandomValue(NUM2UINT(min), NUM2UINT(max));
    return INT2NUM(ret);
}

static VALUE erl_LoadRandomSequence(VALUE self, VALUE count, VALUE min, VALUE max)
{
    unsigned int uicount = NUM2UINT(count);
    unsigned int imin    = NUM2UINT(min);
    unsigned int imax    = NUM2UINT(max);

    VALUE rseq = rb_ary_new_capa(uicount);

    int *seq = LoadRandomSequence(uicount, imin, imax);

    if (seq) {
        for (unsigned int i = 0; i < uicount; i++) {
            rb_ary_store(rseq, i, INT2NUM(seq[i]));
        }

        UnloadRandomSequence(seq);
    }

    return rseq;
}

static VALUE erl_UnloadRandomSequence(VALUE self, VALUE sequence)
{
    /* do nothing - already called UnloadRandomSequence() in LoadRandomSequence() */
    WARN_NOOP_FUNC(UnloadRandomSequence);
    return Qnil;
}

/********
 * misc *
 ********/

static VALUE erl_TakeScreenshot(VALUE self, VALUE fileName)
{
    TakeScreenshot(StringValueCStr(fileName));
    return fileName;
}

static VALUE erl_SetConfigFlags(VALUE self, VALUE flags)
{
    SetConfigFlags(NUM2UINT(flags));
    return Qnil;
}

static VALUE erl_OpenURL(VALUE self, VALUE url)
{
    OpenURL(StringValueCStr(url));
    return url;
}

/***********
 * logging *
 ***********/

static VALUE erl_SetTraceLogLevel(VALUE self, VALUE logLevel)
{
    SetTraceLogLevel(FIX2INT(logLevel));
    return Qnil;
}

static VALUE erl_TraceLog(int argc, VALUE *argv, VALUE self)
{
    if (argc < 2) {
        rb_raise(rb_eArgError, "not enough args - expected: logLevel, fnt, ...");
    }
    int logLevel = FIX2INT(argv[0]);

    if (argc > 2) {
        VALUE *rest = &(argv[2]);
        VALUE str = rb_str_format(argc - 2, rest, argv[1]);
        TraceLog(logLevel, "%s", StringValueCStr(str));
    } else {
        TraceLog(logLevel, "%s", StringValueCStr(argv[1]));
    }
    return Qnil;
}

static VALUE trace_log_callback_block = Qnil;

static void erl_TraceLogCallbackWrapper(int logLevel, const char *text, va_list args)
{
    if (!NIL_P(trace_log_callback_block)) {
        VALUE msg = rb_vsprintf(text, args);
        rb_funcall(trace_log_callback_block, erl_call_id, 2, INT2FIX(logLevel), msg);
    }
}

static VALUE erl_SetTraceLogCallback(int argc, VALUE *argv, VALUE self)
{
    VALUE proc = Qnil;
    switch (argc) {
    case 0:
        /* do nothing */
        break;

    case 1:
        proc = argv[0];
        break;

    default:
        /* do nothing */
        break;
    }

    if (rb_block_given_p()) {
        proc = rb_block_proc();
    }

    if (NIL_P(proc)) {
        trace_log_callback_block = Qnil;
        SetTraceLogCallback(NULL);
    } else {
        trace_log_callback_block = proc;
        SetTraceLogCallback(erl_TraceLogCallbackWrapper);
    }
    return Qnil;
}

/**************************
 * file system management *
 **************************/

static VALUE erl_LoadFileData(VALUE self, VALUE fileName, VALUE dataSize)
{
    int size = GET_MutableInteger(dataSize);
    unsigned char *data = LoadFileData(StringValueCStr(fileName), &size);
    SET_MutableInteger(dataSize, size);
    VALUE ret = rb_str_new((const char *)data, size);
    UnloadFileData(data);
    return ret;
}

static VALUE erl_UnloadFileData(VALUE self, VALUE data)
{
    /* do nothing */
    WARN_NOOP_FUNC(UnloadFileData);
    return Qnil;
}

static VALUE erl_SaveFileData(VALUE self, VALUE fileName, VALUE data, VALUE dataSize)
{
    int size = 0;
    unsigned char *ptr = get_data_pointer_from_value(data, dataSize, &size);

    if (SaveFileData(StringValueCStr(fileName), ptr, size)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_LoadFileText(VALUE self, VALUE fileName)
{
    char *text = LoadFileText(StringValueCStr(fileName));
    if (text) {
        VALUE ret = rb_str_new_cstr(text);
        UnloadFileText(text);
        return ret;
    } else {
        return Qnil;
    }
}

static VALUE erl_UnloadFileText(VALUE self, VALUE text)
{
    /* do nothing - already called UnloadDroppedFiles() in LoadFileText() */
    WARN_NOOP_FUNC(UnloadFileText);
    return Qnil;
}

static VALUE erl_SaveFileText(VALUE self, VALUE fileName, VALUE text)
{
    if (SaveFileText(StringValueCStr(fileName), StringValueCStr(text))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_ExportDataAsCode(VALUE self, VALUE data, VALUE fileName)
{
    Check_Type(data, T_STRING);

    long dsize = RSTRING_LEN(data);
    char *dptr = RSTRING_PTR(data);

    if (ExportDataAsCode((unsigned char *)dptr, dsize, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

/*************************
 * file access callbacks *
 *************************/

static VALUE load_file_data_callback_block = Qnil;
static VALUE save_file_data_callback_block = Qnil;
static VALUE load_file_text_callback_block = Qnil;
static VALUE save_file_text_callback_block = Qnil;

static unsigned char *erl_LoadFileDataCallbackWrapper(const char *fileName, int *dataSize)
{
    if (NIL_P(load_file_data_callback_block)) {
        return NULL;
    } else {
        VALUE data = rb_funcall(load_file_data_callback_block,
                                erl_call_id,
                                1,
                                rb_str_new_cstr(fileName));
        unsigned char *dataptr = get_data_pointer_from_value(data, -1, dataSize);
        unsigned char *ret = ERL_MALLOC(*dataSize);
        memcpy(ret, dataptr, *dataSize);
        return ret;
    }
}

static bool erl_SaveFileDataCallbackWrapper(const char *fileName, const void *data, int dataSize)
{
    if (NIL_P(save_file_data_callback_block)) {
        return false;
    } else {
        VALUE status = rb_funcall(save_file_data_callback_block,
                                  erl_call_id,
                                  3,
                                  rb_str_new_cstr(fileName),
                                  rb_str_new(data, dataSize),
                                  INT2NUM(dataSize));
        if (RTEST(status)) {
            return true;
        } else {
            return false;
        }
    }
}

static char *erl_LoadFileTextCallbackWrapper(const char *fileName)
{
    if (NIL_P(load_file_text_callback_block)) {
        return NULL;
    } else {
        VALUE text = rb_funcall(load_file_text_callback_block,
                                erl_call_id,
                                1,
                                rb_str_new_cstr(fileName));
        char *textp = StringValueCStr(text);
        int len = strlen(textp);
        char *ret = ERL_MALLOC(len + 1);
        memcpy(ret, textp, len);
        ret[len] = '\0';
        return ret;
    }
}

static bool erl_SaveFileTextCallbackWrapper(const char *fileName, const char *text)
{
    if (NIL_P(save_file_text_callback_block)) {
        return Qfalse;
    } else {
        VALUE status = rb_funcall(save_file_text_callback_block,
                                  erl_call_id,
                                  2,
                                  rb_str_new_cstr(fileName),
                                  rb_str_new_cstr(text));
        if (RTEST(status)) {
            return true;
        } else {
            return false;
        }
    }
}

VALUE erl_SetLoadFileDataCallback(int argc, VALUE *argv, VALUE self)
{
    VALUE proc = Qnil;
    switch (argc) {
    case 0:
        /* do nothing */
        break;

    case 1:
        proc = argv[0];
        break;

    default:
        /* do nothing */
        break;
    }

    if (rb_block_given_p()) {
        proc = rb_block_proc();
    }

    if (NIL_P(proc)) {
        load_file_data_callback_block = Qnil;
        SetLoadFileDataCallback(NULL);
    } else {
        load_file_data_callback_block = proc;
        SetLoadFileDataCallback(erl_LoadFileDataCallbackWrapper);
    }

    rb_global_variable(&load_file_data_callback_block);

    return Qnil;
}

VALUE erl_SetSaveFileDataCallback(int argc, VALUE *argv, VALUE self)
{
    VALUE proc = Qnil;
    switch (argc) {
    case 0:
        /* do nothing */
        break;

    case 1:
        proc = argv[0];
        break;

    default:
        /* do nothing */
        break;
    }

    if (rb_block_given_p()) {
        proc = rb_block_proc();
    }

    if (NIL_P(proc)) {
        save_file_data_callback_block = Qnil;
        SetSaveFileDataCallback(NULL);
    } else {
        save_file_data_callback_block = proc;
        SetSaveFileDataCallback(erl_SaveFileDataCallbackWrapper);
    }

    rb_global_variable(&save_file_data_callback_block);

    return Qnil;
}

VALUE erl_SetLoadFileTextCallback(int argc, VALUE *argv, VALUE self)
{
    VALUE proc = Qnil;
    switch (argc) {
    case 0:
        /* do nothing */
        break;

    case 1:
        proc = argv[0];
        break;

    default:
        /* do nothing */
        break;
    }

    if (rb_block_given_p()) {
        proc = rb_block_proc();
    }

    if (NIL_P(proc)) {
        load_file_text_callback_block = Qnil;
        SetLoadFileTextCallback(NULL);
    } else {
        load_file_text_callback_block = proc;
        SetLoadFileTextCallback(erl_LoadFileTextCallbackWrapper);
    }

    rb_global_variable(&load_file_text_callback_block);

    return Qnil;
}

VALUE erl_SetSaveFileTextCallback(int argc, VALUE *argv, VALUE self)
{
    VALUE proc = Qnil;
    switch (argc) {
    case 0:
        /* do nothing */
        break;

    case 1:
        proc = argv[0];
        break;

    default:
        /* do nothing */
        break;
    }

    if (rb_block_given_p()) {
        proc = rb_block_proc();
    }

    if (NIL_P(proc)) {
        save_file_text_callback_block = Qnil;
        SetSaveFileTextCallback(NULL);
    } else {
        save_file_text_callback_block = proc;
        SetSaveFileTextCallback(erl_SaveFileTextCallbackWrapper);
    }

    rb_global_variable(&save_file_text_callback_block);

    return Qnil;
}

/***************
 * file access *
 ***************/

VALUE erl_FileRename(VALUE self, VALUE fileName, VALUE fileRename)
{
    int ret = FileRename(StringValueCStr(fileName),
                         StringValueCStr(fileRename));
    return INT2NUM(ret);
}

VALUE erl_FileRemove(VALUE self, VALUE fileName)
{
    int ret = FileRemove(StringValueCStr(fileName));
    return INT2NUM(ret);
}

VALUE erl_FileCopy(VALUE self, VALUE srcPath, VALUE dstPath)
{
    int ret = FileCopy(StringValueCStr(srcPath),
                       StringValueCStr(dstPath));
    return INT2NUM(ret);
}

VALUE erl_FileMove(VALUE self, VALUE srcPath, VALUE dstPath)
{
    int ret = FileCopy(StringValueCStr(srcPath),
                       StringValueCStr(dstPath));
    return INT2NUM(ret);
}

VALUE erl_FileTextReplace(VALUE self, VALUE fileName, VALUE search, VALUE replacement)
{
    int ret = FileTextReplace(StringValueCStr(fileName),
                              StringValueCStr(search),
                              StringValueCStr(replacement));
    return INT2NUM(ret);
}

VALUE erl_FileTextFindIndex(VALUE self, VALUE fileName, VALUE search)
{
    int ret = FileTextFindIndex(StringValueCStr(fileName),
                                StringValueCStr(search));
    return INT2NUM(ret);
}

VALUE erl_FileExists(VALUE self, VALUE fileName)
{
    if (FileExists(StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_DirectoryExists(VALUE self, VALUE dirPath)
{
    if (DirectoryExists(StringValueCStr(dirPath))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_IsFileExtension(VALUE self, VALUE fileName, VALUE ext)
{
    if (IsFileExtension(StringValueCStr(fileName),
                        StringValueCStr(ext))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_IsFileHidden(VALUE self, VALUE filePath)
{
    if (IsFileHidden(StringValueCStr(filePath))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_GetFileLength(VALUE self, VALUE fileName)
{
    int ret = GetFileLength(StringValueCStr(fileName));
    return INT2NUM(ret);
}

VALUE erl_GetFileModTime(VALUE self, VALUE fileName)
{
    long mtime = GetFileModTime(StringValueCStr(fileName));
    return LONG2NUM(mtime);
}

VALUE erl_GetFileExtension(VALUE self, VALUE fileName)
{
    const char *ext = GetFileExtension(StringValueCStr(fileName));
    if (ext) {
        return rb_str_new_cstr(ext);
    } else {
        return Qnil;
    }
}

VALUE erl_GetFileName(VALUE self, VALUE filePath)
{
    const char *name = GetFileName(StringValueCStr(filePath));
    return rb_str_new_cstr(name);
}

VALUE erl_GetFileNameWithoutExt(VALUE self, VALUE filePath)
{
    const char *name = GetFileNameWithoutExt(StringValueCStr(filePath));
    return rb_str_new_cstr(name);
}

VALUE erl_GetDirectoryPath(VALUE self, VALUE filePath)
{
    const char *path = GetDirectoryPath(StringValueCStr(filePath));
    return rb_str_new_cstr(path);
}

VALUE erl_GetPrevDirectoryPath(VALUE self, VALUE dirPath)
{
    const char *path = GetPrevDirectoryPath(StringValueCStr(dirPath));
    return rb_str_new_cstr(path);
}

VALUE erl_GetWorkingDirectory(VALUE self)
{
    const char *dir = GetWorkingDirectory();
    return rb_str_new_cstr(dir);
}

VALUE erl_GetApplicationDirectory(VALUE self)
{
    const char *dir = GetApplicationDirectory();
    return rb_str_new_cstr(dir);
}

VALUE erl_MakeDirectory(VALUE self, VALUE fileName)
{
    int ret = MakeDirectory(StringValueCStr(fileName));
    return INT2NUM(ret);
}

VALUE erl_ChangeDirectory(VALUE self, VALUE dirPath)
{
    if (ChangeDirectory(StringValueCStr(dirPath))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_IsPathFile(VALUE self, VALUE path)
{
    if (IsPathFile(StringValueCStr(path))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_IsPathDirectory(VALUE self, VALUE path)
{
    if (IsPathDirectory(StringValueCStr(path))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_IsPathAbsolute(VALUE self, VALUE path)
{
    if (IsPathAbsolute(StringValueCStr(path))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_IsFileNameValid(VALUE self, VALUE fileName)
{
    if (IsFileNameValid(StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_LoadDirectoryFiles(VALUE self, VALUE dirPath)
{
    FilePathList fplist = LoadDirectoryFiles(StringValueCStr(dirPath));
    VALUE arr = rb_ary_new_capa(fplist.count);
    for (int i=0; i<fplist.count; i++) {
        VALUE path = rb_str_new_cstr(fplist.paths[i]);
        rb_ary_store(arr, i, path);
    }
    UnloadDirectoryFiles(fplist);
    return create_FilePathList_from_array(arr);
}

VALUE erl_LoadDirectoryFilesEx(VALUE self, VALUE basePath, VALUE filter, VALUE scanSubdirs)
{
    FilePathList fplist = LoadDirectoryFilesEx(StringValueCStr(basePath),
                                               StringValueCStr(filter),
                                               TYPE(scanSubdirs) == T_TRUE);
    VALUE arr = rb_ary_new_capa(fplist.count);
    for (int i=0; i<fplist.count; i++) {
        VALUE path = rb_str_new_cstr(fplist.paths[i]);
        rb_ary_store(arr, i, path);
    }
    UnloadDirectoryFiles(fplist);
    return create_FilePathList_from_array(arr);
}

VALUE erl_UnloadDirectoryFiles(VALUE self, VALUE files)
{
    /* do nothing - already called UnloadDroppedFiles() in LoadDirectoryFiles() */
    WARN_NOOP_FUNC(UnloadDirectoryFiles);
    return Qnil;
}

VALUE erl_IsFileDropped(VALUE self)
{
    if (IsFileDropped()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

VALUE erl_LoadDroppedFiles(VALUE self)
{
    FilePathList fplist = LoadDroppedFiles();

    VALUE arr = rb_ary_new();

    for (int i=0; i<fplist.count; i++) {
        VALUE path = rb_str_new_cstr(fplist.paths[i]);
        rb_ary_store(arr, i, path);
    }

    UnloadDroppedFiles(fplist);

    return create_FilePathList_from_array(arr);
}

VALUE erl_UnloadDroppedFiles(VALUE self, VALUE files)
{
    /* do nothing - already called UnloadDroppedFiles() in LoadDroppedFiles() */
    WARN_NOOP_FUNC(UnloadDroppedFiles);
    return Qnil;
}

VALUE erl_GetDirectoryFileCount(VALUE self, VALUE dirPath)
{
    unsigned int count = GetDirectoryFileCount(StringValueCStr(dirPath));
    return UINT2NUM(count);
}

VALUE erl_GetDirectoryFileCountEx(VALUE self, VALUE dirPath,VALUE filter, VALUE scanSubdirs)
{
    unsigned int count = GetDirectoryFileCountEx(StringValueCStr(dirPath),
                                                 StringValueCStr(filter),
                                                 TYPE(scanSubdirs) == T_TRUE);
    return UINT2NUM(count);
}

/************************
 * compression/encoding *
 ************************/

static VALUE erl_CompressData(VALUE self, VALUE data, VALUE dataSize, VALUE compDataSize)
{
    int dsize = 0;
    unsigned char *ptr = get_data_pointer_from_value(data, dataSize, &dsize);
    int compsize = GET_MutableInteger(compDataSize);
    unsigned char *compdata = CompressData(ptr, dsize, &compsize);
    SET_MutableInteger(compDataSize, compsize);
    VALUE ret = rb_str_new((char *)compdata, compsize);
    MemFree(compdata);
    return ret;
}

static VALUE erl_DecompressData(VALUE self, VALUE compData, VALUE compDataSize, VALUE dataSize)
{
    int compsize = 0;
    unsigned char *ptr = get_data_pointer_from_value(compData, compDataSize, &compsize);
    int dsize = GET_MutableInteger(dataSize);
    unsigned char *data = DecompressData(ptr, compsize, &dsize);
    SET_MutableInteger(dataSize, dsize);
    VALUE ret = rb_str_new((char *)data, dsize);
    MemFree(data);
    return ret;
}

static VALUE erl_EncodeDataBase64(VALUE self, VALUE data, VALUE dataSize, VALUE outputSize)
{
    int dsize = 0;
    unsigned char *ptr = get_data_pointer_from_value(data, dataSize, &dsize);
    int outsize = GET_MutableInteger(outputSize);
    char *b64 = EncodeDataBase64(ptr, dsize, &outsize);
    SET_MutableInteger(outputSize, outsize);
    VALUE ret = rb_usascii_str_new_cstr(b64);
    MemFree(b64);
    return ret;
}

static VALUE erl_DecodeDataBase64(VALUE self, VALUE text, VALUE outputSize)
{
    int outsize = GET_MutableInteger(outputSize);
    unsigned char *data = DecodeDataBase64(StringValueCStr(text), &outsize);
    SET_MutableInteger(outputSize, outsize);
    VALUE ret = rb_str_new((char *)data, outsize);
    MemFree(data);
    return ret;
}

static VALUE erl_ComputeCRC32(VALUE self, VALUE data, VALUE dataSize)
{
    int size = 0;
    unsigned char *ptr = get_data_pointer_from_value(data, dataSize, &size);
    unsigned int crc = ComputeCRC32(ptr, size);
    return UINT2NUM(crc);
}

static VALUE erl_ComputeMD5(VALUE self, VALUE data, VALUE dataSize)
{
    int size = 0;
    unsigned char *ptr = get_data_pointer_from_value(data, dataSize, &size);
    const unsigned int *md5 = ComputeMD5(ptr, size);
    return rb_str_new((const char *)md5, sizeof(unsigned int) * 4);
}

static VALUE erl_ComputeSHA1(VALUE self, VALUE data, VALUE dataSize)
{
    int size = 0;
    unsigned char *ptr = get_data_pointer_from_value(data, dataSize, &size);
    const unsigned int *sha1 = ComputeSHA1(ptr, size);
    swap_byte_order_unsigned_ints(sha1, 5);
    return rb_str_new((const char *)sha1, sizeof(unsigned int) * 5);
}

static VALUE erl_ComputeSHA256(VALUE self, VALUE data, VALUE dataSize)
{
    int size = 0;
    unsigned char *ptr = get_data_pointer_from_value(data, dataSize, &size);
    const unsigned int *sha256 = ComputeSHA256(ptr, size);
    swap_byte_order_unsigned_ints(sha256, 8);
    return rb_str_new((const char *)sha256, sizeof(unsigned int) * 8);
}

/*********************
 * automation events *
 *********************/

static VALUE erl_LoadAutomationEventList(VALUE self, VALUE fileName)
{
    char *fn = NULL;
    if (NIL_OR_INTZERO_P(fileName)) {
        /* do nothing */
    } else {
        fn = StringValueCStr(fileName);
    }
    AutomationEventList ret = LoadAutomationEventList(fn);
    return AutomationEventList2VALUE(ret);
}

static VALUE erl_UnloadAutomationEventList(VALUE self, VALUE list)
{
    AutomationEventList *alist = VALUE2AutomationEventList(list);
    UnloadAutomationEventList(*alist);
    return Qnil;
}

static VALUE erl_ExportAutomationEventList(VALUE self, VALUE list, VALUE fileName)
{
    AutomationEventList *alist = VALUE2AutomationEventList(list);
    if (ExportAutomationEventList(*alist, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_SetAutomationEventList(VALUE self, VALUE list)
{
    AutomationEventList *alist = VALUE2AutomationEventList(list);
    SetAutomationEventList(alist);
    return Qnil;
}

static VALUE erl_SetAutomationEventBaseFrame(VALUE self, VALUE frame)
{
    SetAutomationEventBaseFrame(NUM2INT(frame));
    return Qnil;
}

static VALUE erl_StartAutomationEventRecording(VALUE self)
{
    StartAutomationEventRecording();
    return Qnil;
}

static VALUE erl_StopAutomationEventRecording(VALUE self)
{
    StopAutomationEventRecording();
    return Qnil;
}

static VALUE erl_PlayAutomationEvent(VALUE self, VALUE event)
{
    AutomationEvent *pevent = VALUE2AutomationEvent(event);
    PlayAutomationEvent(*pevent);
    return Qnil;
}

/*******************
 * input: keyboard *
 *******************/

static VALUE erl_IsKeyPressed(VALUE self, VALUE key)
{
    if (IsKeyPressed(FIX2INT(key))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsKeyPressedRepeat(VALUE self, VALUE key)
{
    if (IsKeyPressedRepeat(FIX2INT(key))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsKeyDown(VALUE self, VALUE key)
{
    if (IsKeyDown(FIX2INT(key))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsKeyReleased(VALUE self, VALUE key)
{
    if (IsKeyReleased(FIX2INT(key))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsKeyUp(VALUE self, VALUE key)
{
    if (IsKeyUp(FIX2INT(key))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}
static VALUE erl_IsKeyPressedInt(VALUE self, VALUE key)
{
    if (IsKeyPressed(FIX2INT(key))) {
        return INT2FIX(1);
    } else {
        return INT2FIX(0);
    }
}

static VALUE erl_IsKeyDownInt(VALUE self, VALUE key)
{
    if (IsKeyDown(FIX2INT(key))) {
        return INT2FIX(1);
    } else {
        return INT2FIX(0);
    }
}

static VALUE erl_IsKeyReleasedInt(VALUE self, VALUE key)
{
    if (IsKeyReleased(FIX2INT(key))) {
        return INT2FIX(1);
    } else {
        return INT2FIX(0);
    }
}

static VALUE erl_IsKeyUpInt(VALUE self, VALUE key)
{
    if (IsKeyUp(FIX2INT(key))) {
        return INT2FIX(1);
    } else {
        return INT2FIX(0);
    }
}

static VALUE erl_GetKeyPressed(VALUE self)
{
    int ret = GetKeyPressed();
    return INT2FIX(ret);
}

static VALUE erl_GetCharPressed(VALUE self)
{
    int ret = GetCharPressed();
    return INT2FIX(ret);
}

static VALUE erl_GetKeyName(VALUE self, VALUE key)
{
    const char *name = GetKeyName(FIX2INT(key));
    return rb_str_new_cstr(name);
}

static VALUE erl_SetExitKey(VALUE self, VALUE key)
{
    SetExitKey(FIX2INT(key));
    return Qnil;
}

/*******************
 * input: gamepads *
 *******************/

static VALUE erl_IsGamepadAvailable(VALUE self, VALUE gamepad)
{
    if (IsGamepadAvailable(FIX2INT(gamepad))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_GetGamepadName(VALUE self, VALUE gamepad)
{
    const char *name = GetGamepadName(FIX2INT(gamepad));
    return rb_str_new_cstr(name);
}

static VALUE erl_IsGamepadButtonPressed(VALUE self, VALUE gamepad, VALUE button)
{
    if (IsGamepadButtonPressed(FIX2INT(gamepad), FIX2INT(button))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsGamepadButtonDown(VALUE self, VALUE gamepad, VALUE button)
{
    if (IsGamepadButtonDown(FIX2INT(gamepad), FIX2INT(button))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsGamepadButtonReleased(VALUE self, VALUE gamepad, VALUE button)
{
    if (IsGamepadButtonReleased(FIX2INT(gamepad), FIX2INT(button))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsGamepadButtonUp(VALUE self, VALUE gamepad, VALUE button)
{
    if (IsGamepadButtonUp(FIX2INT(gamepad), FIX2INT(button))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_GetGamepadButtonPressed(VALUE self)
{
    int ret = GetGamepadButtonPressed();
    return INT2FIX(ret);
}

static VALUE erl_GetGamepadAxisCount(VALUE self, VALUE gamepad)
{
    int ret = GetGamepadAxisCount(FIX2INT(gamepad));
    return INT2FIX(ret);
}

static VALUE erl_GetGamepadAxisMovement(VALUE self, VALUE gamepad, VALUE axis)
{
    float ret = GetGamepadAxisMovement(FIX2INT(gamepad), FIX2INT(axis));
    return DBL2NUM(ret);
}

static VALUE erl_SetGamepadMappings(VALUE self, VALUE mappings)
{
    const char *map = StringValueCStr(mappings);
    int ret = SetGamepadMappings(map);
    return INT2FIX(ret);
}

static VALUE erl_SetGamepadVibration(VALUE self, VALUE gamepad, VALUE leftMotor, VALUE rightMotor, VALUE duration)
{
    SetGamepadVibration(FIX2INT(gamepad),
                        (float)NUM2DBL(leftMotor),
                        (float)NUM2DBL(rightMotor),
                        (float)NUM2DBL(duration));
    return Qnil;
}

/****************
 * input: mouse *
 ****************/

static VALUE erl_IsMouseButtonPressed(VALUE self, VALUE button)
{
    if (IsMouseButtonPressed(FIX2INT(button))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsMouseButtonPressedInt(VALUE self, VALUE button)
{
    if (IsMouseButtonPressed(FIX2INT(button))) {
        return INT2FIX(1);
    } else {
        return INT2FIX(0);
    }
}

static VALUE erl_IsMouseButtonDown(VALUE self, VALUE button)
{
    if (IsMouseButtonDown(FIX2INT(button))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsMouseButtonDownInt(VALUE self, VALUE button)
{
    if (IsMouseButtonDown(FIX2INT(button))) {
        return INT2FIX(1);
    } else {
        return INT2FIX(0);
    }
}

static VALUE erl_IsMouseButtonReleased(VALUE self, VALUE button)
{
    if (IsMouseButtonReleased(FIX2INT(button))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsMouseButtonReleasedInt(VALUE self, VALUE button)
{
    if (IsMouseButtonReleased(FIX2INT(button))) {
        return INT2FIX(1);
    } else {
        return INT2FIX(0);
    }
}

static VALUE erl_IsMouseButtonUp(VALUE self, VALUE button)
{
    if (IsMouseButtonUp(FIX2INT(button))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_IsMouseButtonUpInt(VALUE self, VALUE button)
{
    if (IsMouseButtonUp(FIX2INT(button))) {
        return INT2FIX(1);
    } else {
        return INT2FIX(0);
    }
}

static VALUE erl_GetMouseX(VALUE self)
{
    int x = GetMouseX();
    return INT2FIX(x);
}

static VALUE erl_GetMouseY(VALUE self)
{
    int y = GetMouseY();
    return INT2FIX(y);
}

static VALUE erl_GetMousePosition(VALUE self)
{
    Vector2 position = GetMousePosition();
    return Vector22VALUE(position);
}

static VALUE erl_GetMouseDelta(VALUE self)
{
    Vector2 delta = GetMouseDelta();
    return Vector22VALUE(delta);
}

static VALUE erl_SetMousePosition(VALUE self, VALUE x, VALUE y)
{
    SetMousePosition(FIX2INT(x), FIX2INT(y));
    return Qnil;
}

static VALUE erl_SetMouseOffset(VALUE self, VALUE offsetX, VALUE offsetY)
{
    SetMouseOffset(FIX2INT(offsetX), FIX2INT(offsetY));
    return Qnil;
}

static VALUE erl_SetMouseScale(VALUE self, VALUE scaleX, VALUE scaleY)
{
    SetMouseScale(FIX2INT(scaleX), FIX2INT(scaleY));
    return Qnil;
}

static VALUE erl_GetMouseWheelMove(VALUE self)
{
    float ret = GetMouseWheelMove();
    return DBL2NUM((double)ret);
}

static VALUE erl_GetMouseWheelMoveV(VALUE self)
{
    Vector2 ret = GetMouseWheelMoveV();
    return Vector22VALUE(ret);
}

static VALUE erl_SetMouseCursor(VALUE self, VALUE cursor)
{
    SetMouseCursor(FIX2INT(cursor));
    return Qnil;
}

/****************
 * input: touch *
 ****************/

static VALUE erl_GetTouchX(VALUE self)
{
    int ret = GetTouchX();
    return INT2FIX(ret);
}

static VALUE erl_GetTouchY(VALUE self)
{
    int ret = GetTouchY();
    return INT2FIX(ret);
}

static VALUE erl_GetTouchPosition(VALUE self, VALUE index)
{
    Vector2 ret = GetTouchPosition(FIX2INT(index));
    return Vector22VALUE(ret);
}

static VALUE erl_GetTouchPointId(VALUE self, VALUE index)
{
    int ret = GetTouchPointId(FIX2INT(index));
    return INT2FIX(ret);
}

static VALUE erl_GetTouchPointCount(VALUE self)
{
    int ret = GetTouchPointCount();
    return INT2FIX(ret);
}

/************
 * gestures *
 ************/

static VALUE erl_SetGesturesEnabled(VALUE self, VALUE flags)
{
    SetGesturesEnabled(NUM2UINT(flags));
    return Qnil;
}

static VALUE erl_IsGestureDetected(VALUE self, VALUE gesture)
{
    if (IsGestureDetected(NUM2UINT(gesture))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_GetGestureDetected(VALUE self)
{
    int ret = GetGestureDetected();
    return INT2FIX(ret);
}

static VALUE erl_GetGestureHoldDuration(VALUE self)
{
    float ret = GetGestureHoldDuration();
    return DBL2NUM((double)ret);
}

static VALUE erl_GetGestureDragVector(VALUE self)
{
    Vector2 ret = GetGestureDragVector();
    return Vector22VALUE(ret);
}

static VALUE erl_GetGestureDragAngle(VALUE self)
{
    float ret = GetGestureDragAngle();
    return DBL2NUM((double)ret);
}

static VALUE erl_GetGesturePinchVector(VALUE self)
{
    Vector2 ret = GetGesturePinchVector();
    return Vector22VALUE(ret);
}

static VALUE erl_GetGesturePinchAngle(VALUE self)
{
    float ret = GetGesturePinchAngle();
    return DBL2NUM((double)ret);
}

/**********
 * camera *
 **********/

static VALUE erl_UpdateCamera(VALUE self, VALUE camera, VALUE mode)
{
    Camera3D *c = VALUE2Camera3D(camera);
    UpdateCamera(c, FIX2INT(mode));
    return Qnil;
}

static VALUE erl_UpdateCameraPro(VALUE self, VALUE camera, VALUE movement, VALUE rotation, VALUE zoom)
{
    Camera3D *c = VALUE2Camera3D(camera);
    Vector3 *vmovement = VALUE2Vector3(movement);
    Vector3 *vrotation = VALUE2Vector3(rotation);
    UpdateCameraPro(c, *vmovement, *vrotation, NUM2DBL(zoom));
    return Qnil;
}

/**********/

void Init_easy_raylib_module_core(void)
{
    /* window */
    W(InitWindow, 3);
    W(CloseWindow, 0);
    W(WindowShouldClose, 0);
    W(IsWindowReady, 0);
    W(IsWindowFullscreen, 0);
    W(IsWindowHidden, 0);
    W(IsWindowMinimized, 0);
    W(IsWindowMaximized, 0);
    W(IsWindowFocused, 0);
    W(IsWindowResized, 0);
    W(IsWindowState, 1);
    W(SetWindowState, 1);
    W(ClearWindowState, 1);
    W(ToggleFullscreen, 0);
    W(ToggleBorderlessWindowed, 0);
    W(MaximizeWindow, 0);
    W(MinimizeWindow, 0);
    W(RestoreWindow, 0);
    W(SetWindowIcon, 1);
    W(SetWindowIcons, 1);
    W(SetWindowTitle, 1);
    W(SetWindowPosition, 2);
    W(SetWindowMonitor, 1);
    W(SetWindowMinSize, 2);
    W(SetWindowMaxSize, 2);
    W(SetWindowSize, 2);
    W(SetWindowOpacity, 1);
    W(SetWindowFocused, 0);
    // GetWindowHandle - is this usable in a ruby environment?
    W(GetScreenWidth, 0);
    W(GetScreenHeight, 0);
    W(GetRenderWidth, 0);
    W(GetRenderHeight, 0);
    W(GetMonitorCount, 0);
    W(GetCurrentMonitor, 0);
    W(GetMonitorPosition, 1);
    W(GetMonitorWidth, 1);
    W(GetMonitorHeight, 1);
    W(GetMonitorPhysicalWidth, 1);
    W(GetMonitorPhysicalHeight, 1);
    W(GetMonitorRefreshRate, 1);
    W(GetWindowPosition, 0);
    W(GetWindowScaleDPI, 0);
    W(GetMonitorName, 1);
    W(SetClipboardText, 1);
    W(GetClipboardText, 0);
    W(GetClipboardImage, 0);
    W(EnableEventWaiting, 0);
    W(DisableEventWaiting, 0);

    /* cursor */
    W(ShowCursor, 0);
    W(HideCursor, 0);
    W(IsCursorHidden, 0);
    W(EnableCursor, 0);
    W(DisableCursor, 0);
    W(IsCursorOnScreen, 0);

    /* drawing */
    W(ClearBackground, 1);
    W(BeginDrawing, 0);
    W(EndDrawing, 0);
    W(BeginMode2D, 1);
    W(EndMode2D, 0);
    W(BeginMode3D, 1);
    W(EndMode3D, 0);
    W(BeginTextureMode, 1);
    W(EndTextureMode, 0);
    W(BeginShaderMode, 1);
    W(EndShaderMode, 0);
    W(BeginBlendMode, 1);
    W(EndBlendMode, 0);
    W(BeginScissorMode, 4);
    W(EndScissorMode, 0);
    W(BeginVrStereoMode, 1);
    W(EndVrStereoMode, 0);

    /* VR stereo */
    W(LoadVrStereoConfig, 1);
    W(UnloadVrStereoConfig, 1);

    /* shader */
    W(LoadShader, 2);
    W(LoadShaderFromMemory, 2);
    W(IsShaderValid, 1);
    W(GetShaderLocation, 2);
    W(GetShaderLocationAttrib, 2);
    W(SetShaderValue, 4);
    W(SetShaderValueV, 5);
    W(SetShaderValueMatrix, 3);
    W(SetShaderValueTexture, 3);
    W(UnloadShader, 1);

    /* screen-space */
    W(GetScreenToWorldRay, 2);
    rb_define_alias(mRaylib, "GetMouseRay", "GetScreenToWorldRay");
    W(GetScreenToWorldRayEx, 4);
    W(GetWorldToScreen, 2);
    W(GetWorldToScreenEx, 4);
    W(GetWorldToScreen2D, 2);
    W(GetScreenToWorld2D, 2);
    W(GetCameraMatrix, 1);
    W(GetCameraMatrix2D, 1);

    /* timing */
    W(SetTargetFPS, 1);
    W(GetFrameTime, 0);
    W(GetTime, 0);
    W(GetFPS, 0);

    /* custom frame control */

    W(SwapScreenBuffer, 0);
    W(PollInputEvents, 0);
    W(WaitTime, 1);

    /* random value generation */
    W(SetRandomSeed, 1);
    W(GetRandomValue, 2);
    W(LoadRandomSequence, 3);
    W(UnloadRandomSequence, 1);

    /* misc */
    W(TakeScreenshot, 1);
    W(SetConfigFlags, 1);
    W(OpenURL, 1);

    /* logging */
    W(SetTraceLogLevel, 1);
    W(TraceLog, -1);
    W(SetTraceLogCallback, -1);

    /* memory management (note: not needed) */
    //MemAlloc
    //MemRealloc
    //MemFree

    /* file system management */
    W(LoadFileData, 2);      // use File.read
    W(UnloadFileData, 1);
    W(SaveFileData, 3);
    W(LoadFileText, 1);
    W(UnloadFileText, 1);
    W(SaveFileText, 2);
    W(ExportDataAsCode, 2);  // removed 'dataSize' arg because we can call RSTRING_LEN

    /* file access custom callbacks */
    W(SetLoadFileDataCallback, -1);
    W(SetSaveFileDataCallback, -1);
    W(SetLoadFileTextCallback, -1);
    W(SetSaveFileTextCallback, -1);

    /* file access */
    W(FileRename, 2);
    W(FileRemove, 1);
    W(FileCopy, 2);
    W(FileMove, 2);
    W(FileTextReplace, 3);
    W(FileTextFindIndex, 2);
    W(FileExists, 1);
    W(DirectoryExists, 1);
    W(IsFileExtension, 2);
    W(IsFileHidden, 1);
    W(GetFileLength, 1);
    W(GetFileModTime, 1);
    W(GetFileExtension, 1);
    W(GetFileName, 1);
    W(GetFileNameWithoutExt, 1);
    W(GetDirectoryPath, 1);
    W(GetPrevDirectoryPath, 1);
    W(GetWorkingDirectory, 0);
    W(GetApplicationDirectory, 0);
    W(MakeDirectory, 1);
    W(ChangeDirectory, 1);
    W(IsPathFile, 1);
    W(IsPathDirectory, 1);
    W(IsPathAbsolute, 1);
    W(IsFileNameValid, 1);
    W(LoadDirectoryFiles, 1);
    W(LoadDirectoryFilesEx, 3);
    W(UnloadDirectoryFiles, 1);
    W(IsFileDropped, 0);
    W(LoadDroppedFiles, 0);
    W(UnloadDroppedFiles, 1);
    W(GetDirectoryFileCount, 1);
    W(GetDirectoryFileCountEx, 3);

    /* compression/encoding */
    W(CompressData, 3);
    W(DecompressData, 3);
    W(EncodeDataBase64, 3);
    W(DecodeDataBase64, 2);
    W(ComputeCRC32, 2);
    W(ComputeMD5, 2);
    W(ComputeSHA1, 2);
    W(ComputeSHA256, 2);

    /* automation events */
    W(LoadAutomationEventList, 1);
    W(UnloadAutomationEventList, 1);
    W(ExportAutomationEventList, 2);
    W(SetAutomationEventList, 1);
    W(SetAutomationEventBaseFrame, 1);
    W(StartAutomationEventRecording, 0);
    W(StopAutomationEventRecording, 0);
    W(PlayAutomationEvent, 1);

    /* input: keyboard */
    W(IsKeyPressed, 1);
    W(IsKeyPressedRepeat, 1);
    W(IsKeyDown, 1);
    W(IsKeyReleased, 1);
    W(IsKeyUp, 1);
 
    W(IsKeyPressedInt, 1);
    W(IsKeyDownInt, 1);
    W(IsKeyReleasedInt, 1);
    W(IsKeyUpInt, 1);
    W(IsKeyPressedRepeat, 1);

    W(GetKeyPressed, 0);
    W(GetCharPressed, 0);
    W(GetKeyName, 1);
    W(SetExitKey, 1);

    /* input: gamepads */
    W(IsGamepadAvailable, 1);
    W(GetGamepadName, 1);
    W(IsGamepadButtonPressed, 2);
    W(IsGamepadButtonDown, 2);
    W(IsGamepadButtonReleased, 2);
    W(IsGamepadButtonUp, 2);
    W(GetGamepadButtonPressed, 0);
    W(GetGamepadAxisCount, 1);
    W(GetGamepadAxisMovement, 2);
    W(SetGamepadMappings, 1);
    W(SetGamepadVibration, 4);

    /* input: mouse */
    W(IsMouseButtonPressed, 1);
    W(IsMouseButtonDown, 1);
    W(IsMouseButtonReleased, 1);
    W(IsMouseButtonUp, 1);
    W(IsMouseButtonPressedInt, 1);
    W(IsMouseButtonDownInt, 1);
    W(IsMouseButtonReleasedInt, 1);
    W(IsMouseButtonUpInt, 1);
    W(GetMouseX, 0);
    W(GetMouseY, 0);
    W(GetMousePosition, 0);
    W(GetMouseDelta, 0);
    W(SetMousePosition, 2);
    W(SetMouseOffset, 2);
    W(SetMouseScale, 2);
    W(GetMouseWheelMove, 0);
    W(GetMouseWheelMoveV, 0);
    W(SetMouseCursor, 1);

    /* input: touch */
    W(GetTouchX, 0);
    W(GetTouchY, 0);
    W(GetTouchPosition, 1);
    W(GetTouchPointId, 1);
    W(GetTouchPointCount, 0);

    /* gestures */
    W(SetGesturesEnabled, 1);
    W(IsGestureDetected, 1);
    W(GetGestureDetected, 0);
    W(GetGestureHoldDuration, 0);
    W(GetGestureDragVector, 0);
    W(GetGestureDragAngle, 0);
    W(GetGesturePinchVector, 0);
    W(GetGesturePinchAngle, 0);

    /* camera */
    W(UpdateCamera, 2);
    W(UpdateCameraPro, 4);
}
