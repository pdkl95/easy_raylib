#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT);      # Enable Multi Sampling Anti Aliasing 4x (if available)

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - custom uniforms")

# Define the camera to look into our 3d world
camera = Camera3D.new
camera.position = Vector3.new( 8.0, 8.0, 8.0 )     # Camera position
camera.target = Vector3.new( 0.0, 1.5, 0.0 )       # Camera looking at point
camera.up = Vector3.new( 0.0, 1.0, 0.0 )           # Camera up vector (rotation towards target)
camera.fovy = 45.0                                 # Camera field-of-view Y
camera.projection = CAMERA_PERSPECTIVE             # Camera projection type

model = LoadModel(File.join(MODELS_DIR, "barracks.obj"))                   # Load OBJ model
texture = LoadTexture(File.join(MODELS_DIR, "barracks_diffuse.png"))   # Load model texture (diffuse map)
model.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = texture                     # Set model diffuse texture

position = Vector3.new( 0.0, 0.0, 0.0 )  # Set model position

# Load postprocessing shader
# NOTE: Defining 0 (NULL) for vertex shader forces usage of internal default vertex shader
shader = LoadShader(0, File.join(SHADER_DIR, "swirl.fs"))

# Get variable (uniform) location on the shader to connect with the program
# NOTE: If uniform variable could not be found in the shader, function returns -1
swirlCenterLoc = GetShaderLocation(shader, "center")

swirlCenter = [ screenWidth/2.0, screenHeight/2.0 ]

# Create a RenderTexture2D to be used for render to texture
target = LoadRenderTexture(screenWidth, screenHeight)

SetTargetFPS(60)

vec2zero = Vector2.zero

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  mousePosition = GetMousePosition()

  swirlCenter[0] = mousePosition.x
  swirlCenter[1] = screenHeight - mousePosition.y

  # Send new value to the shader to be used on drawing
  SetShaderValue(shader, swirlCenterLoc, swirlCenter, SHADER_UNIFORM_VEC2)

  BeginTextureMode(target) do                 # Enable drawing to texture
    ClearBackground(RAYWHITE)                 # Clear texture background

    BeginMode3D(camera) do                    # Begin 3d mode drawing
      DrawModel(model, position, 0.5, WHITE)  # Draw 3d model with texture
      DrawGrid(10, 1.0)                       # Draw a grid
    end  # End 3d mode drawing, returns to orthographic 2d mode

    DrawText("TEXT DRAWN IN RENDER TEXTURE", 200, 10, 30, RED)
  end  # End drawing to texture (now we have a texture available for next passes)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Enable shader using the custom uniform
    BeginShaderMode(shader) do
      # NOTE: Render texture must be y-flipped due to default OpenGL coordinates (left-bottom)
      DrawTextureRec(target.texture, Rectangle.new( 0, 0, target.texture.width, -target.texture.height ), vec2zero, WHITE)
    end

    # Draw some 2d text over drawn texture
    DrawText("(c) Barracks 3D model by Alberto Cano", screenWidth - 220, screenHeight - 20, 10, GRAY)
    DrawFPS(10, 10)
  end
end

UnloadShader(shader)

UnloadTexture(texture)
UnloadModel(model)
UnloadRenderTexture(target)

CloseWindow()
