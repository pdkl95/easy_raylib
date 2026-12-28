#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

MODE_RUN   = 0
MODE_PAUSE = 1
MODE_DRAW  = 2

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - game of life")

class PresetPattern
  attr_reader :name, :position
  attr_accessor :world_position_x, :world_position_y
  def initialize(name, pos_x, pos_y)
    @name = name
    @position = Vector2.new(pos_x, pos_y)
  end
end

menuWidth = 100
windowWidth = screenWidth - menuWidth
windowHeight = screenHeight

worldWidth = 2048
worldHeight = 2048

randomTiles = 8      # Random preset: divide the world to compute random points in each tile

worldRectSource = Rectangle.new( 0, 0,  worldWidth, -worldHeight )
worldRectDest   = Rectangle.new( 0, 0,  worldWidth,  worldHeight )
textureOnScreen = Rectangle.new( 0, 0, windowWidth, windowHeight )

presetPatterns = [
  [ "Glider",       0.5, 0.5 ], [ "R-pentomino", 0.5, 0.5 ], [ "Acorn",       0.5, 0.5 ],
  [ "Spaceships",   0.1, 0.5 ], [ "Still lifes", 0.5, 0.5 ], [ "Oscillators", 0.5, 0.5 ],
  [ "Puffer train", 0.1, 0.5 ], [ "Glider Gun",  0.2, 0.2 ], [ "Breeder",     0.1, 0.5 ],
  [ "Random",       0.5, 0.5 ]
].map do |name,x,y|
  PresetPattern.new(name,x,y).tap do |p|
    p.world_position_x = (x * worldWidth).to_i
    p.world_position_y = (y * worldHeight).to_i
  end
end

zoom = 1
offsetX = (worldWidth - windowWidth)/2.0    # Centered on window
offsetY = (worldHeight - windowHeight)/2.0  # Centered on window
framesPerStep = 1
frame = 0

preset = -1                  # No button pressed for preset
mode = MODE_RUN.dup.to_mut   # Starting mode: running
buttonZoomIn = false         # Button states: false not pressed
buttonZomOut = false
buttonFaster = false
buttonSlower = false

shdrGameOfLife = LoadShader(0, File.join(SHADER_DIR, "game_of_life.fs"))

# Set shader uniform size of the world
resolutionLoc = GetShaderLocation(shdrGameOfLife, "resolution")
resolution = [ worldWidth, worldHeight ]
SetShaderValue(shdrGameOfLife, resolutionLoc, resolution, SHADER_UNIFORM_VEC2)

# Define two textures: the current world and the previous world
world1 = LoadRenderTexture(worldWidth, worldHeight)
world2 = LoadRenderTexture(worldWidth, worldHeight)
BeginTextureMode(world2) do
  ClearBackground(RAYWHITE)
end

startPattern = LoadImage(File.join(RESOURCES_DIR, "game_of_life", "r_pentomino.png"))
UpdateTextureRec(world2.texture, Rectangle.new( worldWidth/2.0, worldHeight/2.0, startPattern.width, startPattern.height ), startPattern.data)
UnloadImage(startPattern)

# Pointers to the two textures, to be swapped
currentWorld  = world2
previousWorld = world1

# Image to be used in DRAW mode, to be changed with mouse input
imageToDraw = nil

SetTargetFPS(60)

vec2zero = Vector2.zero
color_218 = Color.new( 218, 218, 218, 255 )
color_232 = Color.new( 232, 232, 232, 255 )

toggle_rec   = Rectangle.new( 710, 258, 80, 16 )
zoom_in_rec  = Rectangle.new( 710, 328, 80, 16 )
zoom_out_rec = Rectangle.new( 710, 346, 80, 16 )
fastest_rec  = Rectangle.new( 710, 382, 80, 16 )
slower_rec   = Rectangle.new( 710, 400, 80, 16 )

# RUBY NOTE: moving these definitions outside the main loop so it persists
#            (ruby doesn't have 'static' variables)
firstColor = -1
previousMousePosition = Vector2.zero

until WindowShouldClose()
  frame += 1

  # Change zoom: both by buttons or by mouse wheel
  mouseWheelMove = GetMouseWheelMove()
  if buttonZoomIn || (buttonZomOut && (zoom > 1)) || (mouseWheelMove != 0.0)
    # Zoom change: free the image to draw to be recreated again
    UnloadImage(imageToDraw) if imageToDraw
    imageToDraw = nil

    centerX = offsetX + (windowWidth/2.0)/zoom
    centerY = offsetY + (windowHeight/2.0)/zoom;
    zoom *= 2 if buttonZoomIn || (mouseWheelMove > 0.0)
    zoom /= 2 if (buttonZomOut || (mouseWheelMove < 0.0)) && (zoom > 1)
    offsetX = centerX - (windowWidth/2.0)/zoom
    offsetY = centerY - (windowHeight/2.0)/zoom
  end

  # Change speed: number of frames per step
  framesPerStep -= 1 if buttonFaster && framesPerStep > 1
  framesPerStep += 1 if buttonSlower

  # Mouse management
  if (mode == MODE_RUN) || (mode == MODE_PAUSE)
    # Free the image to draw: no longer needed in these modes
    UnloadImage(imageToDraw) if imageToDraw
    imageToDraw = nil

    # Pan with mouse left button
    mousePosition = GetMousePosition()
    if IsMouseButtonDown(MOUSE_BUTTON_LEFT) && (mousePosition.x < windowWidth)
      offsetX -= (mousePosition.x - previousMousePosition.x)/zoom
      offsetY -= (mousePosition.y - previousMousePosition.y)/zoom
    end

    previousMousePosition = mousePosition

  else # MODE_DRAW
    offsetDecimalX = offsetX - offsetX.floor
    offsetDecimalY = offsetY - offsetY.floor
    sizeInWorldX = ((windowWidth + offsetDecimalX*zoom).to_f/zoom).ceil.to_i
    sizeInWorldY = ((windowHeight + offsetDecimalY*zoom).to_f/zoom).ceil.to_i
    if offsetX + sizeInWorldX >= worldWidth
      sizeInWorldX = worldWidth - offsetX.floor.to_i
    end
    if offsetY + sizeInWorldY >= worldHeight
      sizeInWorldY = worldHeight - offsetY.floor.to_i
    end

    # Create image to draw if not created yet
    if imageToDraw == nil
      worldOnScreen = LoadRenderTexture(sizeInWorldX, sizeInWorldY)
      BeginTextureMode(worldOnScreen) do
        DrawTexturePro(currentWorld.texture,
                       Rectangle.new( offsetX.floor, offsetY.floor, sizeInWorldX, -sizeInWorldY.to_f ),
                       Rectangle.new( 0, 0, sizeInWorldX, sizeInWorldY ),
                       vec2zero, 0.0, WHITE)
      end

      imageToDraw = LoadImageFromTexture(worldOnScreen.texture)

      UnloadRenderTexture(worldOnScreen)
    end

    mousePosition = GetMousePosition()

    if IsMouseButtonDown(MOUSE_BUTTON_LEFT) && (mousePosition.x < windowWidth)
      mouseX = (mousePosition.x + offsetDecimalX*zoom).to_i/zoom
      mouseY = (mousePosition.y + offsetDecimalY*zoom).to_i/zoom
      mouseX = sizeInWorldX - 1 if mouseX >= sizeInWorldX
      mouseY = sizeInWorldY - 1 if mouseY >= sizeInWorldY
      if firstColor == -1
        firstColor = (GetImageColor(imageToDraw, mouseX, mouseY).r < 5) ? 0 : 1
      end
      prevColor = (GetImageColor(imageToDraw, mouseX, mouseY).r < 5) ? 0 : 1

      ImageDrawPixel(imageToDraw, mouseX, mouseY, (firstColor != 0) ? BLACK : RAYWHITE)

      if prevColor != firstColor
        UpdateTextureRec(currentWorld.texture,
                         Rectangle.new( offsetX.floor,
                                        offsetY.floor,
                                        sizeInWorldX,
                                        sizeInWorldY ),
                         imageToDraw.data)
      end

    else
      firstColor = -1
    end
  end

  if IsKeyPressed(KEY_Z)
    if imageToDraw
      ExportImage(imageToDraw, "draw.png")
    else
      puts "imageToDraw == nil"
    end
  end

  # Load selected preset
  if preset >= 0
    pattern = nil

    if preset < presetPatterns.length - 1   # Preset with pattern image lo load
      filename = case preset
                 when 0 then "glider.png"
                 when 1 then "r_pentomino.png"
                 when 2 then "acorn.png"
                 when 3 then "spaceships.png"
                 when 4 then "still_lifes.png"
                 when 5 then "oscillators.png"
                 when 6 then "puffer_train.png"
                 when 7 then "glider_gun.png"
                 when 8 then "breeder.png"
                 end

      pattern = LoadImage(File.join(RESOURCES_DIR, "game_of_life", filename))
      update_rec = Rectangle.new(
        worldWidth  * presetPatterns[preset].position.x - pattern.width/2.0,
        worldHeight * presetPatterns[preset].position.y - pattern.height/2.0,
        #presetPatterns[preset].world_position_x - pattern.width/2.0,
        #presetPatterns[preset].world_position_y - pattern.height/2.0,
        pattern.width,
        pattern.height
      )

      BeginTextureMode(currentWorld) do
        ClearBackground(RAYWHITE)
      end

      UpdateTextureRec(currentWorld.texture, update_rec, pattern.data)

    else    # Last preset: Random values
      pattern = GenImageColor(worldWidth/randomTiles, worldHeight/randomTiles, RAYWHITE)
      randomTiles.times do |i|
        randomTiles.times do |j|
          ImageClearBackground(pattern, RAYWHITE)
          pattern.width.times do |x|
            pattern.height.times do |y|
              if GetRandomValue(0, 100) < 15
                ImageDrawPixel(pattern, x, y, BLACK)
              end
            end

            UpdateTextureRec(currentWorld.texture,
                             Rectangle.new( pattern.width  * i,
                                            pattern.height * j,
                                            pattern.width,
                                            pattern.height ),
                             pattern.data)
          end
        end
      end
    end

    UnloadImage(pattern)

    mode = MODE_PAUSE.to_mut
    offsetX = worldWidth  * presetPatterns[preset].position.x - windowWidth.to_f/zoom/2.0
    offsetY = worldHeight * presetPatterns[preset].position.y - windowHeight.to_f/zoom/2.0
  end

  # Check window draw inside world limits
  offsetX = 0 if offsetX < 0
  offsetY = 0 if offsetY < 0
  if offsetX > worldWidth - windowWidth.to_f/zoom
    offsetX = worldWidth - windowWidth.to_f/zoom
  end
  if offsetY > worldHeight - windowHeight.to_f/zoom
    offsetY = worldHeight - windowHeight,to_f/zoom
  end

  # Rectangles for drawing texture portion to screen
  textureSourceToScreen = Rectangle.new( offsetX, offsetY, windowWidth.to_f/zoom, windowHeight.to_f/zoom )

  # Draw to texture
  if (mode == MODE_RUN) && ((frame%framesPerStep) == 0)
    # Swap worlds
    tempWorld = currentWorld
    currentWorld = previousWorld
    previousWorld = tempWorld

    # Draw to texture
    BeginTextureMode(*currentWorld) do
      BeginShaderMode(shdrGameOfLife) do
        DrawTexturePro(previousWorld.texture,
                       worldRectSource,
                       worldRectDest,
                       vec2zero,
                       0.0,
                       RAYWHITE)
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTexturePro(currentWorld.texture, textureSourceToScreen, textureOnScreen, vec2zero, 0.0, WHITE)

    DrawLine(windowWidth, 0, windowWidth, screenHeight, color_218)
    DrawRectangle(windowWidth, 0, screenWidth - windowWidth, screenHeight, color_232)

    DrawText("Conway's", 704, 4, 20, DARKBLUE)
    DrawText(" game of", 704, 19, 20, DARKBLUE)
    DrawText("  life", 708, 34, 20, DARKBLUE)
    DrawText("in raylib", 757, 42, 6, BLACK)

    DrawText("Presets", 710, 58, 8, GRAY)
    preset = -1

    presetPatterns.length.times do |i|
      if GuiButton(Rectangle.new( 710.0, 70.0 + 18*i, 80.0, 16.0 ), presetPatterns[i].name)
        preset = i
      end
    end

    GuiToggleGroup(toggle_rec, "Run\nPause\nDraw", mode)

    DrawText("Zoom: %ix" % zoom, 710, 316, 8, GRAY)
    buttonZoomIn = GuiButton(zoom_in_rec, "Zoom in")
    buttonZomOut = GuiButton(zoom_out_rec, "Zoom out")

    DrawText("Speed: %i frame%s" % [framesPerStep, (framesPerStep > 1) ? "s" : ""], 710, 370, 8, GRAY)
    buttonFaster = GuiButton(fastest_rec, "Faster")
    buttonSlower = GuiButton(slower_rec, "Slower")

    DrawFPS(712, 426)
  end
end

UnloadShader(shdrGameOfLife)
UnloadRenderTexture(world1)
UnloadRenderTexture(world2)

UnloadImage(imageToDraw) if imageToDraw

CloseWindow()
