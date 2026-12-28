# Image (raylib)

### Class Method List

[`initialize_params`](#imageinitialize_params), [`load`](#imageload), [`load_anim`](#imageload_anim), [`load_anim_from_memory`](#imageload_anim_from_memory), [`load_from_screen`](#imageload_from_screen), [`load_from_texture`](#imageload_from_texture), [`load_raw`](#imageload_raw), [`new`](#imagenew)

### Instance Method List

[`alpha_clear!`](#alpha_clear_bang), [`alpha_crop!`](#alpha_crop_bang), [`alpha_premultiply!`](#alpha_premultiply_bang), [`blur_gaussian!`](#blur_gaussian_bang), [`bytesize`](#bytesize), [`change_data_format!`](#change_data_format_bang), [`clear_background!`](#clear_background_bang), [`color_brightness!`](#color_brightness_bang), [`color_contrast!`](#color_contrast_bang), [`color_grayscale!`](#color_grayscale_bang), [`color_invert!`](#color_invert_bang), [`color_replace!`](#color_replace_bang), [`color_tint!`](#color_tint_bang), [`copy`](#copy), [`crop!`](#crop_bang), [`data`](#data), [`data=`](#data_equals), [`dither!`](#dither_bang), [`export`](#export), [`flip_horizontal!`](#flip_horizontal_bang), [`flip_vertical!`](#flip_vertical_bang), [`format`](#format), [`format=`](#format_equals), [`format_name`](#format_name), [`frame_data`](#frame_data), [`frames`](#frames), [`get_color`](#get_color), [`get_image_alpha_border!`](#get_image_alpha_border_bang), [`height`](#height), [`height=`](#height_equals), [`mipmaps`](#mipmaps), [`mipmaps!`](#mipmaps_bang), [`mipmaps=`](#mipmaps_equals), [`resize!`](#resize_bang), [`resizeNN!`](#resizenn_bang), [`resize_canvas!`](#resize_canvas_bang), [`rotate!`](#rotate_bang), [`rotateCCW!`](#rotateccw_bang), [`rotateCW!`](#rotatecw_bang), [`set`](#set), [`to_pot!`](#to_pot_bang), [`to_rectangle`](#to_rectangle), [`unload!`](#unload_bang), [`valid?`](#valid_qmark), [`width`](#width), [`width=`](#width_equals)

## Class Methods

### `Image.initialize_params`

```ruby
Image.initialize_params
```



Returns `[:data, :width, :height, :mipmaps, :format]`


### `Image.load`

```ruby
Image.load(filename)
```



Alternative to [`LoadImage(fileName)`](/functions/raylib/rtextures.html#loadimage)

Load image from file into CPU memory (RAM)


### `Image.load_anim`

```ruby
Image.load_anim(fileName, frames)
```

- `frames` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Alternative to [`LoadImageAnim(fileName, frames)`](/functions/raylib/rtextures.html#loadimageanim)

Load image sequence from file (frames appended to image.data)


### `Image.load_anim_from_memory`

```ruby
Image.load_anim_from_memory(fileType, fileData, fileSize, frames)
```

- `frames` should be a [MutableInteger](/the_pass_by_reference_problem.md#mutableinteger)

Alternative to [`LoadImageAnimFromMemory(fileType, fileData, dataSize, frames)`](/functions/raylib/rtextures.html#loadimageanimfrommemory)

Load image sequence from memory buffer


### `Image.load_from_screen`

```ruby
Image.load_from_screen
```



Alternative to [`LoadImageFromScreen()`](/functions/raylib/rtextures.html#loadimagefromscreen)

Load image from screen buffer (screenshot)


### `Image.load_from_texture`

```ruby
Image.load_from_texture(texture)
```



Alternative to [`LoadImageFromTexture(texture)`](/functions/raylib/rtextures.html#loadimagefromtexture)

Load image from GPU texture data


### `Image.load_raw`

```ruby
Image.load_raw(filename, width, height, format, headerSize)
```



Alternative to [`LoadImageRaw(fileName, width, height, format, headerSize)`](/functions/raylib/rtextures.html#loadimageraw)

Load image from RAW file data


### `Image.new`

```ruby
Image.new()
Image.new(data, width, height, mipmaps, format)
Image.new([data, width, height, mipmaps, format])
Image.new(data: DataPointer_or_CArray, width: Integer, height: Integer, mipmaps: Integer, format: Integer)
```



Create a new `Image`



## Instance Methods

### `#alpha_clear!` {#alpha_clear_bang}

```ruby
image.alpha_clear!(color, threshold)
```



Alternative to [`ImageAlphaClear(image, color, threshold)`](/functions/raylib/rtextures.html#imagealphaclear)

Clear alpha channel to desired color


### `#alpha_crop!` {#alpha_crop_bang}

```ruby
image.alpha_crop!(threshold)
```



Alternative to [`ImageAlphaCrop(image, threshold)`](/functions/raylib/rtextures.html#imagealphacrop)

Crop image depending on alpha value


### `#alpha_premultiply!` {#alpha_premultiply_bang}

```ruby
image.alpha_premultiply!
```



Alternative to [`ImageAlphaPremultiply(image)`](/functions/raylib/rtextures.html#imagealphapremultiply)

Premultiply alpha channel


### `#blur_gaussian!` {#blur_gaussian_bang}

```ruby
image.blur_gaussian!(blurResize)
```



Alternative to [`ImageBlurGaussian(image, blurSize)`](/functions/raylib/rtextures.html#imageblurgaussian)

Apply Gaussian blur using a box blur approximation


### `#bytesize`

```ruby
image.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#change_data_format!` {#change_data_format_bang}

```ruby
image.change_data_format!(newFormat)
```



Alternative to [`ImageFormat(image, newFormat)`](/functions/raylib/rtextures.html#imageformat)

Convert image data to desired format


### `#clear_background!` {#clear_background_bang}

```ruby
image.clear_background!(color)
```



Alternative to [`ImageClearBackground(dst, color)`](/functions/raylib/rtextures.html#imageclearbackground)

Clear image background with provided color


### `#color_brightness!` {#color_brightness_bang}

```ruby
image.color_brightness!(brightness)
```



Alternative to [`ImageColorBrightness(image, brightness)`](/functions/raylib/rtextures.html#imagecolorbrightness)

Modify image color: brightness (-255 to 255)


### `#color_contrast!` {#color_contrast_bang}

```ruby
image.color_contrast!(contrast)
```



Alternative to [`ImageColorContrast(image, contrast)`](/functions/raylib/rtextures.html#imagecolorcontrast)

Modify image color: contrast (-100 to 100)


### `#color_grayscale!` {#color_grayscale_bang}

```ruby
image.color_grayscale!
```



Alternative to [`ImageColorGrayscale(image)`](/functions/raylib/rtextures.html#imagecolorgrayscale)

Modify image color: grayscale


### `#color_invert!` {#color_invert_bang}

```ruby
image.color_invert!
```



Alternative to [`ImageColorInvert(image)`](/functions/raylib/rtextures.html#imagecolorinvert)

Modify image color: invert


### `#color_replace!` {#color_replace_bang}

```ruby
image.color_replace!(color, replace)
```



Alternative to [`ImageColorReplace(image, color, replace)`](/functions/raylib/rtextures.html#imagecolorreplace)

Modify image color: replace color


### `#color_tint!` {#color_tint_bang}

```ruby
image.color_tint!(color)
```



Alternative to [`ImageColorTint(image, color)`](/functions/raylib/rtextures.html#imagecolortint)

Modify image color: tint


### `#copy`

```ruby
image.copy( other_object_with_Image_getters )
```



Calls `#data`, `#width`, `#height`, `#mipmaps`, `#format` on the given object and writes the returned values to the corresponding attribute on self.


### `#crop!` {#crop_bang}

```ruby
image.crop!(crop)
```



Alternative to [`ImageCrop(image, crop)`](/functions/raylib/rtextures.html#imagecrop)

Crop an image to a defined rectangle


### `#data`

```ruby
image.data
```



Get field `data` of `struct Image`

Image raw data


### `#data=` {#data_equals}

```ruby
image.data = new_value
```



Set field `data` of `struct Image` to `new_value`

Image raw data


### `#dither!` {#dither_bang}

```ruby
image.dither!(rBpp, gBpp, bBpp, aBpp)
```



Alternative to [`ImageDither(image, rBpp, gBpp, bBpp, aBpp)`](/functions/raylib/rtextures.html#imagedither)

Dither image data to 16bpp or lower (Floyd-Steinberg dithering)


### `#export`

```ruby
image.export(filename)
```



Alternative to [`ExportImage(image, fileName)`](/functions/raylib/rtextures.html#exportimage)

Export image data to file, returns true on success


### `#flip_horizontal!` {#flip_horizontal_bang}

```ruby
image.flip_horizontal!
```



Alternative to [`ImageFlipHorizontal(image)`](/functions/raylib/rtextures.html#imagefliphorizontal)

Flip image horizontally


### `#flip_vertical!` {#flip_vertical_bang}

```ruby
image.flip_vertical!
```



Alternative to [`ImageFlipVertical(image)`](/functions/raylib/rtextures.html#imageflipvertical)

Flip image vertically


### `#format`

```ruby
image.format
```



Get field `format` of `struct Image`

Data format (PixelFormat type)


### `#format=` {#format_equals}

```ruby
image.format = new_value
```



Set field `format` of `struct Image` to `new_value`

Data format (PixelFormat type)


### `#format_name`

```ruby
image.format_name
```



Returns the name of the image pixel [`format`](#format).


### `#frame_data`

```ruby
image.frame_data(frame)
```



Returns a `CArray` that wraps the data for the requested `frame`. If the image [`format`](#format) is uncompressed, the typw of CArray returned will match the pixel format. If the image [`format`](#format) is a compressed pixel format, the frame data will be copies into an opaque `CArray::Void`.


### `#frames`

```ruby
image.frames
```



Returns the number of image frames that were loaded by [`load_anim`](#imageload_anim). Use [`frame_data`](#frame_data) to access individual frames.


### `#get_color`

```ruby
image.get_color(*_)
```



Alternative to [`GetImageColor(image, x, y)`](/functions/raylib/rtextures.html#getimagecolor)

Get image pixel color at (x, y) position


### `#get_image_alpha_border!` {#get_image_alpha_border_bang}

```ruby
image.get_image_alpha_border!(threshold)
```



Alternative to [`GetImageAlphaBorder(image, threshold)`](/functions/raylib/rtextures.html#getimagealphaborder)

Get image alpha border rectangle


### `#height`

```ruby
image.height
```



Get field `height` of `struct Image`

Image base height


### `#height=` {#height_equals}

```ruby
image.height = new_value
```



Set field `height` of `struct Image` to `new_value`

Image base height


### `#mipmaps`

```ruby
image.mipmaps
```



Get field `mipmaps` of `struct Image`

Mipmap levels, 1 by default


### `#mipmaps!` {#mipmaps_bang}

```ruby
image.mipmaps!
```



Alternative to [`ImageMipmaps(image)`](/functions/raylib/rtextures.html#imagemipmaps)

Compute all mipmap levels for a provided image


### `#mipmaps=` {#mipmaps_equals}

```ruby
image.mipmaps = new_value
```



Set field `mipmaps` of `struct Image` to `new_value`

Mipmap levels, 1 by default


### `#resize!` {#resize_bang}

```ruby
image.resize!(newWidth, newHeight)
```



Alternative to [`ImageResize(image, newWidth, newHeight)`](/functions/raylib/rtextures.html#imageresize)

Resize image (Bicubic scaling algorithm)


### `#resizeNN!` {#resizenn_bang}

```ruby
image.resizeNN!(newWidth, newHeight)
```



Alternative to [`ImageResizeNN(image, newWidth, newHeight)`](/functions/raylib/rtextures.html#imageresizenn)

Resize image (Nearest-Neighbor scaling algorithm)


### `#resize_canvas!` {#resize_canvas_bang}

```ruby
image.resize_canvas!(newWidth, newHeight, offsetX, offsetY, fill)
```



Alternative to [`ImageResizeCanvas(image, newWidth, newHeight, offsetX, offsetY, fill)`](/functions/raylib/rtextures.html#imageresizecanvas)

Resize canvas and fill with color


### `#rotate!` {#rotate_bang}

```ruby
image.rotate!(degrees)
```



Alternative to [`ImageRotate(image, degrees)`](/functions/raylib/rtextures.html#imagerotate)

Rotate image by input angle in degrees (-359 to 359)


### `#rotateCCW!` {#rotateccw_bang}

```ruby
image.rotateCCW!
```



Alternative to [`ImageRotateCCW(image)`](/functions/raylib/rtextures.html#imagerotateccw)

Rotate image counter-clockwise 90deg


### `#rotateCW!` {#rotatecw_bang}

```ruby
image.rotateCW!
```



Alternative to [`ImageRotateCW(image)`](/functions/raylib/rtextures.html#imagerotatecw)

Rotate image clockwise 90deg


### `#set`

```ruby
image.set()
```



Writes the given args to self, similar to `.new`


### `#to_pot!` {#to_pot_bang}

```ruby
image.to_pot!(fill)
```



Alternative to [`ImageToPOT(image, fill)`](/functions/raylib/rtextures.html#imagetopot)

Convert image to POT (power-of-two)


### `#to_rectangle`

```ruby
image.to_rectangle
```



Returns `Rectangle.new(0, 0, width, height)`


### `#unload!` {#unload_bang}

```ruby
image.unload!
```



Alternative to [`UnloadImage(image)`](/functions/raylib/rtextures.html#unloadimage)

Unload image from CPU memory (RAM)


### `#valid?` {#valid_qmark}

```ruby
image.valid?
```



Alternative to [`IsImageValid(image)`](/functions/raylib/rtextures.html#isimagevalid)

Check if an image is valid (data and parameters)


### `#width`

```ruby
image.width
```



Get field `width` of `struct Image`

Image base width


### `#width=` {#width_equals}

```ruby
image.width = new_value
```



Set field `width` of `struct Image` to `new_value`

Image base width

