#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

shader_filename = File.join(SHADER_DIR, "reload.fs")

def show_help
  puts "usage: #{$0} [-h] [fragment_shader_glsl_file.fs]"
end

if ARGV.length > 0
  case ARGV[0]
  when '-h', '--help'
    show_help
  when /\.(fs|frag|glsl)\z/
    shader_filename = ARGV[0]
    puts "Hot reloading shader: #{shader_filename}}"
  else
    raise "bad optionL #{ARGV[0]}"
  end
else
  puts "Hot reloading default shader: #{shader_filename}}"
end

raise "Shader file \"#{ARGV[0]}\" does not exist" unless File.exist?(shader_filename)

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - hot reloading")

fragShaderFileModTime = GetFileModTime(shader_filename)

# Load raymarching shader
# NOTE: Defining 0 (NULL) for vertex shader forces usage of internal default vertex shader
shader = LoadShader(0, shader_filename);

# Get shader locations for required uniforms
resolutionLoc = GetShaderLocation(shader, "resolution")
mouseLoc = GetShaderLocation(shader, "mouse")
timeLoc = GetShaderLocation(shader, "time")

resolution = [ screenWidth, screenHeight ]
SetShaderValue(shader, resolutionLoc, resolution, SHADER_UNIFORM_VEC2)

totalTime = 0.0
shaderAutoReloading = false

SetTargetFPS(60)

until WindowShouldClose()
  totalTime += GetFrameTime()
  mouse = GetMousePosition()

  # Set shader required uniform values
  SetShaderValue(shader, timeLoc, totalTime, SHADER_UNIFORM_FLOAT)
  SetShaderValue(shader, mouseLoc, mouse,    SHADER_UNIFORM_VEC2)

  # Hot shader reloading
  if shaderAutoReloading || (IsMouseButtonPressed(MOUSE_BUTTON_LEFT))
    currentFragShaderModTime = GetFileModTime(shader_filename)

    # Check if shader file has been modified
    if currentFragShaderModTime != fragShaderFileModTime
      # Try reloading updated shader
      updatedShader = LoadShader(0, shader_filename)

      if updatedShader.id != rlGetShaderIdDefault()      # It was correctly loaded
        UnloadShader(shader)
        shader = updatedShader

        # Get shader locations for required uniforms
        resolutionLoc = GetShaderLocation(shader, "resolution")
        mouseLoc = GetShaderLocation(shader, "mouse")
        timeLoc = GetShaderLocation(shader, "time")

        # Reset required uniforms
        SetShaderValue(shader, resolutionLoc, resolution, SHADER_UNIFORM_VEC2)
      end

      fragShaderFileModTime = currentFragShaderModTime
    end
  end

  shaderAutoReloading = !shaderAutoReloading if IsKeyPressed(KEY_A)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # We only draw a white full-screen rectangle, frame is generated in shader
    BeginShaderMode(shader) do
      DrawRectangle(0, 0, screenWidth, screenHeight, WHITE)
    end

    DrawText("PRESS [A] to TOGGLE SHADER AUTOLOADING: %s" % (shaderAutoReloading ? "AUTO" : "MANUAL"), 10, 10, 10, shaderAutoReloading ? RED : BLACK)
    unless shaderAutoReloading
      DrawText("MOUSE CLICK to SHADER RE-LOADING", 10, 30, 10, BLACK)
    end

    DrawText("Shader last modification: %s" % Time.at(fragShaderFileModTime), 10, 430, 10, BLACK)
  end
end

UnloadShader(shader)

CloseWindow()
