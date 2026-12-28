#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

class RayLocs
  attr_accessor :camPos, :camDir, :screenCenter
  def initialize
    @camPos = 0
    @camDir = 0
    @screenCenter = 0
  end
end

# Load custom render texture, create a writable depth texture buffer
def loadRenderTextureDepthTex(width, height)
  target = RenderTexture2D.new

  target.id = rlLoadFramebuffer()  # Load an empty framebuffer

  if target.id > 0
    rlEnableFramebuffer(target.id)

    # Create color texture (default to RGBA)
    target.texture.id = rlLoadTexture(0, width, height, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8, 1)
    target.texture.width = width
    target.texture.height = height
    target.texture.format = PIXELFORMAT_UNCOMPRESSED_R8G8B8A8
    target.texture.mipmaps = 1

    # Create depth texture buffer (instead of raylib default renderbuffer)
    target.depth.id = rlLoadTextureDepth(width, height, false)
    target.depth.width = width
    target.depth.height = height
    target.depth.format = 19       #DEPTH_COMPONENT_24BIT?
    target.depth.mipmaps = 1

    # Attach color texture and depth texture to FBO
    rlFramebufferAttach(target.id, target.texture.id, RL_ATTACHMENT_COLOR_CHANNEL0, RL_ATTACHMENT_TEXTURE2D, 0)
    rlFramebufferAttach(target.id, target.depth.id, RL_ATTACHMENT_DEPTH, RL_ATTACHMENT_TEXTURE2D, 0)

    # Check if fbo is complete with attachments (valid)
    if rlFramebufferComplete(target.id)
      TraceLog(LOG_INFO, "FBO: [ID %i] Framebuffer object created successfully", target.id)
    end

    rlDisableFramebuffer()

  else
    TraceLog(LOG_WARNING, "FBO: Framebuffer object can not be created")
  end

  target
end

# Unload render texture from GPU memory (VRAM)
def unloadRenderTextureDepthTex(target)
  if target.id > 0
    # Color texture attached to FBO is deleted
    rlUnloadTexture(target.texture.id)
    rlUnloadTexture(target.depth.id)

    # NOTE: Depth texture is automatically
    # queried and deleted before deleting framebuffer
    rlUnloadFramebuffer(target.id)
  end
end

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - hybrid rendering")

# This Shader calculates pixel depth and color using raymarch
shdrRaymarch = LoadShader(0, File.join(SHADER_DIR, "hybrid_raymarch.fs"))

# This Shader is a standard rasterization fragment shader with the addition of depth writing
# You are required to write depth for all shaders if one shader does it
shdrRaster = LoadShader(0, File.join(SHADER_DIR, "hybrid_raster.fs"))

# Declare Struct used to store camera locs
marchLocs = RayLocs.new

# Fill the struct with shader locs
marchLocs.camPos = GetShaderLocation(shdrRaymarch, "camPos")
marchLocs.camDir = GetShaderLocation(shdrRaymarch, "camDir")
marchLocs.screenCenter = GetShaderLocation(shdrRaymarch, "screenCenter")

# Transfer screenCenter position to shader. Which is used to calculate ray direction
screenCenter = Vector2.new( screenWidth/2.0, screenHeight/2.0 )
SetShaderValue(shdrRaymarch, marchLocs.screenCenter , screenCenter , SHADER_UNIFORM_VEC2)

# Use Customized function to create writable depth texture buffer
target = loadRenderTextureDepthTex(screenWidth, screenHeight)

# Define the camera to look into our 3d world
camera = Camera3D.new
camera.position = Vector3.new( 0.5, 1.0, 1.5 )    # Camera position
camera.target = Vector3.new( 0.0, 0.5, 0.0 )      # Camera looking at point
camera.up = Vector3.new( 0.0, 1.0, 0.0 )          # Camera up vector (rotation towards target)
camera.fovy = 45.0                                # Camera field-of-view Y
camera.projection = CAMERA_PERSPECTIVE            # Camera projection type

# Camera FOV is pre-calculated in the camera distance
camDist = 1.0 / (Math.tan(camera.fovy * 0.5 * DEG2RAD))

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Update Camera Postion in the ray march shader
  SetShaderValue(shdrRaymarch, marchLocs.camPos, camera.position, RL_SHADER_UNIFORM_VEC3)

  # Update Camera Looking Vector. Vector length determines FOV
  camDir = Vector3Scale((camera.target - camera.position).normalize, camDist)
  SetShaderValue(shdrRaymarch, marchLocs.camDir, camDir, RL_SHADER_UNIFORM_VEC3)

  # Draw into our custom render texture (framebuffer)
  BeginTextureMode(target) do
    ClearBackground(WHITE)

    # Raymarch Scene
    rlEnableDepthTest()  # Manually enable Depth Test to handle multiple rendering methods
    BeginShaderMode(shdrRaymarch) do
      DrawRectangleRec(Rectangle.new( 0,0, screenWidth, screenHeight ),WHITE)
    end

    # Rasterize Scene
    BeginMode3D(camera) do
      BeginShaderMode(shdrRaster) do
        DrawCubeWiresV(Vector3.new( 0.0, 0.5, 1.0 ), Vector3.new( 1.0, 1.0, 1.0 ), RED);
        DrawCubeV(Vector3.new( 0.0, 0.5, 1.0 ), Vector3.new( 1.0, 1.0, 1.0 ), PURPLE);
        DrawCubeWiresV(Vector3.new( 0.0, 0.5, -1.0 ), Vector3.new( 1.0, 1.0, 1.0 ), DARKGREEN);
        DrawCubeV(Vector3.new( 0.0, 0.5, -1.0 ), Vector3.new( 1.0, 1.0, 1.0 ), YELLOW);
        DrawGrid(10, 1.0);
      end
    end
  end
  
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTextureRec(target.texture, Rectangle.new( 0, 0, screenWidth, -screenHeight ), Vector2.zero, WHITE)

    DrawFPS(10, 10)
  end
end

unloadRenderTextureDepthTex(target)
UnloadShader(shdrRaymarch)
UnloadShader(shdrRaster)



CloseWindow()
