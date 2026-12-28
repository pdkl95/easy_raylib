#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end


RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

def loadRenderTextureDepthTex(width, height)
  target = RenderTexture2D.new

  target.id = rlLoadFramebuffer()  # Load an empty framebuffer

  if target.id > 0
    rlEnableFramebuffer(target.id)

    # Create color texture (default to RGBA)
    target.texture.id = rlLoadTexture(nil, width, height, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8, 1)
    target.texture.width = width
    target.texture.height = height
    target.texture.format = PIXELFORMAT_UNCOMPRESSED_R8G8B8A8
    target.texture.mipmaps = 1

    # Create depth texture buffer (instead of raylib default renderbuffer)
    target.depth.id = rlLoadTextureDepth(width, height, false)
    target.depth.width = width
    target.depth.height = height
    target.depth.format = 19       # DEPTH_COMPONENT_24BIT: Not defined in raylib
    target.depth.mipmaps = 1

    # Attach color texture and depth texture to FBO
    rlFramebufferAttach(target.id, target.texture.id, RL_ATTACHMENT_COLOR_CHANNEL0, RL_ATTACHMENT_TEXTURE2D, 0)
    rlFramebufferAttach(target.id, target.depth.id, RL_ATTACHMENT_DEPTH, RL_ATTACHMENT_TEXTURE2D, 0)

    # Check if fbo is complete with attachments (valid)
    if rlFramebufferComplete(target.id)
      TraceLog(LOG_INFO, "FBO: [ID %i] Framebuffer object created successfully", target.id)
      rlDisableFramebuffer()
      target
    else
      TraceLog(LOG_WARNING, "FBO: Framebuffer object is not complete")
      nil
    end

  else
    TraceLog(LOG_WARNING, "FBO: Framebuffer object can not be created")
    nil
  end
end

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

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - depth writing")

camera = Camera3D.new
camera.position   = Vector3.new  2.0, 2.0, 3.0
camera.target     = Vector3.new  0.0, 0.5, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

target = loadRenderTextureDepthTex(screenWidth, screenHeight)
raise "Failed to load render texture with depth tex" unless target

# Load depth writing shader
# NOTE: The shader inverts the depth buffer by writing into it by `gl_FragDepth = 1 - gl_FragCoord.z;`
shader = LoadShader(0, File.join(SHADER_DIR, "depth_write.fs"))
raise "error loading shader" unless IsShaderValid(shader)

SetTargetFPS(60)

vec3unit = Vector3.one

cube1Pos = Vector3.new( 0.0, 0.5, 1.0 )
cube2Pos = Vector3.new( 0.0, 0.5, -1.0 )
vec2Zero = Vector2.zero
fullscreenRec = Rectangle.new( 0, 0, screenWidth, -screenHeight )

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Draw into our custom render texture
  BeginTextureMode(target) do
    ClearBackground(WHITE)

    BeginMode3D(camera) do
      BeginShaderMode(shader) do
        DrawCubeWiresV(cube1Pos, vec3unit, RED)
        DrawCubeV(cube1Pos, vec3unit, PURPLE)
        DrawCubeWiresV(cube2Pos, vec3unit, DARKGREEN)
        DrawCubeV(cube2Pos, vec3unit, YELLOW)

        DrawGrid(10, 1.0)
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawTextureRec(target.texture, fullscreenRec, vec2Zero, WHITE)

    DrawFPS(10, 10)
  end
end

unloadRenderTextureDepthTex(target)
UnloadShader(shader)


CloseWindow()
