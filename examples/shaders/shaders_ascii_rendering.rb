#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [] example - ")

# Texture to test static drawing
fudesumi = LoadTexture(File.join(RESOURCES_DIR, "fudesumi.png"))
# Texture to test moving drawing
raysan = LoadTexture(File.join(RESOURCES_DIR, "raysan.png"))

# Load shader to be used on postprocessing
shader = LoadShader(0, File.join(SHADER_DIR, "ascii.fs"))

# These locations are used to send data to the GPU
resolutionLoc = GetShaderLocation(shader, "resolution")
fontSizeLoc = GetShaderLocation(shader, "fontSize")

# Set the character size for the ASCII effect
# Fontsize should be 9 or more
fontSize = 9.0

# Send the updated values to the shader
resolution = [ screenWidth, screenHeight ]
SetShaderValue(shader, resolutionLoc, resolution, SHADER_UNIFORM_VEC2)

circlePos = Vector2.new( 40.0, screenHeight * 0.5 )
circleSpeed = 1.0

# RenderTexture to apply the postprocessing later
target = LoadRenderTexture(screenWidth, screenHeight)

SetTargetFPS(60)

until WindowShouldClose()
  circlePos.x += circleSpeed
  if (circlePos.x > 200.0) || (circlePos.x < 40.0)
    circleSpeed *= -1  # Revert speed
  end

  if IsKeyPressed(KEY_LEFT) && (fontSize > 9.0)
    fontSize -= 1  # Reduce fontSize
  end
  if IsKeyPressed(KEY_RIGHT) && (fontSize < 15.0)
    fontSize += 1  # Increase fontSize
  end

  # Set fontsize for the shader
  SetShaderValue(shader, fontSizeLoc, fontSize, SHADER_UNIFORM_FLOAT)

  BeginTextureMode(target) do
    ClearBackground(WHITE)

    # Draw scene in our render texture
    DrawTexture(fudesumi, 500, -30, WHITE)
    DrawTextureV(raysan, circlePos, WHITE)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shader) do
      # Draw the scene texture (that we rendered earlier) to the screen
      # The shader will process every pixel of this texture
      DrawTextureRec(target.texture,
                     Rectangle.new( 0, 0, target.texture.width, -target.texture.height ),
                     Vector2.zero, WHITE)
    end

    DrawRectangle(0, 0, screenWidth, 40, BLACK)
    DrawText("Ascii effect - FontSize:%2.0f - [Left] -1 [Right] +1 " % fontSize, 120, 10, 20, LIGHTGRAY)
    DrawFPS(10, 10)
  end
end

UnloadRenderTexture(target)

UnloadShader(shader)
UnloadTexture(fudesumi)
UnloadTexture(raysan)

CloseWindow()

