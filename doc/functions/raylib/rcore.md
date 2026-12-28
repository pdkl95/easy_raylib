# raylib Functions

## rcore

### `InitWindow`

<div class="lang_hdr">

```ruby
Raylib.InitWindow(width, height, title)
```

```c
void InitWindow(int width, int height, const char * title);
```

</div>



Initialize window and OpenGL context


### `CloseWindow`

<div class="lang_hdr">

```ruby
Raylib.CloseWindow()
```

```c
void CloseWindow();
```

</div>



Close window and unload OpenGL context


### `WindowShouldClose`

<div class="lang_hdr">

```ruby
Raylib.WindowShouldClose()
```

```c
bool WindowShouldClose();
```

</div>



Check if application should close (KEY_ESCAPE pressed or windows close icon clicked)


### `IsWindowReady`

<div class="lang_hdr">

```ruby
Raylib.IsWindowReady()
```

```c
bool IsWindowReady();
```

</div>



Check if window has been initialized successfully


### `IsWindowFullscreen`

<div class="lang_hdr">

```ruby
Raylib.IsWindowFullscreen()
```

```c
bool IsWindowFullscreen();
```

</div>



Check if window is currently fullscreen


### `IsWindowHidden`

<div class="lang_hdr">

```ruby
Raylib.IsWindowHidden()
```

```c
bool IsWindowHidden();
```

</div>



Check if window is currently hidden


### `IsWindowMinimized`

<div class="lang_hdr">

```ruby
Raylib.IsWindowMinimized()
```

```c
bool IsWindowMinimized();
```

</div>



Check if window is currently minimized


### `IsWindowMaximized`

<div class="lang_hdr">

```ruby
Raylib.IsWindowMaximized()
```

```c
bool IsWindowMaximized();
```

</div>



Check if window is currently maximized


### `IsWindowFocused`

<div class="lang_hdr">

```ruby
Raylib.IsWindowFocused()
```

```c
bool IsWindowFocused();
```

</div>



Check if window is currently focused


### `IsWindowResized`

<div class="lang_hdr">

```ruby
Raylib.IsWindowResized()
```

```c
bool IsWindowResized();
```

</div>



Check if window has been resized last frame


### `IsWindowState`

<div class="lang_hdr">

```ruby
Raylib.IsWindowState(flag)
```

```c
bool IsWindowState(unsigned int flag);
```

</div>



Check if one specific window flag is enabled


### `SetWindowState`

<div class="lang_hdr">

```ruby
Raylib.SetWindowState(flags)
```

```c
void SetWindowState(unsigned int flags);
```

</div>



Set window configuration state using flags


### `ClearWindowState`

<div class="lang_hdr">

```ruby
Raylib.ClearWindowState(flags)
```

```c
void ClearWindowState(unsigned int flags);
```

</div>



Clear window configuration state flags


### `ToggleFullscreen`

<div class="lang_hdr">

```ruby
Raylib.ToggleFullscreen()
```

```c
void ToggleFullscreen();
```

</div>



Toggle window state: fullscreen/windowed, resizes monitor to match window resolution


### `ToggleBorderlessWindowed`

<div class="lang_hdr">

```ruby
Raylib.ToggleBorderlessWindowed()
```

```c
void ToggleBorderlessWindowed();
```

</div>



Toggle window state: borderless windowed, resizes window to match monitor resolution


### `MaximizeWindow`

<div class="lang_hdr">

```ruby
Raylib.MaximizeWindow()
```

```c
void MaximizeWindow();
```

</div>



Set window state: maximized, if resizable


### `MinimizeWindow`

<div class="lang_hdr">

```ruby
Raylib.MinimizeWindow()
```

```c
void MinimizeWindow();
```

</div>



Set window state: minimized, if resizable


### `RestoreWindow`

<div class="lang_hdr">

```ruby
Raylib.RestoreWindow()
```

```c
void RestoreWindow();
```

</div>



Restore window from being minimized/maximized


### `SetWindowIcon`

<div class="lang_hdr">

```ruby
Raylib.SetWindowIcon(image)
```

```c
void SetWindowIcon(Image image);
```

</div>



Set icon for window (single image, RGBA 32bit)


### `SetWindowIcons`

<div class="lang_hdr">

```ruby
Raylib.SetWindowIcons(images, count)
```

```c
void SetWindowIcons(Image * images, int count);
```

</div>

- `images` should be a [CArray](/c_array.md)
- `images` will create a [CArray](/c_array.md) when given an Array

Set icon for window (multiple images, RGBA 32bit)


### `SetWindowTitle`

<div class="lang_hdr">

```ruby
Raylib.SetWindowTitle(title)
```

```c
void SetWindowTitle(const char * title);
```

</div>



Set title for window


### `SetWindowPosition`

<div class="lang_hdr">

```ruby
Raylib.SetWindowPosition(x, y)
```

```c
void SetWindowPosition(int x, int y);
```

</div>



Set window position on screen


### `SetWindowMonitor`

<div class="lang_hdr">

```ruby
Raylib.SetWindowMonitor(monitor)
```

```c
void SetWindowMonitor(int monitor);
```

</div>



Set monitor for the current window


### `SetWindowMinSize`

<div class="lang_hdr">

```ruby
Raylib.SetWindowMinSize(width, height)
```

```c
void SetWindowMinSize(int width, int height);
```

</div>



Set window minimum dimensions (for FLAG_WINDOW_RESIZABLE)


### `SetWindowMaxSize`

<div class="lang_hdr">

```ruby
Raylib.SetWindowMaxSize(width, height)
```

```c
void SetWindowMaxSize(int width, int height);
```

</div>



Set window maximum dimensions (for FLAG_WINDOW_RESIZABLE)


### `SetWindowSize`

<div class="lang_hdr">

```ruby
Raylib.SetWindowSize(width, height)
```

```c
void SetWindowSize(int width, int height);
```

</div>



Set window dimensions


### `SetWindowOpacity`

<div class="lang_hdr">

```ruby
Raylib.SetWindowOpacity(opacity)
```

```c
void SetWindowOpacity(float opacity);
```

</div>



Set window opacity [0.0f..1.0f]


### `SetWindowFocused`

<div class="lang_hdr">

```ruby
Raylib.SetWindowFocused()
```

```c
void SetWindowFocused();
```

</div>



Set window focused


### `GetScreenWidth`

<div class="lang_hdr">

```ruby
Raylib.GetScreenWidth()
```

```c
int GetScreenWidth();
```

</div>



Get current screen width


### `GetScreenHeight`

<div class="lang_hdr">

```ruby
Raylib.GetScreenHeight()
```

```c
int GetScreenHeight();
```

</div>



Get current screen height


### `GetRenderWidth`

<div class="lang_hdr">

```ruby
Raylib.GetRenderWidth()
```

```c
int GetRenderWidth();
```

</div>



Get current render width (it considers HiDPI)


### `GetRenderHeight`

<div class="lang_hdr">

```ruby
Raylib.GetRenderHeight()
```

```c
int GetRenderHeight();
```

</div>



Get current render height (it considers HiDPI)


### `GetMonitorCount`

<div class="lang_hdr">

```ruby
Raylib.GetMonitorCount()
```

```c
int GetMonitorCount();
```

</div>



Get number of connected monitors


### `GetCurrentMonitor`

<div class="lang_hdr">

```ruby
Raylib.GetCurrentMonitor()
```

```c
int GetCurrentMonitor();
```

</div>



Get current monitor where window is placed


### `GetMonitorPosition`

<div class="lang_hdr">

```ruby
Raylib.GetMonitorPosition(monitor)
```

```c
Vector2 GetMonitorPosition(int monitor);
```

</div>



Get specified monitor position


### `GetMonitorWidth`

<div class="lang_hdr">

```ruby
Raylib.GetMonitorWidth(monitor)
```

```c
int GetMonitorWidth(int monitor);
```

</div>



Get specified monitor width (current video mode used by monitor)


### `GetMonitorHeight`

<div class="lang_hdr">

```ruby
Raylib.GetMonitorHeight(monitor)
```

```c
int GetMonitorHeight(int monitor);
```

</div>



Get specified monitor height (current video mode used by monitor)


### `GetMonitorPhysicalWidth`

<div class="lang_hdr">

```ruby
Raylib.GetMonitorPhysicalWidth(monitor)
```

```c
int GetMonitorPhysicalWidth(int monitor);
```

</div>



Get specified monitor physical width in millimetres


### `GetMonitorPhysicalHeight`

<div class="lang_hdr">

```ruby
Raylib.GetMonitorPhysicalHeight(monitor)
```

```c
int GetMonitorPhysicalHeight(int monitor);
```

</div>



Get specified monitor physical height in millimetres


### `GetMonitorRefreshRate`

<div class="lang_hdr">

```ruby
Raylib.GetMonitorRefreshRate(monitor)
```

```c
int GetMonitorRefreshRate(int monitor);
```

</div>



Get specified monitor refresh rate


### `GetWindowPosition`

<div class="lang_hdr">

```ruby
Raylib.GetWindowPosition()
```

```c
Vector2 GetWindowPosition();
```

</div>



Get window position XY on monitor


### `GetWindowScaleDPI`

<div class="lang_hdr">

```ruby
Raylib.GetWindowScaleDPI()
```

```c
Vector2 GetWindowScaleDPI();
```

</div>



Get window scale DPI factor


### `GetMonitorName`

<div class="lang_hdr">

```ruby
Raylib.GetMonitorName(monitor)
```

```c
const char * GetMonitorName(int monitor);
```

</div>



Get the human-readable, UTF-8 encoded name of the specified monitor


### `SetClipboardText`

<div class="lang_hdr">

```ruby
Raylib.SetClipboardText(text)
```

```c
void SetClipboardText(const char * text);
```

</div>



Set clipboard text content


### `GetClipboardText`

<div class="lang_hdr">

```ruby
Raylib.GetClipboardText()
```

```c
const char * GetClipboardText();
```

</div>



Get clipboard text content


### `GetClipboardImage`

<div class="lang_hdr">

```ruby
Raylib.GetClipboardImage()
```

```c
Image GetClipboardImage();
```

</div>



Get clipboard image content


### `EnableEventWaiting`

<div class="lang_hdr">

```ruby
Raylib.EnableEventWaiting()
```

```c
void EnableEventWaiting();
```

</div>



Enable waiting for events on EndDrawing(), no automatic event polling


### `DisableEventWaiting`

<div class="lang_hdr">

```ruby
Raylib.DisableEventWaiting()
```

```c
void DisableEventWaiting();
```

</div>



Disable waiting for events on EndDrawing(), automatic events polling


### `ShowCursor`

<div class="lang_hdr">

```ruby
Raylib.ShowCursor()
```

```c
void ShowCursor();
```

</div>



Show cursor


### `HideCursor`

<div class="lang_hdr">

```ruby
Raylib.HideCursor()
```

```c
void HideCursor();
```

</div>



Hide cursor


### `IsCursorHidden`

<div class="lang_hdr">

```ruby
Raylib.IsCursorHidden()
```

```c
bool IsCursorHidden();
```

</div>



Check if cursor is not visible


### `EnableCursor`

<div class="lang_hdr">

```ruby
Raylib.EnableCursor()
```

```c
void EnableCursor();
```

</div>



Enable cursor (unlock cursor)


### `DisableCursor`

<div class="lang_hdr">

```ruby
Raylib.DisableCursor()
```

```c
void DisableCursor();
```

</div>



Disable cursor (lock cursor)


### `IsCursorOnScreen`

<div class="lang_hdr">

```ruby
Raylib.IsCursorOnScreen()
```

```c
bool IsCursorOnScreen();
```

</div>



Check if cursor is on the screen


### `ClearBackground`

<div class="lang_hdr">

```ruby
Raylib.ClearBackground(color)
```

```c
void ClearBackground(Color color);
```

</div>



Clear background (framebuffer) to color


### `BeginDrawing`

<div class="lang_hdr">

```ruby
Raylib.BeginDrawing()
```

```c
void BeginDrawing();
```

</div>



Begin canvas (framebuffer) drawing


### `EndDrawing`

<div class="lang_hdr">

```ruby
Raylib.EndDrawing()
```

```c
void EndDrawing();
```

</div>



End canvas (framebuffer) drawing and swap buffers (double buffering)


### `BeginMode2D`

<div class="lang_hdr">

```ruby
Raylib.BeginMode2D(camera)
```

```c
void BeginMode2D(Camera2D camera);
```

</div>



Begin 2D mode with custom camera (2D)


### `EndMode2D`

<div class="lang_hdr">

```ruby
Raylib.EndMode2D()
```

```c
void EndMode2D();
```

</div>



End 2D mode with custom camera


### `BeginMode3D`

<div class="lang_hdr">

```ruby
Raylib.BeginMode3D(camera)
```

```c
void BeginMode3D(Camera3D camera);
```

</div>



Begin 3D mode with custom camera (3D)


### `EndMode3D`

<div class="lang_hdr">

```ruby
Raylib.EndMode3D()
```

```c
void EndMode3D();
```

</div>



End 3D mode and returns to default 2D orthographic mode


### `BeginTextureMode`

<div class="lang_hdr">

```ruby
Raylib.BeginTextureMode(target)
```

```c
void BeginTextureMode(RenderTexture2D target);
```

</div>



Begin drawing to render texture


### `EndTextureMode`

<div class="lang_hdr">

```ruby
Raylib.EndTextureMode()
```

```c
void EndTextureMode();
```

</div>



End drawing to render texture


### `BeginShaderMode`

<div class="lang_hdr">

```ruby
Raylib.BeginShaderMode(shader)
```

```c
void BeginShaderMode(Shader shader);
```

</div>



Begin custom shader drawing


### `EndShaderMode`

<div class="lang_hdr">

```ruby
Raylib.EndShaderMode()
```

```c
void EndShaderMode();
```

</div>



End custom shader drawing (use default shader)


### `BeginBlendMode`

<div class="lang_hdr">

```ruby
Raylib.BeginBlendMode(mode)
```

```c
void BeginBlendMode(int mode);
```

</div>



Begin blending mode (alpha, additive, multiplied, subtract, custom)


### `EndBlendMode`

<div class="lang_hdr">

```ruby
Raylib.EndBlendMode()
```

```c
void EndBlendMode();
```

</div>



End blending mode (reset to default: alpha blending)


### `BeginScissorMode`

<div class="lang_hdr">

```ruby
Raylib.BeginScissorMode(x, y, width, height)
```

```c
void BeginScissorMode(int x, int y, int width, int height);
```

</div>



Begin scissor mode (define screen area for following drawing)


### `EndScissorMode`

<div class="lang_hdr">

```ruby
Raylib.EndScissorMode()
```

```c
void EndScissorMode();
```

</div>



End scissor mode


### `BeginVrStereoMode`

<div class="lang_hdr">

```ruby
Raylib.BeginVrStereoMode(config)
```

```c
void BeginVrStereoMode(VrStereoConfig config);
```

</div>



Begin stereo rendering (requires VR simulator)


### `EndVrStereoMode`

<div class="lang_hdr">

```ruby
Raylib.EndVrStereoMode()
```

```c
void EndVrStereoMode();
```

</div>



End stereo rendering (requires VR simulator)


### `LoadVrStereoConfig`

<div class="lang_hdr">

```ruby
Raylib.LoadVrStereoConfig(device)
```

```c
VrStereoConfig LoadVrStereoConfig(VrDeviceInfo device);
```

</div>



Load VR stereo config for VR simulator device parameters


### `UnloadVrStereoConfig`

<div class="lang_hdr">

```ruby
Raylib.UnloadVrStereoConfig(config)
```

```c
void UnloadVrStereoConfig(VrStereoConfig config);
```

</div>



Unload VR stereo config


### `LoadShader`

<div class="lang_hdr">

```ruby
Raylib.LoadShader(vsFileName, fsFileName)
```

```c
Shader LoadShader(const char * vsFileName, const char * fsFileName);
```

</div>



Load shader from files and bind default locations


### `LoadShaderFromMemory`

<div class="lang_hdr">

```ruby
Raylib.LoadShaderFromMemory(vsCode, fsCode)
```

```c
Shader LoadShaderFromMemory(const char * vsCode, const char * fsCode);
```

</div>



Load shader from code strings and bind default locations


### `IsShaderValid`

<div class="lang_hdr">

```ruby
Raylib.IsShaderValid(shader)
```

```c
bool IsShaderValid(Shader shader);
```

</div>



Check if shader is valid (loaded on GPU)


### `GetShaderLocation`

<div class="lang_hdr">

```ruby
Raylib.GetShaderLocation(shader, uniformName)
```

```c
int GetShaderLocation(Shader shader, const char * uniformName);
```

</div>



Get shader uniform location


### `GetShaderLocationAttrib`

<div class="lang_hdr">

```ruby
Raylib.GetShaderLocationAttrib(shader, attribName)
```

```c
int GetShaderLocationAttrib(Shader shader, const char * attribName);
```

</div>



Get shader attribute location


### `SetShaderValue`

<div class="lang_hdr">

```ruby
Raylib.SetShaderValue(shader, locIndex, value, uniformType)
```

```c
void SetShaderValue(Shader shader, int locIndex, const void * value, int uniformType);
```

</div>



Set shader uniform value


### `SetShaderValueV`

<div class="lang_hdr">

```ruby
Raylib.SetShaderValueV(shader, locIndex, value, uniformType, count)
```

```c
void SetShaderValueV(Shader shader, int locIndex, const void * value, int uniformType, int count);
```

</div>

- `value` should be a [CArray](/c_array.md)
- `value` will create a [CArray](/c_array.md) when given an Array

Set shader uniform value vector


### `SetShaderValueMatrix`

<div class="lang_hdr">

```ruby
Raylib.SetShaderValueMatrix(shader, locIndex, mat)
```

```c
void SetShaderValueMatrix(Shader shader, int locIndex, Matrix mat);
```

</div>



Set shader uniform value (matrix 4x4)


### `SetShaderValueTexture`

<div class="lang_hdr">

```ruby
Raylib.SetShaderValueTexture(shader, locIndex, texture)
```

```c
void SetShaderValueTexture(Shader shader, int locIndex, Texture2D texture);
```

</div>



Set shader uniform value and bind the texture (sampler2d)


### `UnloadShader`

<div class="lang_hdr">

```ruby
Raylib.UnloadShader(shader)
```

```c
void UnloadShader(Shader shader);
```

</div>



Unload shader from GPU memory (VRAM)


### `GetScreenToWorldRay`

<div class="lang_hdr">

```ruby
Raylib.GetScreenToWorldRay(position, camera)
```

```c
Ray GetScreenToWorldRay(Vector2 position, Camera camera);
```

</div>



Get a ray trace from screen position (i.e mouse)


### `GetScreenToWorldRayEx`

<div class="lang_hdr">

```ruby
Raylib.GetScreenToWorldRayEx(position, camera, width, height)
```

```c
Ray GetScreenToWorldRayEx(Vector2 position, Camera camera, int width, int height);
```

</div>



Get a ray trace from screen position (i.e mouse) in a viewport


### `GetWorldToScreen`

<div class="lang_hdr">

```ruby
Raylib.GetWorldToScreen(position, camera)
```

```c
Vector2 GetWorldToScreen(Vector3 position, Camera camera);
```

</div>



Get screen space position for a 3d world space position


### `GetWorldToScreenEx`

<div class="lang_hdr">

```ruby
Raylib.GetWorldToScreenEx(position, camera, width, height)
```

```c
Vector2 GetWorldToScreenEx(Vector3 position, Camera camera, int width, int height);
```

</div>



Get sized screen space position for a 3d world space position


### `GetWorldToScreen2D`

<div class="lang_hdr">

```ruby
Raylib.GetWorldToScreen2D(position, camera)
```

```c
Vector2 GetWorldToScreen2D(Vector2 position, Camera2D camera);
```

</div>



Get screen space position for a 2d camera world space position


### `GetScreenToWorld2D`

<div class="lang_hdr">

```ruby
Raylib.GetScreenToWorld2D(position, camera)
```

```c
Vector2 GetScreenToWorld2D(Vector2 position, Camera2D camera);
```

</div>



Get world space position for a 2d camera screen space position


### `GetCameraMatrix`

<div class="lang_hdr">

```ruby
Raylib.GetCameraMatrix(camera)
```

```c
Matrix GetCameraMatrix(Camera camera);
```

</div>



Get camera transform matrix (view matrix)


### `GetCameraMatrix2D`

<div class="lang_hdr">

```ruby
Raylib.GetCameraMatrix2D(camera)
```

```c
Matrix GetCameraMatrix2D(Camera2D camera);
```

</div>



Get camera 2d transform matrix


### `SetTargetFPS`

<div class="lang_hdr">

```ruby
Raylib.SetTargetFPS(fps)
```

```c
void SetTargetFPS(int fps);
```

</div>



Set target FPS (maximum)


### `GetFrameTime`

<div class="lang_hdr">

```ruby
Raylib.GetFrameTime()
```

```c
float GetFrameTime();
```

</div>



Get time in seconds for last frame drawn (delta time)


### `GetTime`

<div class="lang_hdr">

```ruby
Raylib.GetTime()
```

```c
double GetTime();
```

</div>



Get elapsed time in seconds since InitWindow()


### `GetFPS`

<div class="lang_hdr">

```ruby
Raylib.GetFPS()
```

```c
int GetFPS();
```

</div>



Get current FPS


### `SwapScreenBuffer`

<div class="lang_hdr">

```ruby
Raylib.SwapScreenBuffer()
```

```c
void SwapScreenBuffer();
```

</div>



Swap back buffer with front buffer (screen drawing)


### `PollInputEvents`

<div class="lang_hdr">

```ruby
Raylib.PollInputEvents()
```

```c
void PollInputEvents();
```

</div>



Register all input events


### `WaitTime`

<div class="lang_hdr">

```ruby
Raylib.WaitTime(seconds)
```

```c
void WaitTime(double seconds);
```

</div>



Wait for some time (halt program execution)


### `SetRandomSeed`

<div class="lang_hdr">

```ruby
Raylib.SetRandomSeed(seed)
```

```c
void SetRandomSeed(unsigned int seed);
```

</div>



Set the seed for the random number generator


### `GetRandomValue`

<div class="lang_hdr">

```ruby
Raylib.GetRandomValue(min, max)
```

```c
int GetRandomValue(int min, int max);
```

</div>



Get a random value between min and max (both included)


### `LoadRandomSequence`

<div class="lang_hdr">

```ruby
Raylib.LoadRandomSequence(count, min, max)
```

```c
int * LoadRandomSequence(unsigned int count, int min, int max);
```

</div>



Load random values sequence, no values repeated


### `UnloadRandomSequence`

<div class="lang_hdr">

```ruby
Raylib.UnloadRandomSequence(sequence)
```

```c
void UnloadRandomSequence(int * sequence);
```

</div>



Unload random values sequence


### `TakeScreenshot`

<div class="lang_hdr">

```ruby
Raylib.TakeScreenshot(fileName)
```

```c
void TakeScreenshot(const char * fileName);
```

</div>



Takes a screenshot of current screen (filename extension defines format)


### `SetConfigFlags`

<div class="lang_hdr">

```ruby
Raylib.SetConfigFlags(flags)
```

```c
void SetConfigFlags(unsigned int flags);
```

</div>



Set init configuration flags (view FLAGS)


### `OpenURL`

<div class="lang_hdr">

```ruby
Raylib.OpenURL(url)
```

```c
void OpenURL(const char * url);
```

</div>



Open URL with default system browser (if available)


### `SetTraceLogLevel`

<div class="lang_hdr">

```ruby
Raylib.SetTraceLogLevel(logLevel)
```

```c
void SetTraceLogLevel(int logLevel);
```

</div>



Set the current threshold (minimum) log level


### `LoadFileData`

<div class="lang_hdr">

```ruby
Raylib.LoadFileData(fileName, dataSize)
```

```c
unsigned char * LoadFileData(const char * fileName, int * dataSize);
```

</div>

- `dataSize` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Load file data as byte array (read)


### `UnloadFileData`

<div class="lang_hdr">

```ruby
Raylib.UnloadFileData(data)
```

```c
void UnloadFileData(unsigned char * data);
```

</div>



Unload file data allocated by LoadFileData()


### `SaveFileData`

<div class="lang_hdr">

```ruby
Raylib.SaveFileData(fileName, data, dataSize)
```

```c
bool SaveFileData(const char * fileName, const void * data, int dataSize);
```

</div>



Save data to file from byte array (write), returns true on success


### `LoadFileText`

<div class="lang_hdr">

```ruby
Raylib.LoadFileText(fileName)
```

```c
char * LoadFileText(const char * fileName);
```

</div>



Load text data from file (read), returns a '\0' terminated string


### `UnloadFileText`

<div class="lang_hdr">

```ruby
Raylib.UnloadFileText(text)
```

```c
void UnloadFileText(char * text);
```

</div>



Unload file text data allocated by LoadFileText()


### `SaveFileText`

<div class="lang_hdr">

```ruby
Raylib.SaveFileText(fileName, text)
```

```c
bool SaveFileText(const char * fileName, const char * text);
```

</div>



Save text data to file (write), string must be '\0' terminated, returns true on success


### `ExportDataAsCode`

<div class="lang_hdr">

```ruby
Raylib.ExportDataAsCode(data, dataSize, fileName)
```

```c
bool ExportDataAsCode(const unsigned char * data, int dataSize, const char * fileName);
```

</div>



Export data to code (.h), returns true on success


### `FileRename`

<div class="lang_hdr">

```ruby
Raylib.FileRename(fileName, fileRename)
```

```c
int FileRename(const char * fileName, const char * fileRename);
```

</div>



Rename file (if exists), returns 0 on success


### `FileRemove`

<div class="lang_hdr">

```ruby
Raylib.FileRemove(fileName)
```

```c
int FileRemove(const char * fileName);
```

</div>



Remove file (if exists), returns 0 on success


### `FileCopy`

<div class="lang_hdr">

```ruby
Raylib.FileCopy(srcPath, dstPath)
```

```c
int FileCopy(const char * srcPath, const char * dstPath);
```

</div>



Copy file from one path to another, dstPath created if it doesn't exist, returns 0 on success


### `FileMove`

<div class="lang_hdr">

```ruby
Raylib.FileMove(srcPath, dstPath)
```

```c
int FileMove(const char * srcPath, const char * dstPath);
```

</div>



Move file from one directory to another, dstPath created if it doesn't exist, returns 0 on success


### `FileTextReplace`

<div class="lang_hdr">

```ruby
Raylib.FileTextReplace(fileName, search, replacement)
```

```c
int FileTextReplace(const char * fileName, const char * search, const char * replacement);
```

</div>



Replace text in an existing file, returns 0 on success


### `FileTextFindIndex`

<div class="lang_hdr">

```ruby
Raylib.FileTextFindIndex(fileName, search)
```

```c
int FileTextFindIndex(const char * fileName, const char * search);
```

</div>



Find text in existing file, returns -1 if index not found or index otherwise


### `FileExists`

<div class="lang_hdr">

```ruby
Raylib.FileExists(fileName)
```

```c
bool FileExists(const char * fileName);
```

</div>



Check if file exists


### `DirectoryExists`

<div class="lang_hdr">

```ruby
Raylib.DirectoryExists(dirPath)
```

```c
bool DirectoryExists(const char * dirPath);
```

</div>



Check if directory path exists


### `IsFileExtension`

<div class="lang_hdr">

```ruby
Raylib.IsFileExtension(fileName, ext)
```

```c
bool IsFileExtension(const char * fileName, const char * ext);
```

</div>



Check file extension (recommended include point: .png, .wav)


### `IsFileHidden`

<div class="lang_hdr">

```ruby
Raylib.IsFileHidden(filePath)
```

```c
bool IsFileHidden(const char * filePath);
```

</div>



Check if file path (file or directory) is hidden by OS


### `GetFileLength`

<div class="lang_hdr">

```ruby
Raylib.GetFileLength(fileName)
```

```c
int GetFileLength(const char * fileName);
```

</div>



Get file length in bytes (NOTE: GetFileSize() conflicts with windows.h)


### `GetFileModTime`

<div class="lang_hdr">

```ruby
Raylib.GetFileModTime(fileName)
```

```c
long GetFileModTime(const char * fileName);
```

</div>



Get file modification time (last write time)


### `GetFileExtension`

<div class="lang_hdr">

```ruby
Raylib.GetFileExtension(fileName)
```

```c
const char * GetFileExtension(const char * fileName);
```

</div>



Get pointer to extension for a filename string (includes dot: '.png')


### `GetFileName`

<div class="lang_hdr">

```ruby
Raylib.GetFileName(filePath)
```

```c
const char * GetFileName(const char * filePath);
```

</div>



Get pointer to filename for a path string


### `GetFileNameWithoutExt`

<div class="lang_hdr">

```ruby
Raylib.GetFileNameWithoutExt(filePath)
```

```c
const char * GetFileNameWithoutExt(const char * filePath);
```

</div>



Get filename string without extension (uses static string)


### `GetDirectoryPath`

<div class="lang_hdr">

```ruby
Raylib.GetDirectoryPath(filePath)
```

```c
const char * GetDirectoryPath(const char * filePath);
```

</div>



Get full path for a provided fileName with path (uses static string)


### `GetPrevDirectoryPath`

<div class="lang_hdr">

```ruby
Raylib.GetPrevDirectoryPath(dirPath)
```

```c
const char * GetPrevDirectoryPath(const char * dirPath);
```

</div>



Get previous directory path for a provided path (uses static string)


### `GetWorkingDirectory`

<div class="lang_hdr">

```ruby
Raylib.GetWorkingDirectory()
```

```c
const char * GetWorkingDirectory();
```

</div>



Get current working directory (uses static string)


### `GetApplicationDirectory`

<div class="lang_hdr">

```ruby
Raylib.GetApplicationDirectory()
```

```c
const char * GetApplicationDirectory();
```

</div>



Get the directory of the running application (uses static string)


### `MakeDirectory`

<div class="lang_hdr">

```ruby
Raylib.MakeDirectory(dirPath)
```

```c
int MakeDirectory(const char * dirPath);
```

</div>



Create directories (including full path requested), returns 0 on success


### `ChangeDirectory`

<div class="lang_hdr">

```ruby
Raylib.ChangeDirectory(dirPath)
```

```c
int ChangeDirectory(const char * dirPath);
```

</div>



Change working directory, returns 0 on success


### `IsPathFile`

<div class="lang_hdr">

```ruby
Raylib.IsPathFile(path)
```

```c
bool IsPathFile(const char * path);
```

</div>



Check if provided path points to a file


### `IsPathDirectory`

<div class="lang_hdr">

```ruby
Raylib.IsPathDirectory(path)
```

```c
bool IsPathDirectory(const char * path);
```

</div>



Check if provided path points to a directory


### `IsPathAbsolute`

<div class="lang_hdr">

```ruby
Raylib.IsPathAbsolute(path)
```

```c
bool IsPathAbsolute(const char * path);
```

</div>



Check if provided path is an absolute path


### `IsFileNameValid`

<div class="lang_hdr">

```ruby
Raylib.IsFileNameValid(fileName)
```

```c
bool IsFileNameValid(const char * fileName);
```

</div>



Check if fileName is valid for the platform/OS


### `LoadDirectoryFiles`

<div class="lang_hdr">

```ruby
Raylib.LoadDirectoryFiles(dirPath)
```

```c
FilePathList LoadDirectoryFiles(const char * dirPath);
```

</div>



Load directory filepaths, files and directories, no subdirs scan


### `LoadDirectoryFilesEx`

<div class="lang_hdr">

```ruby
Raylib.LoadDirectoryFilesEx(basePath, filter, scanSubdirs)
```

```c
FilePathList LoadDirectoryFilesEx(const char * basePath, const char * filter, bool scanSubdirs);
```

</div>



Load directory filepaths with extension filtering and subdir scan; some filters available: '*.*','FILES*','DIRS*'


### `UnloadDirectoryFiles`

<div class="lang_hdr">

```ruby
Raylib.UnloadDirectoryFiles(files)
```

```c
void UnloadDirectoryFiles(FilePathList files);
```

</div>



Unload filepaths


### `IsFileDropped`

<div class="lang_hdr">

```ruby
Raylib.IsFileDropped()
```

```c
bool IsFileDropped();
```

</div>



Check if file has been dropped into window


### `LoadDroppedFiles`

<div class="lang_hdr">

```ruby
Raylib.LoadDroppedFiles()
```

```c
FilePathList LoadDroppedFiles();
```

</div>



Load dropped filepaths


### `UnloadDroppedFiles`

<div class="lang_hdr">

```ruby
Raylib.UnloadDroppedFiles(files)
```

```c
void UnloadDroppedFiles(FilePathList files);
```

</div>



Unload dropped filepaths


### `GetDirectoryFileCount`

<div class="lang_hdr">

```ruby
Raylib.GetDirectoryFileCount(dirPath)
```

```c
unsigned int GetDirectoryFileCount(const char * dirPath);
```

</div>



Get the file count in a directory


### `GetDirectoryFileCountEx`

<div class="lang_hdr">

```ruby
Raylib.GetDirectoryFileCountEx(basePath, filter, scanSubdirs)
```

```c
unsigned int GetDirectoryFileCountEx(const char * basePath, const char * filter, bool scanSubdirs);
```

</div>



Get the file count in a directory with extension filtering and recursive directory scan. Use 'DIR' in the filter string to include directories in the result


### `CompressData`

<div class="lang_hdr">

```ruby
Raylib.CompressData(data, dataSize, compDataSize)
```

```c
unsigned char * CompressData(const unsigned char * data, int dataSize, int * compDataSize);
```

</div>

- `compDataSize` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Compress data (DEFLATE algorithm), memory must be MemFree()


### `DecompressData`

<div class="lang_hdr">

```ruby
Raylib.DecompressData(compData, compDataSize, dataSize)
```

```c
unsigned char * DecompressData(const unsigned char * compData, int compDataSize, int * dataSize);
```

</div>

- `dataSize` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Decompress data (DEFLATE algorithm), memory must be MemFree()


### `EncodeDataBase64`

<div class="lang_hdr">

```ruby
Raylib.EncodeDataBase64(data, dataSize, outputSize)
```

```c
char * EncodeDataBase64(const unsigned char * data, int dataSize, int * outputSize);
```

</div>

- `outputSize` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Encode data to Base64 string (includes NULL terminator), memory must be MemFree()


### `DecodeDataBase64`

<div class="lang_hdr">

```ruby
Raylib.DecodeDataBase64(text, outputSize)
```

```c
unsigned char * DecodeDataBase64(const char * text, int * outputSize);
```

</div>

- `outputSize` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Decode Base64 string (expected NULL terminated), memory must be MemFree()


### `ComputeCRC32`

<div class="lang_hdr">

```ruby
Raylib.ComputeCRC32(data, dataSize)
```

```c
unsigned int ComputeCRC32(const unsigned char * data, int dataSize);
```

</div>



Compute CRC32 hash code


### `ComputeMD5`

<div class="lang_hdr">

```ruby
Raylib.ComputeMD5(data, dataSize)
```

```c
unsigned int * ComputeMD5(const unsigned char * data, int dataSize);
```

</div>



Compute MD5 hash code, returns static int[4] (16 bytes)


### `ComputeSHA1`

<div class="lang_hdr">

```ruby
Raylib.ComputeSHA1(data, dataSize)
```

```c
unsigned int * ComputeSHA1(const unsigned char * data, int dataSize);
```

</div>



Compute SHA1 hash code, returns static int[5] (20 bytes)


### `ComputeSHA256`

<div class="lang_hdr">

```ruby
Raylib.ComputeSHA256(data, dataSize)
```

```c
unsigned int * ComputeSHA256(const unsigned char * data, int dataSize);
```

</div>



Compute SHA256 hash code, returns static int[8] (32 bytes)


### `LoadAutomationEventList`

<div class="lang_hdr">

```ruby
Raylib.LoadAutomationEventList(fileName)
```

```c
AutomationEventList LoadAutomationEventList(const char * fileName);
```

</div>



Load automation events list from file, NULL for empty list, capacity = MAX_AUTOMATION_EVENTS


### `UnloadAutomationEventList`

<div class="lang_hdr">

```ruby
Raylib.UnloadAutomationEventList(list)
```

```c
void UnloadAutomationEventList(AutomationEventList list);
```

</div>



Unload automation events list from file


### `ExportAutomationEventList`

<div class="lang_hdr">

```ruby
Raylib.ExportAutomationEventList(list, fileName)
```

```c
bool ExportAutomationEventList(AutomationEventList list, const char * fileName);
```

</div>



Export automation events list as text file


### `SetAutomationEventList`

<div class="lang_hdr">

```ruby
Raylib.SetAutomationEventList(list)
```

```c
void SetAutomationEventList(AutomationEventList * list);
```

</div>



Set automation event list to record to


### `SetAutomationEventBaseFrame`

<div class="lang_hdr">

```ruby
Raylib.SetAutomationEventBaseFrame(frame)
```

```c
void SetAutomationEventBaseFrame(int frame);
```

</div>



Set automation event internal base frame to start recording


### `StartAutomationEventRecording`

<div class="lang_hdr">

```ruby
Raylib.StartAutomationEventRecording()
```

```c
void StartAutomationEventRecording();
```

</div>



Start recording automation events (AutomationEventList must be set)


### `StopAutomationEventRecording`

<div class="lang_hdr">

```ruby
Raylib.StopAutomationEventRecording()
```

```c
void StopAutomationEventRecording();
```

</div>



Stop recording automation events


### `PlayAutomationEvent`

<div class="lang_hdr">

```ruby
Raylib.PlayAutomationEvent(event)
```

```c
void PlayAutomationEvent(AutomationEvent event);
```

</div>



Play a recorded automation event


### `IsKeyPressed`

<div class="lang_hdr">

```ruby
Raylib.IsKeyPressed(key)
```

```c
bool IsKeyPressed(int key);
```

</div>



Check if key has been pressed once


### `IsKeyPressedRepeat`

<div class="lang_hdr">

```ruby
Raylib.IsKeyPressedRepeat(key)
```

```c
bool IsKeyPressedRepeat(int key);
```

</div>



Check if key has been pressed again


### `IsKeyDown`

<div class="lang_hdr">

```ruby
Raylib.IsKeyDown(key)
```

```c
bool IsKeyDown(int key);
```

</div>



Check if key is being pressed


### `IsKeyReleased`

<div class="lang_hdr">

```ruby
Raylib.IsKeyReleased(key)
```

```c
bool IsKeyReleased(int key);
```

</div>



Check if key has been released once


### `IsKeyUp`

<div class="lang_hdr">

```ruby
Raylib.IsKeyUp(key)
```

```c
bool IsKeyUp(int key);
```

</div>



Check if key is NOT being pressed


### `IsKeyPressedInt`

<div class="lang_hdr">

```ruby
Raylib.IsKeyPressedInt(key)
```

```c
int IsKeyPressedInt(int key);
```

</div>



Check if key has been pressed once (returns an int instead of bool)


### `IsKeyDownInt`

<div class="lang_hdr">

```ruby
Raylib.IsKeyDownInt(key)
```

```c
int IsKeyDownInt(int key);
```

</div>



Check if key is being pressed (returns an int instead of bool)


### `IsKeyReleasedInt`

<div class="lang_hdr">

```ruby
Raylib.IsKeyReleasedInt(key)
```

```c
int IsKeyReleasedInt(int key);
```

</div>



Check if key has been released once (returns an int instead of bool)


### `IsKeyUpInt`

<div class="lang_hdr">

```ruby
Raylib.IsKeyUpInt(key)
```

```c
int IsKeyUpInt(int key);
```

</div>



Check if key is NOT being pressed (returns an int instead of bool)


### `IsKeyPressedRepeat`

<div class="lang_hdr">

```ruby
Raylib.IsKeyPressedRepeat(key)
```

```c
bool IsKeyPressedRepeat(int key);
```

</div>



Check if key has been pressed again


### `GetKeyPressed`

<div class="lang_hdr">

```ruby
Raylib.GetKeyPressed()
```

```c
int GetKeyPressed();
```

</div>



Get key pressed (keycode), call it multiple times for keys queued, returns 0 when the queue is empty


### `GetCharPressed`

<div class="lang_hdr">

```ruby
Raylib.GetCharPressed()
```

```c
int GetCharPressed();
```

</div>



Get char pressed (unicode), call it multiple times for chars queued, returns 0 when the queue is empty


### `GetKeyName`

<div class="lang_hdr">

```ruby
Raylib.GetKeyName(key)
```

```c
const char * GetKeyName(int key);
```

</div>



Get name of a QWERTY key on the current keyboard layout (eg returns string 'q' for KEY_A on an AZERTY keyboard)


### `SetExitKey`

<div class="lang_hdr">

```ruby
Raylib.SetExitKey(key)
```

```c
void SetExitKey(int key);
```

</div>



Set a custom key to exit program (default is ESC)


### `IsGamepadAvailable`

<div class="lang_hdr">

```ruby
Raylib.IsGamepadAvailable(gamepad)
```

```c
bool IsGamepadAvailable(int gamepad);
```

</div>



Check if gamepad is available


### `GetGamepadName`

<div class="lang_hdr">

```ruby
Raylib.GetGamepadName(gamepad)
```

```c
const char * GetGamepadName(int gamepad);
```

</div>



Get gamepad internal name id


### `IsGamepadButtonPressed`

<div class="lang_hdr">

```ruby
Raylib.IsGamepadButtonPressed(gamepad, button)
```

```c
bool IsGamepadButtonPressed(int gamepad, int button);
```

</div>



Check if gamepad button has been pressed once


### `IsGamepadButtonDown`

<div class="lang_hdr">

```ruby
Raylib.IsGamepadButtonDown(gamepad, button)
```

```c
bool IsGamepadButtonDown(int gamepad, int button);
```

</div>



Check if gamepad button is being pressed


### `IsGamepadButtonReleased`

<div class="lang_hdr">

```ruby
Raylib.IsGamepadButtonReleased(gamepad, button)
```

```c
bool IsGamepadButtonReleased(int gamepad, int button);
```

</div>



Check if gamepad button has been released once


### `IsGamepadButtonUp`

<div class="lang_hdr">

```ruby
Raylib.IsGamepadButtonUp(gamepad, button)
```

```c
bool IsGamepadButtonUp(int gamepad, int button);
```

</div>



Check if gamepad button is NOT being pressed


### `GetGamepadButtonPressed`

<div class="lang_hdr">

```ruby
Raylib.GetGamepadButtonPressed()
```

```c
int GetGamepadButtonPressed();
```

</div>



Get the last gamepad button pressed


### `GetGamepadAxisCount`

<div class="lang_hdr">

```ruby
Raylib.GetGamepadAxisCount(gamepad)
```

```c
int GetGamepadAxisCount(int gamepad);
```

</div>



Get axis count for a gamepad


### `GetGamepadAxisMovement`

<div class="lang_hdr">

```ruby
Raylib.GetGamepadAxisMovement(gamepad, axis)
```

```c
float GetGamepadAxisMovement(int gamepad, int axis);
```

</div>



Get movement value for a gamepad axis


### `SetGamepadMappings`

<div class="lang_hdr">

```ruby
Raylib.SetGamepadMappings(mappings)
```

```c
int SetGamepadMappings(const char * mappings);
```

</div>



Set internal gamepad mappings (SDL_GameControllerDB)


### `SetGamepadVibration`

<div class="lang_hdr">

```ruby
Raylib.SetGamepadVibration(gamepad, leftMotor, rightMotor, duration)
```

```c
void SetGamepadVibration(int gamepad, float leftMotor, float rightMotor, float duration);
```

</div>



Set gamepad vibration for both motors (duration in seconds)


### `IsMouseButtonPressed`

<div class="lang_hdr">

```ruby
Raylib.IsMouseButtonPressed(button)
```

```c
bool IsMouseButtonPressed(int button);
```

</div>



Check if mouse button has been pressed once


### `IsMouseButtonDown`

<div class="lang_hdr">

```ruby
Raylib.IsMouseButtonDown(button)
```

```c
bool IsMouseButtonDown(int button);
```

</div>



Check if mouse button is being pressed


### `IsMouseButtonReleased`

<div class="lang_hdr">

```ruby
Raylib.IsMouseButtonReleased(button)
```

```c
bool IsMouseButtonReleased(int button);
```

</div>



Check if mouse button has been released once


### `IsMouseButtonUp`

<div class="lang_hdr">

```ruby
Raylib.IsMouseButtonUp(button)
```

```c
bool IsMouseButtonUp(int button);
```

</div>



Check if mouse button is NOT being pressed


### `IsMouseButtonPressedInt`

<div class="lang_hdr">

```ruby
Raylib.IsMouseButtonPressedInt(button)
```

```c
int IsMouseButtonPressedInt(int button);
```

</div>



Check if mouse button has been pressed once (returns an int instead of bool)


### `IsMouseButtonDownInt`

<div class="lang_hdr">

```ruby
Raylib.IsMouseButtonDownInt(button)
```

```c
int IsMouseButtonDownInt(int button);
```

</div>



Check if mouse button is being pressed (returns an int instead of bool)


### `IsMouseButtonReleasedInt`

<div class="lang_hdr">

```ruby
Raylib.IsMouseButtonReleasedInt(button)
```

```c
int IsMouseButtonReleasedInt(int button);
```

</div>



Check if mouse button has been released once (returns an int instead of bool)


### `IsMouseButtonUpInt`

<div class="lang_hdr">

```ruby
Raylib.IsMouseButtonUpInt(button)
```

```c
int IsMouseButtonUpInt(int button);
```

</div>



Check if mouse button is NOT being pressed (returns an int instead of bool)


### `GetMouseX`

<div class="lang_hdr">

```ruby
Raylib.GetMouseX()
```

```c
int GetMouseX();
```

</div>



Get mouse position X


### `GetMouseY`

<div class="lang_hdr">

```ruby
Raylib.GetMouseY()
```

```c
int GetMouseY();
```

</div>



Get mouse position Y


### `GetMousePosition`

<div class="lang_hdr">

```ruby
Raylib.GetMousePosition()
```

```c
Vector2 GetMousePosition();
```

</div>



Get mouse position XY


### `GetMouseDelta`

<div class="lang_hdr">

```ruby
Raylib.GetMouseDelta()
```

```c
Vector2 GetMouseDelta();
```

</div>



Get mouse delta between frames


### `SetMousePosition`

<div class="lang_hdr">

```ruby
Raylib.SetMousePosition(x, y)
```

```c
void SetMousePosition(int x, int y);
```

</div>



Set mouse position XY


### `SetMouseOffset`

<div class="lang_hdr">

```ruby
Raylib.SetMouseOffset(offsetX, offsetY)
```

```c
void SetMouseOffset(int offsetX, int offsetY);
```

</div>



Set mouse offset


### `SetMouseScale`

<div class="lang_hdr">

```ruby
Raylib.SetMouseScale(scaleX, scaleY)
```

```c
void SetMouseScale(float scaleX, float scaleY);
```

</div>



Set mouse scaling


### `GetMouseWheelMove`

<div class="lang_hdr">

```ruby
Raylib.GetMouseWheelMove()
```

```c
float GetMouseWheelMove();
```

</div>



Get mouse wheel movement for X or Y, whichever is larger


### `GetMouseWheelMoveV`

<div class="lang_hdr">

```ruby
Raylib.GetMouseWheelMoveV()
```

```c
Vector2 GetMouseWheelMoveV();
```

</div>



Get mouse wheel movement for both X and Y


### `SetMouseCursor`

<div class="lang_hdr">

```ruby
Raylib.SetMouseCursor(cursor)
```

```c
void SetMouseCursor(int cursor);
```

</div>



Set mouse cursor


### `GetTouchX`

<div class="lang_hdr">

```ruby
Raylib.GetTouchX()
```

```c
int GetTouchX();
```

</div>



Get touch position X for touch point 0 (relative to screen size)


### `GetTouchY`

<div class="lang_hdr">

```ruby
Raylib.GetTouchY()
```

```c
int GetTouchY();
```

</div>



Get touch position Y for touch point 0 (relative to screen size)


### `GetTouchPosition`

<div class="lang_hdr">

```ruby
Raylib.GetTouchPosition(index)
```

```c
Vector2 GetTouchPosition(int index);
```

</div>



Get touch position XY for a touch point index (relative to screen size)


### `GetTouchPointId`

<div class="lang_hdr">

```ruby
Raylib.GetTouchPointId(index)
```

```c
int GetTouchPointId(int index);
```

</div>



Get touch point identifier for provided index


### `GetTouchPointCount`

<div class="lang_hdr">

```ruby
Raylib.GetTouchPointCount()
```

```c
int GetTouchPointCount();
```

</div>



Get number of touch points


### `SetGesturesEnabled`

<div class="lang_hdr">

```ruby
Raylib.SetGesturesEnabled(flags)
```

```c
void SetGesturesEnabled(unsigned int flags);
```

</div>



Enable a set of gestures using flags


### `IsGestureDetected`

<div class="lang_hdr">

```ruby
Raylib.IsGestureDetected(gesture)
```

```c
bool IsGestureDetected(unsigned int gesture);
```

</div>



Check if gesture has been detected


### `GetGestureDetected`

<div class="lang_hdr">

```ruby
Raylib.GetGestureDetected()
```

```c
int GetGestureDetected();
```

</div>



Get latest detected gesture


### `GetGestureHoldDuration`

<div class="lang_hdr">

```ruby
Raylib.GetGestureHoldDuration()
```

```c
float GetGestureHoldDuration();
```

</div>



Get gesture hold time in seconds


### `GetGestureDragVector`

<div class="lang_hdr">

```ruby
Raylib.GetGestureDragVector()
```

```c
Vector2 GetGestureDragVector();
```

</div>



Get gesture drag vector


### `GetGestureDragAngle`

<div class="lang_hdr">

```ruby
Raylib.GetGestureDragAngle()
```

```c
float GetGestureDragAngle();
```

</div>



Get gesture drag angle


### `GetGesturePinchVector`

<div class="lang_hdr">

```ruby
Raylib.GetGesturePinchVector()
```

```c
Vector2 GetGesturePinchVector();
```

</div>



Get gesture pinch delta


### `GetGesturePinchAngle`

<div class="lang_hdr">

```ruby
Raylib.GetGesturePinchAngle()
```

```c
float GetGesturePinchAngle();
```

</div>



Get gesture pinch angle


### `UpdateCamera`

<div class="lang_hdr">

```ruby
Raylib.UpdateCamera(camera, mode)
```

```c
void UpdateCamera(Camera * camera, int mode);
```

</div>



Update camera position for selected mode


### `UpdateCameraPro`

<div class="lang_hdr">

```ruby
Raylib.UpdateCameraPro(camera, movement, rotation, zoom)
```

```c
void UpdateCameraPro(Camera * camera, Vector3 movement, Vector3 rotation, float zoom);
```

</div>



Update camera movement/rotation

