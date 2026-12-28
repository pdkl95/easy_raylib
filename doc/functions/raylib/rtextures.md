# raylib Functions

## rtextures

### `LoadImage`

<div class="lang_hdr">

```ruby
Raylib.LoadImage(fileName)
```

```c
Image LoadImage(const char * fileName);
```

</div>



Load image from file into CPU memory (RAM)


### `LoadImageRaw`

<div class="lang_hdr">

```ruby
Raylib.LoadImageRaw(fileName, width, height, format, headerSize)
```

```c
Image LoadImageRaw(const char * fileName, int width, int height, int format, int headerSize);
```

</div>



Load image from RAW file data


### `LoadImageAnim`

<div class="lang_hdr">

```ruby
Raylib.LoadImageAnim(fileName, frames)
```

```c
Image LoadImageAnim(const char * fileName, int * frames);
```

</div>

- `frames` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Load image sequence from file (frames appended to image.data)


### `LoadImageAnimFromMemory`

<div class="lang_hdr">

```ruby
Raylib.LoadImageAnimFromMemory(fileType, fileData, dataSize, frames)
```

```c
Image LoadImageAnimFromMemory(const char * fileType, const unsigned char * fileData, int dataSize, int * frames);
```

</div>

- `frames` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Load image sequence from memory buffer


### `LoadImageFromMemory`

<div class="lang_hdr">

```ruby
Raylib.LoadImageFromMemory(fileType, fileData, dataSize)
```

```c
Image LoadImageFromMemory(const char * fileType, const unsigned char * fileData, int dataSize);
```

</div>



Load image from memory buffer, fileType refers to extension: i.e. '.png'


### `LoadImageFromTexture`

<div class="lang_hdr">

```ruby
Raylib.LoadImageFromTexture(texture)
```

```c
Image LoadImageFromTexture(Texture2D texture);
```

</div>



Load image from GPU texture data


### `LoadImageFromScreen`

<div class="lang_hdr">

```ruby
Raylib.LoadImageFromScreen()
```

```c
Image LoadImageFromScreen();
```

</div>



Load image from screen buffer (screenshot)


### `IsImageValid`

<div class="lang_hdr">

```ruby
Raylib.IsImageValid(image)
```

```c
bool IsImageValid(Image image);
```

</div>



Check if an image is valid (data and parameters)


### `UnloadImage`

<div class="lang_hdr">

```ruby
Raylib.UnloadImage(image)
```

```c
void UnloadImage(Image image);
```

</div>



Unload image from CPU memory (RAM)


### `ExportImage`

<div class="lang_hdr">

```ruby
Raylib.ExportImage(image, fileName)
```

```c
bool ExportImage(Image image, const char * fileName);
```

</div>



Export image data to file, returns true on success


### `ExportImageToMemory`

<div class="lang_hdr">

```ruby
Raylib.ExportImageToMemory(image, fileType, fileSize)
```

```c
unsigned char * ExportImageToMemory(Image image, const char * fileType, int * fileSize);
```

</div>

- `fileSize` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Export image to memory buffer, memory must be MemFree()


### `ExportImageAsCode`

<div class="lang_hdr">

```ruby
Raylib.ExportImageAsCode(image, fileName)
```

```c
bool ExportImageAsCode(Image image, const char * fileName);
```

</div>



Export image as code file defining an array of bytes, returns true on success


### `GenImageColor`

<div class="lang_hdr">

```ruby
Raylib.GenImageColor(width, height, color)
```

```c
Image GenImageColor(int width, int height, Color color);
```

</div>



Generate image: plain color


### `GenImageGradientLinear`

<div class="lang_hdr">

```ruby
Raylib.GenImageGradientLinear(width, height, direction, start, end)
```

```c
Image GenImageGradientLinear(int width, int height, int direction, Color start, Color end);
```

</div>



Generate image: linear gradient, direction in degrees [0..360], 0=Vertical gradient


### `GenImageGradientRadial`

<div class="lang_hdr">

```ruby
Raylib.GenImageGradientRadial(width, height, density, inner, outer)
```

```c
Image GenImageGradientRadial(int width, int height, float density, Color inner, Color outer);
```

</div>



Generate image: radial gradient


### `GenImageGradientSquare`

<div class="lang_hdr">

```ruby
Raylib.GenImageGradientSquare(width, height, density, inner, outer)
```

```c
Image GenImageGradientSquare(int width, int height, float density, Color inner, Color outer);
```

</div>



Generate image: square gradient


### `GenImageChecked`

<div class="lang_hdr">

```ruby
Raylib.GenImageChecked(width, height, checksX, checksY, col1, col2)
```

```c
Image GenImageChecked(int width, int height, int checksX, int checksY, Color col1, Color col2);
```

</div>



Generate image: checked


### `GenImageWhiteNoise`

<div class="lang_hdr">

```ruby
Raylib.GenImageWhiteNoise(width, height, factor)
```

```c
Image GenImageWhiteNoise(int width, int height, float factor);
```

</div>



Generate image: white noise


### `GenImagePerlinNoise`

<div class="lang_hdr">

```ruby
Raylib.GenImagePerlinNoise(width, height, offsetX, offsetY, scale)
```

```c
Image GenImagePerlinNoise(int width, int height, int offsetX, int offsetY, float scale);
```

</div>



Generate image: perlin noise


### `GenImageCellular`

<div class="lang_hdr">

```ruby
Raylib.GenImageCellular(width, height, tileSize)
```

```c
Image GenImageCellular(int width, int height, int tileSize);
```

</div>



Generate image: cellular algorithm, bigger tileSize means bigger cells


### `GenImageText`

<div class="lang_hdr">

```ruby
Raylib.GenImageText(width, height, text)
```

```c
Image GenImageText(int width, int height, const char * text);
```

</div>



Generate image: grayscale image from text data


### `ImageCopy`

<div class="lang_hdr">

```ruby
Raylib.ImageCopy(image)
```

```c
Image ImageCopy(Image image);
```

</div>



Create an image duplicate (useful for transformations)


### `ImageFromImage`

<div class="lang_hdr">

```ruby
Raylib.ImageFromImage(image, rec)
```

```c
Image ImageFromImage(Image image, Rectangle rec);
```

</div>



Create an image from another image piece


### `ImageFromChannel`

<div class="lang_hdr">

```ruby
Raylib.ImageFromChannel(image, selectedChannel)
```

```c
Image ImageFromChannel(Image image, int selectedChannel);
```

</div>



Create an image from a selected channel of another image (GRAYSCALE)


### `ImageText`

<div class="lang_hdr">

```ruby
Raylib.ImageText(text, fontSize, color)
```

```c
Image ImageText(const char * text, int fontSize, Color color);
```

</div>



Create an image from text (default font)


### `ImageTextEx`

<div class="lang_hdr">

```ruby
Raylib.ImageTextEx(font, text, fontSize, spacing, tint)
```

```c
Image ImageTextEx(Font font, const char * text, float fontSize, float spacing, Color tint);
```

</div>



Create an image from text (custom sprite font)


### `ImageFormat`

<div class="lang_hdr">

```ruby
Raylib.ImageFormat(image, newFormat)
```

```c
void ImageFormat(Image * image, int newFormat);
```

</div>



Convert image data to desired format


### `ImageToPOT`

<div class="lang_hdr">

```ruby
Raylib.ImageToPOT(image, fill)
```

```c
void ImageToPOT(Image * image, Color fill);
```

</div>



Convert image to POT (power-of-two)


### `ImageCrop`

<div class="lang_hdr">

```ruby
Raylib.ImageCrop(image, crop)
```

```c
void ImageCrop(Image * image, Rectangle crop);
```

</div>



Crop an image to a defined rectangle


### `ImageAlphaCrop`

<div class="lang_hdr">

```ruby
Raylib.ImageAlphaCrop(image, threshold)
```

```c
void ImageAlphaCrop(Image * image, float threshold);
```

</div>



Crop image depending on alpha value


### `ImageAlphaClear`

<div class="lang_hdr">

```ruby
Raylib.ImageAlphaClear(image, color, threshold)
```

```c
void ImageAlphaClear(Image * image, Color color, float threshold);
```

</div>



Clear alpha channel to desired color


### `ImageAlphaMask`

<div class="lang_hdr">

```ruby
Raylib.ImageAlphaMask(image, alphaMask)
```

```c
void ImageAlphaMask(Image * image, Image alphaMask);
```

</div>



Apply alpha mask to image


### `ImageAlphaPremultiply`

<div class="lang_hdr">

```ruby
Raylib.ImageAlphaPremultiply(image)
```

```c
void ImageAlphaPremultiply(Image * image);
```

</div>



Premultiply alpha channel


### `ImageBlurGaussian`

<div class="lang_hdr">

```ruby
Raylib.ImageBlurGaussian(image, blurSize)
```

```c
void ImageBlurGaussian(Image * image, int blurSize);
```

</div>



Apply Gaussian blur using a box blur approximation


### `ImageKernelConvolution`

<div class="lang_hdr">

```ruby
Raylib.ImageKernelConvolution(image, kernel, kernelSize)
```

```c
void ImageKernelConvolution(Image * image, const float * kernel, int kernelSize);
```

</div>



Apply custom square convolution kernel to image


### `ImageResize`

<div class="lang_hdr">

```ruby
Raylib.ImageResize(image, newWidth, newHeight)
```

```c
void ImageResize(Image * image, int newWidth, int newHeight);
```

</div>



Resize image (Bicubic scaling algorithm)


### `ImageResizeNN`

<div class="lang_hdr">

```ruby
Raylib.ImageResizeNN(image, newWidth, newHeight)
```

```c
void ImageResizeNN(Image * image, int newWidth, int newHeight);
```

</div>



Resize image (Nearest-Neighbor scaling algorithm)


### `ImageResizeCanvas`

<div class="lang_hdr">

```ruby
Raylib.ImageResizeCanvas(image, newWidth, newHeight, offsetX, offsetY, fill)
```

```c
void ImageResizeCanvas(Image * image, int newWidth, int newHeight, int offsetX, int offsetY, Color fill);
```

</div>



Resize canvas and fill with color


### `ImageMipmaps`

<div class="lang_hdr">

```ruby
Raylib.ImageMipmaps(image)
```

```c
void ImageMipmaps(Image * image);
```

</div>



Compute all mipmap levels for a provided image


### `ImageDither`

<div class="lang_hdr">

```ruby
Raylib.ImageDither(image, rBpp, gBpp, bBpp, aBpp)
```

```c
void ImageDither(Image * image, int rBpp, int gBpp, int bBpp, int aBpp);
```

</div>



Dither image data to 16bpp or lower (Floyd-Steinberg dithering)


### `ImageFlipVertical`

<div class="lang_hdr">

```ruby
Raylib.ImageFlipVertical(image)
```

```c
void ImageFlipVertical(Image * image);
```

</div>



Flip image vertically


### `ImageFlipHorizontal`

<div class="lang_hdr">

```ruby
Raylib.ImageFlipHorizontal(image)
```

```c
void ImageFlipHorizontal(Image * image);
```

</div>



Flip image horizontally


### `ImageRotate`

<div class="lang_hdr">

```ruby
Raylib.ImageRotate(image, degrees)
```

```c
void ImageRotate(Image * image, int degrees);
```

</div>



Rotate image by input angle in degrees (-359 to 359)


### `ImageRotateCW`

<div class="lang_hdr">

```ruby
Raylib.ImageRotateCW(image)
```

```c
void ImageRotateCW(Image * image);
```

</div>



Rotate image clockwise 90deg


### `ImageRotateCCW`

<div class="lang_hdr">

```ruby
Raylib.ImageRotateCCW(image)
```

```c
void ImageRotateCCW(Image * image);
```

</div>



Rotate image counter-clockwise 90deg


### `ImageColorTint`

<div class="lang_hdr">

```ruby
Raylib.ImageColorTint(image, color)
```

```c
void ImageColorTint(Image * image, Color color);
```

</div>



Modify image color: tint


### `ImageColorInvert`

<div class="lang_hdr">

```ruby
Raylib.ImageColorInvert(image)
```

```c
void ImageColorInvert(Image * image);
```

</div>



Modify image color: invert


### `ImageColorGrayscale`

<div class="lang_hdr">

```ruby
Raylib.ImageColorGrayscale(image)
```

```c
void ImageColorGrayscale(Image * image);
```

</div>



Modify image color: grayscale


### `ImageColorContrast`

<div class="lang_hdr">

```ruby
Raylib.ImageColorContrast(image, contrast)
```

```c
void ImageColorContrast(Image * image, int contrast);
```

</div>



Modify image color: contrast (-100 to 100)


### `ImageColorBrightness`

<div class="lang_hdr">

```ruby
Raylib.ImageColorBrightness(image, brightness)
```

```c
void ImageColorBrightness(Image * image, int brightness);
```

</div>



Modify image color: brightness (-255 to 255)


### `ImageColorReplace`

<div class="lang_hdr">

```ruby
Raylib.ImageColorReplace(image, color, replace)
```

```c
void ImageColorReplace(Image * image, Color color, Color replace);
```

</div>



Modify image color: replace color


### `LoadImageColors`

<div class="lang_hdr">

```ruby
Raylib.LoadImageColors(image)
```

```c
Color * LoadImageColors(Image image);
```

</div>



Load color data from image as a Color array (RGBA - 32bit)


### `LoadImagePalette`

<div class="lang_hdr">

```ruby
Raylib.LoadImagePalette(image, maxPaletteSize, colorCount)
```

```c
Color * LoadImagePalette(Image image, int maxPaletteSize, int * colorCount);
```

</div>

- `colorCount` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Load colors palette from image as a Color array (RGBA - 32bit)


### `UnloadImageColors`

<div class="lang_hdr">

```ruby
Raylib.UnloadImageColors(colors)
```

```c
void UnloadImageColors(Color * colors);
```

</div>



Unload color data loaded with LoadImageColors()


### `UnloadImagePalette`

<div class="lang_hdr">

```ruby
Raylib.UnloadImagePalette(colors)
```

```c
void UnloadImagePalette(Color * colors);
```

</div>



Unload colors palette loaded with LoadImagePalette()


### `GetImageAlphaBorder`

<div class="lang_hdr">

```ruby
Raylib.GetImageAlphaBorder(image, threshold)
```

```c
Rectangle GetImageAlphaBorder(Image image, float threshold);
```

</div>



Get image alpha border rectangle


### `GetImageColor`

<div class="lang_hdr">

```ruby
Raylib.GetImageColor(image, x, y)
```

```c
Color GetImageColor(Image image, int x, int y);
```

</div>



Get image pixel color at (x, y) position


### `ImageClearBackground`

<div class="lang_hdr">

```ruby
Raylib.ImageClearBackground(dst, color)
```

```c
void ImageClearBackground(Image * dst, Color color);
```

</div>



Clear image background with provided color


### `ImageDrawPixel`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawPixel(dst, posX, posY, color)
```

```c
void ImageDrawPixel(Image * dst, int posX, int posY, Color color);
```

</div>



Draw pixel within an image


### `ImageDrawPixelV`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawPixelV(dst, position, color)
```

```c
void ImageDrawPixelV(Image * dst, Vector2 position, Color color);
```

</div>



Draw pixel within an image (Vector version)


### `ImageDrawLine`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawLine(dst, startPosX, startPosY, endPosX, endPosY, color)
```

```c
void ImageDrawLine(Image * dst, int startPosX, int startPosY, int endPosX, int endPosY, Color color);
```

</div>



Draw line within an image


### `ImageDrawLineV`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawLineV(dst, start, end, color)
```

```c
void ImageDrawLineV(Image * dst, Vector2 start, Vector2 end, Color color);
```

</div>



Draw line within an image (Vector version)


### `ImageDrawLineEx`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawLineEx(dst, start, end, thick, color)
```

```c
void ImageDrawLineEx(Image * dst, Vector2 start, Vector2 end, int thick, Color color);
```

</div>



Draw a line defining thickness within an image


### `ImageDrawLineStrip`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawLineStrip(dst, points, pointCount, color)
```

```c
void ImageDrawLineStrip(Image * dst, const Vector2 * points, int pointCount, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw a lines sequence within an image


### `ImageDrawCircle`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawCircle(dst, centerX, centerY, radius, color)
```

```c
void ImageDrawCircle(Image * dst, int centerX, int centerY, int radius, Color color);
```

</div>



Draw a filled circle within an image


### `ImageDrawCircleV`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawCircleV(dst, center, radius, color)
```

```c
void ImageDrawCircleV(Image * dst, Vector2 center, int radius, Color color);
```

</div>



Draw a filled circle within an image (Vector version)


### `ImageDrawCircleLines`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawCircleLines(dst, centerX, centerY, radius, color)
```

```c
void ImageDrawCircleLines(Image * dst, int centerX, int centerY, int radius, Color color);
```

</div>



Draw circle outline within an image


### `ImageDrawCircleLinesV`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawCircleLinesV(dst, center, radius, color)
```

```c
void ImageDrawCircleLinesV(Image * dst, Vector2 center, int radius, Color color);
```

</div>



Draw circle outline within an image (Vector version)


### `ImageDrawCircleGradient`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawCircleGradient(dst, center, radius, inner, outer)
```

```c
void ImageDrawCircleGradient(Image * dst, Vector2 center, float radius, Color inner, Color outer);
```

</div>



Draw a gradient-filled circle within an image


### `ImageDrawRectangle`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawRectangle(dst, posX, posY, width, height, color)
```

```c
void ImageDrawRectangle(Image * dst, int posX, int posY, int width, int height, Color color);
```

</div>



Draw rectangle within an image


### `ImageDrawRectangleV`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawRectangleV(dst, position, size, color)
```

```c
void ImageDrawRectangleV(Image * dst, Vector2 position, Vector2 size, Color color);
```

</div>



Draw rectangle within an image (Vector version)


### `ImageDrawRectangleRec`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawRectangleRec(dst, rec, color)
```

```c
void ImageDrawRectangleRec(Image * dst, Rectangle rec, Color color);
```

</div>



Draw rectangle within an image


### `ImageDrawRectangleLines`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawRectangleLines(dst, posX, posY, width, height, color)
```

```c
void ImageDrawRectangleLines(Image * dst, int posX, int posY, int width, int height, Color color);
```

</div>



Draw rectangle lines within an image


### `ImageDrawRectangleLinesEx`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawRectangleLinesEx(dst, rec, thick, color)
```

```c
void ImageDrawRectangleLinesEx(Image * dst, Rectangle rec, int thick, Color color);
```

</div>



Draw rectangle lines within an image with line thickness


### `ImageDrawRectangleGradientEx`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawRectangleGradientEx(dst, rec, col1, col2, col3, col4)
```

```c
void ImageDrawRectangleGradientEx(Image * dst, Rectangle rec, Color col1, Color col2, Color col3, Color col4);
```

</div>



Draw rectangle with gradient colors within an image, counter-clockwise color order


### `ImageDrawTriangle`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawTriangle(dst, v1, v2, v3, color)
```

```c
void ImageDrawTriangle(Image * dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color);
```

</div>



Draw triangle within an image


### `ImageDrawTriangleGradient`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawTriangleGradient(dst, v1, v2, v3, c1, c2, c3)
```

```c
void ImageDrawTriangleGradient(Image * dst, Vector2 v1, Vector2 v2, Vector2 v3, Color c1, Color c2, Color c3);
```

</div>



Draw triangle with interpolated colors within an image


### `ImageDrawTriangleLines`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawTriangleLines(dst, v1, v2, v3, color)
```

```c
void ImageDrawTriangleLines(Image * dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color);
```

</div>



Draw triangle outline within an image


### `ImageDrawTriangleFan`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawTriangleFan(dst, points, pointCount, color)
```

```c
void ImageDrawTriangleFan(Image * dst, const Vector2 * points, int pointCount, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw a triangle fan defined by points within an image (first vertex is the center)


### `ImageDrawTriangleStrip`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawTriangleStrip(dst, points, pointCount, color)
```

```c
void ImageDrawTriangleStrip(Image * dst, const Vector2 * points, int pointCount, Color color);
```

</div>

- `points` should be a [CArray](/c_array.md)
- `points` will create a [CArray](/c_array.md) when given an Array

Draw a triangle strip defined by points within an image


### `ImageDrawImage`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawImage(dst, src, posX, posY, tint)
```

```c
void ImageDrawImage(Image * dst, Image src, int posX, int posY, Color tint);
```

</div>



Draw an image within an image


### `ImageDrawImageEx`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawImageEx(dst, src, position, rotation, scale, tint)
```

```c
void ImageDrawImageEx(Image * dst, Image src, Vector2 position, float rotation, float scale, Color tint);
```

</div>



Draw an image with scaling and rotation within an image


### `ImageDrawImageRec`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawImageRec(dst, src, srcRec, position, tint)
```

```c
void ImageDrawImageRec(Image * dst, Image src, Rectangle srcRec, Vector2 position, Color tint);
```

</div>



Draw a part of an image defined by a rectangle within an image


### `ImageDrawImagePro`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawImagePro(dst, src, srcRec, dstRec, origin, rotation, tint)
```

```c
void ImageDrawImagePro(Image * dst, Image src, Rectangle srcRec, Rectangle dstRec, Vector2 origin, float rotation, Color tint);
```

</div>



Draw a part of an image defined by a rectangle into destination rectangle, with scaling and rotation, within an image


### `ImageDrawText`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawText(dst, text, posX, posY, fontSize, color)
```

```c
void ImageDrawText(Image * dst, const char * text, int posX, int posY, int fontSize, Color color);
```

</div>



Draw text (using default font) within an image (destination)


### `ImageDrawTextEx`

<div class="lang_hdr">

```ruby
Raylib.ImageDrawTextEx(dst, font, text, position, fontSize, spacing, tint)
```

```c
void ImageDrawTextEx(Image * dst, Font font, const char * text, Vector2 position, float fontSize, float spacing, Color tint);
```

</div>



Draw text (custom sprite font) within an image (destination)


### `LoadTexture`

<div class="lang_hdr">

```ruby
Raylib.LoadTexture(fileName)
```

```c
Texture2D LoadTexture(const char * fileName);
```

</div>



Load texture from file into GPU memory (VRAM)


### `LoadTextureFromImage`

<div class="lang_hdr">

```ruby
Raylib.LoadTextureFromImage(image)
```

```c
Texture2D LoadTextureFromImage(Image image);
```

</div>



Load texture from image data


### `LoadTextureCubemap`

<div class="lang_hdr">

```ruby
Raylib.LoadTextureCubemap(image, layout)
```

```c
TextureCubemap LoadTextureCubemap(Image image, int layout);
```

</div>



Load cubemap from image, multiple image cubemap layouts supported


### `LoadRenderTexture`

<div class="lang_hdr">

```ruby
Raylib.LoadRenderTexture(width, height)
```

```c
RenderTexture2D LoadRenderTexture(int width, int height);
```

</div>



Load texture for rendering (framebuffer)


### `LoadRenderTextureEx`

<div class="lang_hdr">

```ruby
Raylib.LoadRenderTextureEx(width, height, format)
```

```c
RenderTexture2D LoadRenderTextureEx(int width, int height, int format);
```

</div>



Load texture for rendering (framebuffer), with specific format


### `IsTextureValid`

<div class="lang_hdr">

```ruby
Raylib.IsTextureValid(texture)
```

```c
bool IsTextureValid(Texture2D texture);
```

</div>



Check if texture is valid (loaded in GPU)


### `UnloadTexture`

<div class="lang_hdr">

```ruby
Raylib.UnloadTexture(texture)
```

```c
void UnloadTexture(Texture2D texture);
```

</div>



Unload texture from GPU memory (VRAM)


### `IsRenderTextureValid`

<div class="lang_hdr">

```ruby
Raylib.IsRenderTextureValid(target)
```

```c
bool IsRenderTextureValid(RenderTexture2D target);
```

</div>



Check if render texture is valid (loaded in GPU)


### `UnloadRenderTexture`

<div class="lang_hdr">

```ruby
Raylib.UnloadRenderTexture(target)
```

```c
void UnloadRenderTexture(RenderTexture2D target);
```

</div>



Unload render texture from GPU memory (VRAM)


### `UpdateTexture`

<div class="lang_hdr">

```ruby
Raylib.UpdateTexture(texture, pixels)
```

```c
void UpdateTexture(Texture2D texture, const void * pixels);
```

</div>

- `pixels` should be a [CArray](/c_array.md)
- `pixels` will create a [CArray](/c_array.md) when given an Array

Update GPU texture with new data (pixels should be able to fill texture)


### `UpdateTextureRec`

<div class="lang_hdr">

```ruby
Raylib.UpdateTextureRec(texture, rec, pixels)
```

```c
void UpdateTextureRec(Texture2D texture, Rectangle rec, const void * pixels);
```

</div>

- `pixels` should be a [CArray](/c_array.md)
- `pixels` will create a [CArray](/c_array.md) when given an Array

Update GPU texture rectangle with new data (pixels and rec should fit in texture)


### `GenTextureMipmaps`

<div class="lang_hdr">

```ruby
Raylib.GenTextureMipmaps(texture)
```

```c
void GenTextureMipmaps(Texture2D * texture);
```

</div>



Generate GPU mipmaps for a texture


### `SetTextureFilter`

<div class="lang_hdr">

```ruby
Raylib.SetTextureFilter(texture, filter)
```

```c
void SetTextureFilter(Texture2D texture, int filter);
```

</div>



Set texture scaling filter mode


### `SetTextureWrap`

<div class="lang_hdr">

```ruby
Raylib.SetTextureWrap(texture, wrap)
```

```c
void SetTextureWrap(Texture2D texture, int wrap);
```

</div>



Set texture wrapping mode


### `DrawTexture`

<div class="lang_hdr">

```ruby
Raylib.DrawTexture(texture, posX, posY, tint)
```

```c
void DrawTexture(Texture2D texture, int posX, int posY, Color tint);
```

</div>



Draw a Texture2D


### `DrawTextureV`

<div class="lang_hdr">

```ruby
Raylib.DrawTextureV(texture, position, tint)
```

```c
void DrawTextureV(Texture2D texture, Vector2 position, Color tint);
```

</div>



Draw a Texture2D with position defined as Vector2


### `DrawTextureEx`

<div class="lang_hdr">

```ruby
Raylib.DrawTextureEx(texture, position, rotation, scale, tint)
```

```c
void DrawTextureEx(Texture2D texture, Vector2 position, float rotation, float scale, Color tint);
```

</div>



Draw a Texture2D with rotation and scale


### `DrawTextureRec`

<div class="lang_hdr">

```ruby
Raylib.DrawTextureRec(texture, rec, position, tint)
```

```c
void DrawTextureRec(Texture2D texture, Rectangle rec, Vector2 position, Color tint);
```

</div>



Draw a part of a texture defined by a rectangle


### `DrawTexturePro`

<div class="lang_hdr">

```ruby
Raylib.DrawTexturePro(texture, srcrec, dstrec, origin, rotation, tint)
```

```c
void DrawTexturePro(Texture2D texture, Rectangle srcrec, Rectangle dstrec, Vector2 origin, float rotation, Color tint);
```

</div>



Draw a part of a texture defined by a source rectangle to destination rectangle, with scaling and rotation


### `DrawTextureNPatch`

<div class="lang_hdr">

```ruby
Raylib.DrawTextureNPatch(texture, nPatchInfo, dstrec, origin, rotation, tint)
```

```c
void DrawTextureNPatch(Texture2D texture, NPatchInfo nPatchInfo, Rectangle dstrec, Vector2 origin, float rotation, Color tint);
```

</div>



Draw a texture (or part of it) that stretches or shrinks nicely


### `ColorIsEqual`

<div class="lang_hdr">

```ruby
Raylib.ColorIsEqual(col1, col2)
```

```c
bool ColorIsEqual(Color col1, Color col2);
```

</div>



Check if two colors are equal


### `Fade`

<div class="lang_hdr">

```ruby
Raylib.Fade(color, alpha)
```

```c
Color Fade(Color color, float alpha);
```

</div>



Get color with alpha applied, alpha goes from 0.0f to 1.0f


### `ColorToInt`

<div class="lang_hdr">

```ruby
Raylib.ColorToInt(color)
```

```c
int ColorToInt(Color color);
```

</div>



Get hexadecimal value for a Color (0xRRGGBBAA)


### `ColorNormalize`

<div class="lang_hdr">

```ruby
Raylib.ColorNormalize(color)
```

```c
Vector4 ColorNormalize(Color color);
```

</div>



Get Color normalized as float [0..1]


### `ColorFromNormalized`

<div class="lang_hdr">

```ruby
Raylib.ColorFromNormalized(normalized)
```

```c
Color ColorFromNormalized(Vector4 normalized);
```

</div>



Get Color from normalized values [0..1]


### `ColorToHSV`

<div class="lang_hdr">

```ruby
Raylib.ColorToHSV(color)
```

```c
Vector3 ColorToHSV(Color color);
```

</div>



Get HSV values for a Color, hue [0..360], saturation/value [0..1]


### `ColorFromHSV`

<div class="lang_hdr">

```ruby
Raylib.ColorFromHSV(hue, saturation, value)
```

```c
Color ColorFromHSV(float hue, float saturation, float value);
```

</div>



Get a Color from HSV values, hue [0..360], saturation/value [0..1]


### `ColorTint`

<div class="lang_hdr">

```ruby
Raylib.ColorTint(color, tint)
```

```c
Color ColorTint(Color color, Color tint);
```

</div>



Get color multiplied with another color


### `ColorBrightness`

<div class="lang_hdr">

```ruby
Raylib.ColorBrightness(color, factor)
```

```c
Color ColorBrightness(Color color, float factor);
```

</div>



Get color with brightness correction, brightness factor goes from -1.0f to 1.0f


### `ColorContrast`

<div class="lang_hdr">

```ruby
Raylib.ColorContrast(color, contrast)
```

```c
Color ColorContrast(Color color, float contrast);
```

</div>



Get color with contrast correction, contrast values between -1.0f and 1.0f


### `ColorAlpha`

<div class="lang_hdr">

```ruby
Raylib.ColorAlpha(color, alpha)
```

```c
Color ColorAlpha(Color color, float alpha);
```

</div>



Get color with alpha applied, alpha goes from 0.0f to 1.0f


### `ColorAlphaBlend`

<div class="lang_hdr">

```ruby
Raylib.ColorAlphaBlend(dst, src, tint)
```

```c
Color ColorAlphaBlend(Color dst, Color src, Color tint);
```

</div>



Get src alpha-blended into dst color with tint


### `ColorLerp`

<div class="lang_hdr">

```ruby
Raylib.ColorLerp(color1, color2, factor)
```

```c
Color ColorLerp(Color color1, Color color2, float factor);
```

</div>



Get color lerp interpolation between two colors, factor [0.0f..1.0f]


### `GetColor`

<div class="lang_hdr">

```ruby
Raylib.GetColor(hexValue)
```

```c
Color GetColor(unsigned int hexValue);
```

</div>



Get Color structure from hexadecimal value


### `GetPixelDataSize`

<div class="lang_hdr">

```ruby
Raylib.GetPixelDataSize(width, height, format)
```

```c
int GetPixelDataSize(int width, int height, int format);
```

</div>



Get pixel data size in bytes for certain format

