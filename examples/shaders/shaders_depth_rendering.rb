#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - depth rendering")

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
    target.depth.format = 19       # DEPTH_COMPONENT_24BIT: Not defined in raylib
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

# Define the camera to look into our 3d world
camera = Camera3D.new
camera.position   = Vector3.new( 4.0, 1.0, 5.0 )
camera.target     = Vector3.new( 0.0, 0.0, 0.0 )
camera.up         = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load render texture with a depth texture attached
target = loadRenderTextureDepthTex(screenWidth, screenHeight)

# Load depth shader and get depth texture shader location
depthShader = LoadShader(0, File.join(SHADER_DIR, "depth_render.fs"))
depthLoc = GetShaderLocation(depthShader, "depthTexture")
flipTextureLoc = GetShaderLocation(depthShader, "flipY")
flip = 1
SetShaderValue(depthShader, flipTextureLoc, flip, SHADER_UNIFORM_INT) #Flip Y texture

# Load scene models
cube  = LoadModelFromMesh(GenMeshCube(1.0, 1.0, 1.0))
floor = LoadModelFromMesh(GenMeshPlane(20.0, 20.0, 1, 1))

DisableCursor()  # Limit cursor to relative movement inside the window

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FREE)

  BeginTextureMode(target) do
    ClearBackground(WHITE)

    BeginMode3D(camera) do
      DrawModel(cube, Vector3.new( 0.0, 0.0, 0.0 ), 3.0, YELLOW)
      DrawModel(floor, Vector3.new( 10.0, 0.0, 2.0 ), 2.0, RED)
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(depthShader) do
      SetShaderValueTexture(depthShader, depthLoc, target.depth)
      DrawTexture(target.depth, 0, 0, WHITE)
    end

    DrawRectangle( 10, 10, 320, 93, Fade(SKYBLUE, 0.0))
    DrawRectangleLines( 10, 10, 320, 93, BLUE)

    DrawText("Camera Controls:", 20, 20, 10, BLACK)
    DrawText("- WASD to move", 40, 40, 10, DARKGRAY)
    DrawText("- Mouse Wheel Pressed to Pan", 40, 60, 10, DARKGRAY)
    DrawText("- Z to zoom to (0, 0, 0)", 40, 80, 10, DARKGRAY)
  end
end

UnloadModel(cube)
UnloadModel(floor)
unloadRenderTextureDepthTex(target)
UnloadShader(depthShader)

CloseWindow()
