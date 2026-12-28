#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

postproShaderText = [
  :GRAYSCALE,
  :POSTERIZATION,
  :DREAM_VISION,
  :PIXELIZER,
  :CROSS_HATCHING,
  :CROSS_STITCHING,
  :PREDATOR_VIEW,
  :SCANLINES,
  :FISHEYE,
  :SOBEL,
  :BLOOM,
  :BLUR
].map.with_index do |name,i|
  self.class.const_set("FX_#{name}", i)
  [ i, name.to_s ]
end.to_h

MAX_POSTPRO_SHADERS = postproShaderText.length

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)      # Enable Multi Sampling Anti Aliasing 4x (if available)

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - postprocessing")

# Define the camera to look into our 3d world
camera = Camera3D.new
camera.position = Vector3.new( 2.0, 3.0, 2.0 )      # Camera position
camera.target = Vector3.new( 0.0, 1.0, 0.0 )        # Camera looking at point
camera.up = Vector3.new( 0.0, 1.0, 0.0 )            # Camera up vector (rotation towards target)
camera.fovy = 45.0                                  # Camera field-of-view Y
camera.projection = CAMERA_PERSPECTIVE              # Camera projection type

model = LoadModel(File.join(MODELS_DIR, "church.obj"))               # Load OBJ model
texture = LoadTexture(File.join(MODELS_DIR, "church_diffuse.png"))   # Load model texture (diffuse map)
model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture      # Set model diffuse texture

position = Vector3.new( 0.0, 0.0, 0.0 )             # Set model position

# Load all postpro shaders
# NOTE 1: All postpro shader use the base vertex shader (DEFAULT_VERTEX_SHADER)
# NOTE 2: We load the correct shader depending on GLSL version
shaders = Array.new(MAX_POSTPRO_SHADERS)

# NOTE: Defining 0 (NULL) for vertex shader forces usage of internal default vertex shader
shaders[FX_GRAYSCALE]       = LoadShader(0, File.join(SHADER_DIR, "grayscale.fs"))
shaders[FX_POSTERIZATION]   = LoadShader(0, File.join(SHADER_DIR, "posterization.fs"))
shaders[FX_DREAM_VISION]    = LoadShader(0, File.join(SHADER_DIR, "dream_vision.fs"))
shaders[FX_PIXELIZER]       = LoadShader(0, File.join(SHADER_DIR, "pixelizer.fs"))
shaders[FX_CROSS_HATCHING]  = LoadShader(0, File.join(SHADER_DIR, "cross_hatching.fs"))
shaders[FX_CROSS_STITCHING] = LoadShader(0, File.join(SHADER_DIR, "cross_stitching.fs"))
shaders[FX_PREDATOR_VIEW]   = LoadShader(0, File.join(SHADER_DIR, "predator.fs"))
shaders[FX_SCANLINES]       = LoadShader(0, File.join(SHADER_DIR, "scanlines.fs"))
shaders[FX_FISHEYE]         = LoadShader(0, File.join(SHADER_DIR, "fisheye.fs"))
shaders[FX_SOBEL]           = LoadShader(0, File.join(SHADER_DIR, "sobel.fs"))
shaders[FX_BLOOM]           = LoadShader(0, File.join(SHADER_DIR, "bloom.fs"))
shaders[FX_BLUR]            = LoadShader(0, File.join(SHADER_DIR, "blur.fs"))

currentShader = FX_GRAYSCALE

# Create a RenderTexture2D to be used for render to texture
target = LoadRenderTexture(screenWidth, screenHeight)

SetTargetFPS(60)

vec2zero = Vector2.zero

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  if IsKeyPressed(KEY_RIGHT)
    currentShader += 1
  elsif IsKeyPressed(KEY_LEFT)
    currentShader -= 1
  end

  if currentShader >= MAX_POSTPRO_SHADERS
    currentShader = 0
  elsif currentShader < 0
    currentShader = MAX_POSTPRO_SHADERS - 1
  end

  BeginTextureMode(target) do    # Enable drawing to texture
    ClearBackground(RAYWHITE)    # Clear texture background

    BeginMode3D(camera) do    # Begin 3d mode drawing
      DrawModel(model, position, 0.1, WHITE)    # Draw 3d model with texture
      DrawGrid(10, 1.0)    # Draw a grid
    end    # End 3d mode drawing, returns to orthographic 2d mode
  end    # End drawing to texture (now we have a texture available for next passes


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Render generated texture using selected postprocessing shader
    BeginShaderMode(shaders[currentShader]) do
      # NOTE: Render texture must be y-flipped due to default OpenGL coordinates (left-bottom)
      DrawTextureRec(target.texture, Rectangle.new( 0, 0, target.texture.width, -target.texture.height ), vec2zero, WHITE)
    end

    # Draw 2d shapes and text over drawn texture
    DrawRectangle(0, 9, 580, 30, Fade(LIGHTGRAY, 0.7))

    DrawText("(c) Church 3D model by Alberto Cano", screenWidth - 200, screenHeight - 20, 10, GRAY)
    DrawText("CURRENT POSTPRO SHADER:", 10, 15, 20, BLACK)
    DrawText(postproShaderText[currentShader], 330, 15, 20, RED)
    DrawText("< >", 540, 10, 30, DARKBLUE)
    DrawFPS(700, 15)

  end
end

shaders.each do |shader|
  UnloadShader(shader)
end

UnloadTexture(texture)
UnloadModel(model)
UnloadRenderTexture(target)

CloseWindow()
