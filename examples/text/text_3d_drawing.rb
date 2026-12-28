#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

unless Raylib::Config::GRAPHICS_API_OPENGL_33
  raise "OpenGL 3.3 required"
end
GLSL_VERSION = 330

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

LETTER_BOUNDRY_SIZE  = 0.25
TEXT_MAX_LAYERS      = 32
LETTER_BOUNDRY_COLOR = VIOLET

$show_letter_boundry = false
$show_text_boundry = false

# for compatability with c-style boolean usage
class TrueClass
  def to_i
    1
  end
end

class FalseClass
  def to_i
    0
  end
end

class WaveTextConfig
  attr_reader :waveRange, :waveSpeed, :waveOffset

  def initialize
    @waveRange  = Vector3.new
    @waveSpeed  = Vector3.new
    @waveOffset = Vector3.new
  end
end

Phi = 0.618033988749895  # Golden ratio conjugate

# Generates a nice color with a random hue
def generateRandomColor(s, v)
  h = GetRandomValue(0, 360).to_f
  h = (h + h*Phi) % 360.0
  return ColorFromHSV(h, s, v);
end

# Draw codepoint at specified position in 3D space
def drawTextCodepoint3D(font, codepoint, position, fontSize, backface, tint)
  # Character index position in sprite font
  # NOTE: In case a codepoint is not available in the font, index returned points to '?'
  index = GetGlyphIndex(font, codepoint)
  scale = fontSize/font.baseSize.to_f

  # Character destination rectangle on screen
  # NOTE: We consider charsPadding on drawing
  position.x += (font.glyphs[index].offsetX - font.glyphPadding).to_f * scale
  position.z += (font.glyphs[index].offsetY - font.glyphPadding).to_f * scale

  # Character source rectangle from font texture atlas
  # NOTE: We consider chars padding when drawing, it could be required for outline/glow shader effects
  srcRec = Rectangle.new(
    font.recs[index].x      - font.glyphPadding.to_f,
    font.recs[index].y      - font.glyphPadding.to_f,
    font.recs[index].width  + 2.0 * font.glyphPadding,
    font.recs[index].height + 2.0 * font.glyphPadding
  )

  width  = (font.recs[index].width  + 2.0 * font.glyphPadding).to_f * scale
  height = (font.recs[index].height + 2.0 * font.glyphPadding).to_f * scale

  if font.texture.id > 0
    x = 0.0
    y = 0.0
    z = 0.0

    # normalized texture coordinates of the glyph inside the font texture (0.0f -> 1.0f)
    tx = srcRec.x / font.texture.width
    ty = srcRec.y / font.texture.height
    tw = (srcRec.x + srcRec.width ) / font.texture.width
    th = (srcRec.y + srcRec.height) / font.texture.height

    if $show_letter_boundry
      DrawCubeWiresV(Vector3.new( position.x + width/2, position.y, position.z + height/2),
                     Vector3.new( width, LETTER_BOUNDRY_SIZE, height ),
                     LETTER_BOUNDRY_COLOR)
    end

    rlCheckRenderBatchLimit(4 + 4 * backface.to_i)
    rlSetTexture(font.texture.id)

    rlPushMatrix() do
      rlTranslatef(position.x, position.y, position.z)

      rlBegin(RL_QUADS) do
        rlColor4ub(tint.r, tint.g, tint.b, tint.a)

        # Front Face
        rlNormal3f(0.0, 1.0, 0.0)                                      # Normal Pointing Up
        rlTexCoord2f(tx, ty); rlVertex3f(x,         y, z)              # Top Left Of The Texture and Quad
        rlTexCoord2f(tx, th); rlVertex3f(x,         y, z + height)     # Bottom Left Of The Texture and Quad
        rlTexCoord2f(tw, th); rlVertex3f(x + width, y, z + height)     # Bottom Right Of The Texture and Quad
        rlTexCoord2f(tw, ty); rlVertex3f(x + width, y, z)              # Top Right Of The Texture and Quad

        if backface
          # Back Face
          rlNormal3f(0.0, -1.0, 0.0)                                   # Normal Pointing Down
          rlTexCoord2f(tx, ty); rlVertex3f(x,         y, z)            # Top Right Of The Texture and Quad
          rlTexCoord2f(tw, ty); rlVertex3f(x + width, y, z)            # Top Left Of The Texture and Quad
          rlTexCoord2f(tw, th); rlVertex3f(x + width, y, z + height)   # Bottom Left Of The Texture and Quad
          rlTexCoord2f(tx, th); rlVertex3f(x,         y, z + height)   # Bottom Right Of The Texture and Quad
        end
      end
    end

    rlSetTexture(0)
  end
end


# Draw a 2D text in 3D space
def drawText3D(font, text, position, fontSize, fontSpacing, lineSpacing, backface, tint)
  textOffsetY = 0.0               # Offset between lines (on line break '\n')
  textOffsetX = 0.0               # Offset X to next character to draw

  scale = fontSize / font.baseSize.to_f

  text.each_codepoint do |codepoint|
    # Get next codepoint from byte string and glyph index in font
    #int codepointByteCount = 0;
    #int codepoint = GetCodepoint(&text[i], &codepointByteCount);
    #int index = GetGlyphIndex(font, codepoint);

    # NOTE: Normally we exit the decoding sequence as soon as a bad byte is found (and return 0x3f)
    # but we need to draw all of the bad bytes using the '?' symbol moving one byte
    #if (codepoint == 0x3f) codepointByteCount = 1;

    if codepoint == '\n'.ord
      # NOTE: Fixed line spacing of 1.5 line-height
      # TODO: Support custom line spacing defined by user
      textOffsetY += fontSize + lineSpacing
      textOffsetX = 0.0
    else
      if (codepoint != ' '.ord) && (codepoint != '\t'.ord)
        drawTextCodepoint3D(font, codepoint, Vector3.new( position.x + textOffsetX, position.y, position.z + textOffsetY ), fontSize, backface, tint)
      end

      index = GetGlyphIndex(font, codepoint)
      if font.glyphs[index].advanceX == 0
        textOffsetX += font.recs[index].width.to_f * scale + fontSpacing
      else
        textOffsetX += font.glyphs[index].advanceX.to_f * scale + fontSpacing
      end
    end
  end
end

# Draw a 2D text in 3D space and wave the parts that start with `~~` and end with `~~`
# This is a modified version of the original code by @Nighten found here https://github.com/NightenDushi/Raylib_DrawTextStyle
def drawTextWave3D( font, text, position, fontSize, fontSpacing, lineSpacing, backface, config, time, tint)
  textOffsetY = 0.0               # Offset between lines (on line break '\n')
  textOffsetX = 0.0               # Offset X to next character to draw

  scale = fontSize / font.baseSize.to_f

  wave = false

  k = 0

  text.split('~~').each do |text_segment|
    text_segment.each_codepoint do |codepoint|
      if codepoint == '\n'.ord
        # NOTE: Fixed line spacing of 1.5 line-height
        # TODO: Support custom line spacing defined by user
        textOffsetY += fontSize + lineSpacing
        textOffsetX = 0.0
        k = 0
      else
        if (codepoint != ' '.ord) && (codepoint != '\t'.ord)
          pos = position

          if wave  # Apply the wave effect
            pos.x += Math.sin(time * config.waveSpeed.x - k * config.waveOffset.x) * config.waveRange.x
            pos.y += Math.sin(time * config.waveSpeed.y - k * config.waveOffset.y) * config.waveRange.y
            pos.z += Math.sin(time * config.waveSpeed.z - k * config.waveOffset.z) * config.waveRange.z
          end

          drawTextCodepoint3D(font, codepoint, Vector3.new( pos.x + textOffsetX, pos.y, pos.z + textOffsetY ), fontSize, backface, tint)
        end

        index = GetGlyphIndex(font, codepoint)
        if font.glyphs[index].advanceX == 0
          textOffsetX += font.recs[index].width.to_f * scale + fontSpacing
        else
          textOffsetX += font.glyphs[index].advanceX.to_f * scale + fontSpacing
        end
      end
      k += 1
    end

    wave = !wave
  end
end

# Measure a text in 3D ignoring the `~~` chars
def measureTextWave3D(font, text, fontSize, fontSpacing, lineSpacing)
  len = TextLength(text)
  tempLen = 0                # Used to count longer text line num chars
  lenCounter = 0

  tempTextWidth = 0.0     # Used to count longer text line width

  scale = fontSize / font.baseSize.to_f
  textHeight = scale
  textWidth = 0.0

  letter = 0                 # Current character
  index = 0                  # Index position in sprite font
  i = 0
  while i < len
    nextsize = 0.to_mut
    letter = GetCodepoint(text[i], nextsize);
    index = GetGlyphIndex(font, letter)

    # NOTE: normally we exit the decoding sequence as soon as a bad byte is found (and return 0x3f)
    # but we need to draw all of the bad bytes using the '?' symbol so to not skip any we set next = 1
    if letter == 0x3f
      nextsize = 1
    end
    i += nextsize - 1

    if letter != '\n'.ord
      if (letter == '~'.ord) && (GetCodepoint(text[i+1], nextsize) == '~'.ord)
        i += 1
      else
        lenCounter += 1
        if font.glyphs[index].advanceX != 0
          textWidth += font.glyphs[index].advanceX * scale
        else
          textWidth += (font.recs[index].width + font.glyphs[index].offsetX) * scale
        end
      end
    else
      if tempTextWidth < textWidth
        tempTextWidth = textWidth
      end

      lenCounter = 0
      textWidth = 0.0
      textHeight += fontSize + lineSpacing
    end

    if tempLen < lenCounter
      tempLen = lenCounter
    end

    i += 1
  end

  if tempTextWidth < textWidth
    tempTextWidth = textWidth
  end

  Vector3.new(
    tempTextWidth + ((tempLen - 1) * fontSpacing).to_f,  # Adds chars spacing to measure
    0.25,
    textHeight
  )
end

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT|FLAG_VSYNC_HINT)
InitWindow(screenWidth, screenHeight, "raylib [text] example - 3d drawing")

camera = Camera3D.new
camera.position   = Vector3.new -10.0, 15.0, -10.0
camera.target     = Vector3.new   0.0,  0.0,   0.0
camera.up         = Vector3.new   0.0,  1.0,   0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

#camera_mode = CAMERA_ORBITAL
camera_mode = CAMERA_FREE

cubePosition = Vector3.new( 0.0, 1.0, 0.0 )
cubeSize     = Vector3.new( 2.0, 2.0, 2.0 )

# Use the default font
font = GetFontDefault()
fontSize = 0.8
fontSpacing = 0.05
lineSpacing = -0.1

# Set the text (using markdown!)
text = "Hello ~~World~~ in 3D!"
tbox = Vector3.zero
layers = 1
quads = 0
layerDistance = 0.01

wcfg = WaveTextConfig.new
wcfg.waveSpeed.x  = wcfg.waveSpeed.y  = 3.0 ; wcfg.waveSpeed.z  = 0.5
wcfg.waveOffset.x = wcfg.waveOffset.y =       wcfg.waveOffset.z = 0.35
wcfg.waveRange.x  = wcfg.waveRange.y  =       wcfg.waveRange.z  = 0.45

time = 0.0

# Setup a light and dark color
light = MAROON
dark = RED

# Load the alpha discard shader
alphaDiscard = LoadShader(nil, File.join(SHADER_DIR, "alpha_discard.fs"))

# Array filled with multiple random colors (when multicolor mode is set)
multi = Array.new(TEXT_MAX_LAYERS) { Color.new }

DisableCursor()           # Limit cursor to relative movement inside the window

SetTargetFPS(60)

collision_bb = BoundingBox.new
wavePos = Vector3.new
boundarySize = Vector3.zero
boundaryPos = Vector3.zero

until WindowShouldClose()
  UpdateCamera(camera, camera_mode)

  # Handle font files dropped
  if IsFileDropped()
    FilePathList droppedFiles = LoadDroppedFiles();

    # NOTE: We only support first ttf file dropped
    if IsFileExtension(droppedFiles.paths[0], ".ttf")
      UnloadFont(font)
      font = LoadFontEx(droppedFiles.paths[0], fontSize.to_i, 0, 0)
    elsif IsFileExtension(droppedFiles.paths[0], ".fnt")
      UnloadFont(font)
      font = LoadFont(droppedFiles.paths[0])
      fontSize = font.baseSize.to_f
    end

    UnloadDroppedFiles(droppedFiles)  # Unload filepaths from memory
  end

  # Handle Events
  if IsKeyPressed(KEY_F1)
    $show_letter_boundry = !$show_letter_boundry
  end

  if IsKeyPressed(KEY_F2)
    $show_text_boundry = !$show_text_boundry;
  end

  if IsKeyPressed(KEY_F3)
    # Handle camera change
    spin = !spin
    # we need to reset the camera when changing modes
    camera = Camera3D.new
    camera.target.set( 0.0, 0.0, 0.0 )         # Camera looking at point
    camera.up.set( 0.0, 1.0, 0.0 )             # Camera up vector (rotation towards target)
    camera.fovy = 45.0                         # Camera field-of-view Y
    camera.projection = CAMERA_PERSPECTIVE     # Camera mode type

    if spin
      camera.position.set( -10.0, 15.0, -10.0 )   # Camera position
      camera_mode = CAMERA_ORBITAL
    else
      camera.position.set( 10.0, 10.0, -10.0 )   # Camera position
      camera_mode = CAMERA_FREE
    end
  end

  # Handle clicking the cube
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    ray = GetScreenToWorldRay(GetMousePosition(), camera)

    # Check collision between ray and box
    collision_bb.min.set(
      cubePosition.x - cubeSize.x/2,
      cubePosition.y - cubeSize.y/2,
      cubePosition.z - cubeSize.z/2
    )
    collision_bb.max.set(
      cubePosition.x + cubeSize.x/2,
      cubePosition.y + cubeSize.y/2,
      cubePosition.z + cubeSize.z/2
    )
    collision = GetRayCollisionBox(ray, collision_bb);

    if collision.hit
      # Generate new random colors
      light = generateRandomColor(0.5, 0.78);
      dark  = generateRandomColor(0.4, 0.58)
    end
  end

  # Handle text layers changes
  if IsKeyPressed(KEY_HOME)
    if layers > 1
      layers -= 1
    end
  elsif IsKeyPressed(KEY_END)
    if layers < TEXT_MAX_LAYERS
      layers += 1
    end
  end

  # Handle text changes
  if IsKeyPressed(KEY_LEFT)
    fontSize -= 0.5
  elsif IsKeyPressed(KEY_RIGHT)
    fontSize += 0.5
  elsif IsKeyPressed(KEY_UP)
    fontSpacing -= 0.1
  elsif IsKeyPressed(KEY_DOWN)
    fontSpacing += 0.1
  elsif IsKeyPressed(KEY_PAGE_UP)
    lineSpacing -= 0.1
  elsif IsKeyPressed(KEY_PAGE_DOWN)
    lineSpacing += 0.1
  elsif IsKeyDown(KEY_INSERT)
    layerDistance -= 0.001
  elsif IsKeyDown(KEY_DELETE)
    layerDistance += 0.001
  elsif IsKeyPressed(KEY_TAB)
    multicolor = !multicolor  #/ Enable /disable multicolor mode

    if multicolor
      # Fill color array with random colors
      TEXT_MAX_LAYERS.times do |i|
        multi[i] = generateRandomColor(0.5, 0.8)
        multi[i].a = GetRandomValue(0, 255)
      end
    end
  end

  # Handle text input
  ch = GetCharPressed()

  if false
  if IsKeyPressed(KEY_BACKSPACE)
    # Remove last char
    len = text.bytesize
    if len > 0
      s.slice!(0, length - 1)
    end
  elsif IsKeyPressed(KEY_ENTER)
    # handle newline
    #text.sub('\n', '\n\0')
  else
    # append only printable chars
    text << ch
  end
  end

  # Measure 3D text so we can center it
  tbox = measureTextWave3D(font, text, fontSize, fontSpacing, lineSpacing)
  quads = 0                      # Reset quad counter
  time += GetFrameTime()         # Update timer needed by `DrawTextWave3D()`

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawCubeV(cubePosition, cubeSize, dark);
      DrawCubeWires(cubePosition, 2.1, 2.1, 2.1, light)

      DrawGrid(10, 2.0)

      # Use a shader to handle the depth buffer issue with transparent textures
      # NOTE: more info at https://bedroomcoders.co.uk/posts/198
      BeginShaderMode(alphaDiscard) do
        # Draw the 3D text above the red cube
        rlPushMatrix() do
          rlRotatef(90.0, 1.0, 0.0, 0.0)
          rlRotatef(90.0, 0.0, 0.0, -1.0)

          layers.times do |i|
            clr = light
            if multicolor
              clr = multi[i]
            end

            wavePos.set(
              -tbox.x/2.0,
              layerDistance * i,
              -4.5)
            drawTextWave3D(font, text, wavePos, fontSize, fontSpacing, lineSpacing, true, wcfg, time, clr)
          end
          
          # Draw the text boundry if set
          if $show_text_boundry
            boundarySize.z = -4.5 + tbox.z/2
            DrawCubeWiresV(boundaryPos, tbox, dark)
          end
        end

        # Don't draw the letter boundries for the 3D text below
        slb = $show_letter_boundry
        $show_letter_boundry = false

        # Draw 3D options (use default font)
        rlPushMatrix() do
          rlRotatef(180.0, 0.0, 1.0, 0.0)
          opt = "< SIZE: %2.1f >" % fontSize
          quads += opt.bytesize
          m = MeasureTextEx(GetFontDefault(), opt, 0.8, 0.1)
          pos = Vector3.new( -m.x/2.0, 0.01, 2.0 )
          drawText3D(GetFontDefault(), opt, pos, 0.8, 0.1, 0.0, false, BLUE)
          pos.z += 0.5 + m.y

          opt = "< SPACING: %2.1f >" % fontSpacing
          quads += opt.bytesize
          m = MeasureTextEx(GetFontDefault(), opt, 0.8, 0.1)
          pos.x = -m.x/2.0
          drawText3D(GetFontDefault(), opt, pos, 0.8, 0.1, 0.0, false, BLUE)
          pos.z += 0.5 + m.y

          opt = "< LINE: %2.1f >" % lineSpacing
          quads += opt.bytesize
          m = MeasureTextEx(GetFontDefault(), opt, 0.8, 0.1)
          pos.x = -m.x/2.0
          drawText3D(GetFontDefault(), opt, pos, 0.8, 0.1, 0.0, false, BLUE)
          pos.z += 0.5 + m.y

          opt = "< LBOX: %3s >" % (slb ? "ON" : "OFF")
          quads += opt.bytesize
          m = MeasureTextEx(GetFontDefault(), opt, 0.8, 0.1)
          pos.x = -m.x/2.0
          drawText3D(GetFontDefault(), opt, pos, 0.8, 0.1, 0.0, false, RED)
          pos.z += 0.5 + m.y

          opt = "< TBOX: %3s >" % ($show_text_boundry ? "ON" : "OFF")
          quads += opt.bytesize
          m = MeasureTextEx(GetFontDefault(), opt, 0.8, 0.1)
          pos.x = -m.x/2.0
          drawText3D(GetFontDefault(), opt, pos, 0.8, 0.1, 0.0, false, RED)
          pos.z += 0.5 + m.y

          opt = "< LAYER DISTANCE: %.3f >" % layerDistance
          quads += opt.bytesize
          m = MeasureTextEx(GetFontDefault(), opt, 0.8, 0.1)
          pos.x = -m.x/2.0
          drawText3D(GetFontDefault(), opt, pos, 0.8, 0.1, 0.0, false, DARKPURPLE)
        end


        # Draw 3D info text (use default font)
        opt = "All the text displayed here is in 3D"
        quads += 36
        m = MeasureTextEx(GetFontDefault(), opt, 1.0, 0.05)
        pos = Vector3.new( -m.x/2.0, 0.01, 2.0 )
        drawText3D(GetFontDefault(), opt, pos, 1.0, 0.05, 0.0, false, DARKBLUE)
        pos.z += 1.5 + m.y

        opt = "press [Left]/[Right] to change the font size"
        quads += 44
        m = MeasureTextEx(GetFontDefault(), opt, 0.6, 0.05)
        pos.x = -m.x/2.0
        drawText3D(GetFontDefault(), opt, pos, 0.6, 0.05, 0.0, false, DARKBLUE)
        pos.z += 0.5 + m.y

        opt = "press [Up]/[Down] to change the font spacing"
        quads += 44
        m = MeasureTextEx(GetFontDefault(), opt, 0.6, 0.05)
        pos.x = -m.x/2.0
        drawText3D(GetFontDefault(), opt, pos, 0.6, 0.05, 0.0, false, DARKBLUE)
        pos.z += 0.5 + m.y

        opt = "press [PgUp]/[PgDown] to change the line spacing"
        quads += 48
        m = MeasureTextEx(GetFontDefault(), opt, 0.6, 0.05)
        pos.x = -m.x/2.0
        drawText3D(GetFontDefault(), opt, pos, 0.6, 0.05, 0.0, false, DARKBLUE)
        pos.z += 0.5 + m.y

        opt = "press [F1] to toggle the letter boundry"
        quads += 39
        m = MeasureTextEx(GetFontDefault(), opt, 0.6, 0.05)
        pos.x = -m.x/2.0
        drawText3D(GetFontDefault(), opt, pos, 0.6, 0.05, 0.0, false, DARKBLUE)
        pos.z += 0.5 + m.y

        opt = "press [F2] to toggle the text boundry"
        quads += 37
        m = MeasureTextEx(GetFontDefault(), opt, 0.6, 0.05)
        pos.x = -m.x/2.0
        drawText3D(GetFontDefault(), opt, pos, 0.6, 0.05, 0.0, false, DARKBLUE)

        $show_letter_boundry = slb
      end
    end

    # Draw 2D info text & stats
    DrawText("Drag & drop a font file to change the font!\nType something, see what happens!\n\nPress [F3] to toggle the camera", 10, 35, 10, BLACK)

    quads += TextLength(text)*2*layers
    tmp = "%2i layer(s) | %s camera | %4i quads (%4i verts)" % [layers, spin ? "ORBITAL" : "FREE", quads, quads*4]
    width = MeasureText(tmp, 10)
    DrawText(tmp, screenWidth - 20 - width, 10, 10, DARKGREEN)

    tmp = "[Home]/[End] to add/remove 3D text layers"
    width = MeasureText(tmp, 10)
    DrawText(tmp, screenWidth - 20 - width, 25, 10, DARKGRAY)

    tmp = "[Insert]/[Delete] to increase/decrease distance between layers"
    width = MeasureText(tmp, 10)
    DrawText(tmp, screenWidth - 20 - width, 40, 10, DARKGRAY)

    tmp = "click the [CUBE] for a random color"
    width = MeasureText(tmp, 10)
    DrawText(tmp, screenWidth - 20 - width, 55, 10, DARKGRAY)

    tmp = "[Tab] to toggle multicolor mode"
    width = MeasureText(tmp, 10)
    DrawText(tmp, screenWidth - 20 - width, 70, 10, DARKGRAY)

    DrawFPS(10, 10)
  end
end

CloseWindow()
