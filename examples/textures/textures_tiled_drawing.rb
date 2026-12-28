#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

OPT_WIDTH   = 220       # Max width for the options container
MARGIN_SIZE =   8       # Size for the margins
COLOR_SIZE  =  16       # Size of the color select buttons

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_WINDOW_RESIZABLE)
InitWindow(screenWidth, screenHeight, "raylib [textures] example - tiled drawing")

texPattern = LoadTexture(File.join(RESOURCES_DIR, "patterns.png"))
SetTextureFilter(texPattern, TEXTURE_FILTER_BILINEAR)  # Makes the texture smoother when upscaled

# Coordinates for all patterns inside the texture
recPattern = [
  Rectangle.new(  3,   3,  66,  66 ),
  Rectangle.new( 75,   3, 100, 100 ),
  Rectangle.new(  3,  75,  66,  66 ),
  Rectangle.new(  7, 156,  50,  50 ),
  Rectangle.new( 85, 106,  90,  45 ),
  Rectangle.new( 75, 154, 100,  60 )
]

# Setup colors
colors = [ BLACK, MAROON, ORANGE, BLUE, PURPLE, BEIGE, LIME, RED, DARKGRAY, SKYBLUE ]
MAX_COLORS = colors.length
colorRec = Array.new(MAX_COLORS) { Rectangle.new }

# Calculate rectangle for each color
x = 0
y = 0
colorRec.each.with_index do |rec,i|
  rec.x = 2.0 + MARGIN_SIZE + x
  rec.y = 22.0 + 256.0 + MARGIN_SIZE + y
  rec.width  = COLOR_SIZE * 2.0
  rec.height = COLOR_SIZE

  if i == (MAX_COLORS/2 - 1)
    x = 0
    y += COLOR_SIZE + MARGIN_SIZE
  else
    x += COLOR_SIZE * 2 + MARGIN_SIZE
  end
end

activePattern = 0
activeCol = 0
scale = 1.0
rotation = 0.0

SetTargetFPS(60)

vec2zero = Vector2.zero

# Draw part of a texture (defined by a rectangle) with rotation and scale tiled into dest
def drawTextureTiled(texture, source, dest, origin, rotation, scale, tint)
  # Wanna see a infinite loop?!...just delete this line!
  return if (texture.id <= 0) || (scale <= 0.0)
  return if (source.width == 0) || (source.height == 0)

  tileWidth  = (source.width*scale).to_i
  tileHeight = (source.height*scale).to_i

  srcrec = Rectangle.new
  dstrec = Rectangle.new

  if (dest.width < tileWidth) && (dest.height < tileHeight)
    # Can fit only one tile
    srcrec.set(
      source.x,
      source.y,
      (dest.width.to_f/tileWidth)*source.width,
      (dest.height.to_f/tileHeight)*source.height
    )
    dstrec.set(
      dest.x,
      dest.y,
      dest.width,
      dest.height
    )
    DrawTexturePro(texture, srcrec, dstrec, origin, rotation, tint)

  elsif dest.width <= tileWidth
    # Tiled vertically (one column)
    dy = 0
    while dy+tileHeight < dest.height
      srcrec.set(
        source.x,
        source.y,
        (dest.width.to_f/tileWidth)*source.width,
        source.height
      )
      dstrec.set(
        dest.x,
        dest.y + dy,
        dest.width,
        tileHeight
      )
      DrawTexturePro(texture, srcrec, dstrec, origin, rotation, tint)
      dy += tileHeight
    end

    # Fit last tile
    if (dy < dest.height)
      srcrec.set(
        source.x,
        source.y,
        (dest.width.to_f/tileWidth)*source.width,
        ((dest.height - dy).to_f/tileHeight)*source.height
      )
      dstrec.set(
        dest.x,
        dest.y + dy,
        dest.width,
        dest.height - dy
      )
      DrawTexturePro(texture, srcrec, dstrec, origin, rotation, tint)
    end

  elsif dest.height <= tileHeight
    # Tiled horizontally (one row)
    dx = 0
    while dx+tileWidth < dest.width
      srcrec.set(
        source.x,
        source.y,
        source.width,
        (dest.height/tileHeight)*source.height
      )
      dstrec.set(
        dest.x + dx,
        dest.y,
        tileWidth,
        dest.height
      )
      DrawTexturePro(texture, srcrec, dstrec, origin, rotation, tint)
      dx += tileWidth
    end

    # Fit last tile
    if dx < dest.width
      srcrec.set(
        source.x,
        source.y,
        ((dest.width - dx).to_f/tileWidth)*source.width,
        (dest.height.to_f/tileHeight)*source.height
      )
      dstrec.set(
        dest.x + dx,
        dest.y,
        dest.width - dx,
        dest.height
      )
      DrawTexturePro(texture, srcrec, dstrec, origin, rotation, tint)
    end

  else
    # Tiled both horizontally and vertically (rows and columns)
    dx = 0
    while dx+tileWidth < dest.width
      dy = 0
      while dy+tileHeight < dest.height
        dstrec.set(
          dest.x + dx,
          dest.y + dy,
          tileWidth,
          tileHeight
        )
        DrawTexturePro(texture, source, dstrec, origin, rotation, tint)
        dy += tileHeight
      end

      if dy < dest.height
        srcrec.set(
          source.x,
          source.y,
          source.width,
          ((dest.height - dy).to_f/tileHeight)*source.height
        )
        dstrec.set(
          dest.x + dx,
          dest.y + dy,
          tileWidth,
          dest.height - dy
        )
        DrawTexturePro(texture, srcrec, dstrec, origin, rotation, tint)
      end
      dx += tileWidth
    end

    # Fit last column of tiles
    if dx < dest.width
      dy = 0
      while dy+tileHeight < dest.height
        srcrec.set(
          source.x,
          source.y,
          ((dest.width - dx).to_f/tileWidth)*source.width,
          source.height
        )
        dstrec.set(
          dest.x + dx,
          dest.y + dy,
          dest.width - dx,
          tileHeight
        )
        DrawTexturePro(texture, srcrec, dstrec, origin, rotation, tint)
        dy += tileHeight
      end

      # Draw final tile in the bottom right corner
      if dy < dest.height
        srcrec.set(
          source.x,
          source.y,
          ((dest.width - dx).to_f/tileWidth)*source.width,
          ((dest.height - dy).to_f/tileHeight)*source.height
        )
        dstrec.set(
          dest.x + dx,
          dest.y + dy,
          dest.width - dx,
          dest.height - dy
        )
        DrawTexturePro(texture, srcrec, dstrec, origin, rotation, tint)
      end
    end
  end
end

pattern_check_rec = Rectangle.new

until WindowShouldClose()
  # Handle mouse
  if IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    mouse = GetMousePosition()

    # Check which pattern was clicked and set it as the active pattern
    recPattern.each.with_index do |rec,i|
      pattern_check_rec.set(
        2 + MARGIN_SIZE + rec.x,
        40 + MARGIN_SIZE + rec.y,
        rec.width,
        rec.height
      )
      if CheckCollisionPointRec(mouse, pattern_check_rec)
        activePattern = i
        break
      end
    end

    # Check to see which color was clicked and set it as the active color
    colorRec.each.with_index do |crec,i|
      if CheckCollisionPointRec(mouse, crec)
        activeCol = i
        break
      end
    end
  end

  # Handle keys: change scale
  scale += 0.25 if IsKeyPressed(KEY_UP)
  scale -= 0.25 if IsKeyPressed(KEY_DOWN)
  if scale > 10.0
    scale = 10.0 
  elsif scale <= 0.0
    scale = 0.25
  end

  # Handle keys: change rotation
  rotation -= 25.0 if IsKeyPressed(KEY_LEFT)
  rotation += 25.0 if IsKeyPressed(KEY_RIGHT)

  # Handle keys: reset
  if IsKeyPressed(KEY_SPACE)
    rotation = 0.0
    scale = 1.0
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

     # Draw the tiled area
     drawTextureTiled(texPattern,
                      recPattern[activePattern],
                      Rectangle.new( OPT_WIDTH+MARGIN_SIZE,
                                     MARGIN_SIZE,
                                     GetScreenWidth() - OPT_WIDTH - 2.0*MARGIN_SIZE,
                                     GetScreenHeight() - 2.0*MARGIN_SIZE ),
                      vec2zero,
                      rotation,
                      scale,
                      colors[activeCol])

     # Draw options
     DrawRectangle(MARGIN_SIZE, MARGIN_SIZE, OPT_WIDTH - MARGIN_SIZE, GetScreenHeight() - 2*MARGIN_SIZE, ColorAlpha(LIGHTGRAY, 0.5))

     DrawText("Select Pattern", 2 + MARGIN_SIZE, 30 + MARGIN_SIZE, 10, BLACK)
     DrawTexture(texPattern, 2 + MARGIN_SIZE, 40 + MARGIN_SIZE, BLACK)
     DrawRectangle(2 + MARGIN_SIZE + recPattern[activePattern].x.to_i,
                   40 + MARGIN_SIZE + recPattern[activePattern].y.to_i,
                   recPattern[activePattern].width,
                   recPattern[activePattern].height,
                   ColorAlpha(DARKBLUE, 0.3))

     DrawText("Select Color", 2+MARGIN_SIZE, 10+256+MARGIN_SIZE, 10, BLACK)
     MAX_COLORS.times do |i|
       DrawRectangleRec(colorRec[i], colors[i])
       if (activeCol == i)
         DrawRectangleLinesEx(colorRec[i], 3, ColorAlpha(WHITE, 0.5))
       end
     end

     DrawText("Scale (UP/DOWN to change)", 2 + MARGIN_SIZE, 80 + 256 + MARGIN_SIZE, 10, BLACK)
     DrawText("%.2fx" % scale, 2 + MARGIN_SIZE, 92 + 256 + MARGIN_SIZE, 20, BLACK)

     DrawText("Rotation (LEFT/RIGHT to change)", 2 + MARGIN_SIZE, 122 + 256 + MARGIN_SIZE, 10, BLACK)
     DrawText("%.0f degrees" % rotation, 2 + MARGIN_SIZE, 134 + 256 + MARGIN_SIZE, 20, BLACK)

     DrawText("Press [SPACE] to reset", 2 + MARGIN_SIZE, 164 + 256 + MARGIN_SIZE, 10, DARKBLUE)

     # Draw FPS
     DrawText("%i FPS" % GetFPS(), 2 + MARGIN_SIZE, 2 + MARGIN_SIZE, 20, BLACK)
  end
end

CloseWindow()
