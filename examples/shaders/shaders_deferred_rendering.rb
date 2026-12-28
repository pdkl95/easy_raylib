#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

require_relative '../lib/rlights'

MAX_CUBES = 30

GBuffer = Struct.new( :framebufferId,
                      :positionTextureId,
                      :normalTextureId,
                      :albedoSpecTextureId,
                      :depthRenderbufferId )

DEFERRED_POSITION = 1
DEFERRED_NORMAL = 2
DEFERRED_ALBEDO = 3
DEFERRED_SHADING = 4

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - deferred rendering");

camera = Camera3D.new
camera.position = Vector3.new( 5.0, 4.0, 5.0 )
camera.target   = Vector3.new( 0.0, 1.0, 0.0 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 60.0
camera.projection = CAMERA_PERSPECTIVE

model = LoadModelFromMesh(GenMeshPlane(10.0, 10.0, 3, 3))
cube = LoadModelFromMesh(GenMeshCube(2.0, 2.0, 2.0))

gbufferShader = LoadShader(File.join(SHADER_DIR, "gbuffer.vs"),
                           File.join(SHADER_DIR, "gbuffer.fs"))

deferredShader = LoadShader(File.join(SHADER_DIR, "deferred_shading.vs"),
                            File.join(SHADER_DIR, "deferred_shading.fs"))
deferredShader.locs[SHADER_LOC_VECTOR_VIEW] = GetShaderLocation(deferredShader, "viewPosition")

gBuffer = GBuffer.new
gBuffer.framebufferId = rlLoadFramebuffer()
raise "Failed to create framebufferId" if gBuffer.framebufferId == 0

rlEnableFramebuffer(gBuffer.framebufferId)

gBuffer.positionTextureId = rlLoadTexture(nil, screenWidth, screenHeight, RL_PIXELFORMAT_UNCOMPRESSED_R16G16B16, 1)

gBuffer.normalTextureId = rlLoadTexture(nil, screenWidth, screenHeight, RL_PIXELFORMAT_UNCOMPRESSED_R16G16B16, 1)

gBuffer.albedoSpecTextureId = rlLoadTexture(nil, screenWidth, screenHeight, RL_PIXELFORMAT_UNCOMPRESSED_R8G8B8A8, 1)

rlActiveDrawBuffers(3)

rlFramebufferAttach(gBuffer.framebufferId, gBuffer.positionTextureId, RL_ATTACHMENT_COLOR_CHANNEL0, RL_ATTACHMENT_TEXTURE2D, 0)
rlFramebufferAttach(gBuffer.framebufferId, gBuffer.normalTextureId, RL_ATTACHMENT_COLOR_CHANNEL1, RL_ATTACHMENT_TEXTURE2D, 0)
rlFramebufferAttach(gBuffer.framebufferId, gBuffer.albedoSpecTextureId, RL_ATTACHMENT_COLOR_CHANNEL2, RL_ATTACHMENT_TEXTURE2D, 0)

gBuffer.depthRenderbufferId = rlLoadTextureDepth(screenWidth, screenHeight, true)
rlFramebufferAttach(gBuffer.framebufferId, gBuffer.depthRenderbufferId, RL_ATTACHMENT_DEPTH, RL_ATTACHMENT_RENDERBUFFER, 0)

raise "Framebuffer is not complete" if !rlFramebufferComplete(gBuffer.framebufferId)

rlEnableShader(deferredShader.id)
texUnitPosition = 0
texUnitNormal = 1
texUnitAlbedoSpec = 2
SetShaderValue(deferredShader, rlGetLocationUniform(deferredShader.id, "gPosition"), texUnitPosition, RL_SHADER_UNIFORM_SAMPLER2D)
SetShaderValue(deferredShader, rlGetLocationUniform(deferredShader.id, "gNormal"), texUnitNormal, RL_SHADER_UNIFORM_SAMPLER2D)
SetShaderValue(deferredShader, rlGetLocationUniform(deferredShader.id, "gAlbedoSpec"), texUnitAlbedoSpec, RL_SHADER_UNIFORM_SAMPLER2D)

rlDisableShader()

model.materials[0].shader = gbufferShader
cube.materials[0].shader = gbufferShader

lights = [
  Light.new(Light::POINT, Vector3.new( -2, 1, -2 ), Vector3.zero, YELLOW, deferredShader),
  Light.new(Light::POINT, Vector3.new(  2, 1,  2 ), Vector3.zero, RED, deferredShader),
  Light.new(Light::POINT, Vector3.new( -2, 1,  2 ), Vector3.zero, GREEN, deferredShader),
  Light.new(Light::POINT, Vector3.new(  2, 1, -2 ), Vector3.zero, BLUE, deferredShader)
]

CUBE_SCALE = 0.25
cubePositions = []
cubeRotations = []

MAX_CUBES.times do |i|
  cubePositions[i] = Vector3.new(
    rand(10).to_f - 5,
    rand(5).to_f,
    rand(10).to_f - 5,
  )
  cubeRotations[i] = rand(360).to_f
end

mode = DEFERRED_SHADING

rlEnableDepthTest()

SetTargetFPS(60)

screen_size_neg_y = Rectangle.new 0, 0, screenWidth, -screenHeight
v2zero = Vector2.zero

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  SetShaderValue(deferredShader, deferredShader.locs[SHADER_LOC_VECTOR_VIEW], camera.position, SHADER_UNIFORM_VEC3)

  if IsKeyPressed(KEY_Y) then lights[0].enabled = !lights[0].enabled end
  if IsKeyPressed(KEY_R) then lights[1].enabled = !lights[1].enabled end
  if IsKeyPressed(KEY_G) then lights[2].enabled = !lights[2].enabled end
  if IsKeyPressed(KEY_B) then lights[3].enabled = !lights[3].enabled end

  mode = DEFERRED_POSITION if IsKeyPressed(KEY_ONE)
  mode = DEFERRED_NORMAL   if IsKeyPressed(KEY_TWO)
  mode = DEFERRED_ALBEDO   if IsKeyPressed(KEY_THREE)
  mode = DEFERRED_SHADING  if IsKeyPressed(KEY_FOUR)

  lights.each do |light|
    light.update!(deferredShader)
  end

  BeginDrawing() do
    rlEnableFramebuffer(gBuffer.framebufferId)
    rlClearColor(0, 0, 0, 0)
    rlClearScreenBuffers()
    rlDisableColorBlend()

    BeginMode3D(camera) do
      rlEnableShader(gbufferShader.id)

      DrawModel(model, Vector3.zero, 1.0, WHITE)
      DrawModel(cube, Vector3.new( 0.0, 1.0, 0.0 ), 1.0, WHITE)

      MAX_CUBES.times do |i|
        position = cubePositions[i]
        DrawModelEx(cube, position, Vector3.one, cubeRotations[i], Vector3.new(CUBE_SCALE, CUBE_SCALE, CUBE_SCALE ), WHITE)
      end

      rlDisableShader()
    end

    rlEnableColorBlend()

    rlDisableFramebuffer()
    rlClearScreenBuffers()

    case mode
    when DEFERRED_SHADING
      BeginMode3D(camera) do
        rlDisableColorBlend()
        rlEnableShader(deferredShader.id)

        rlActiveTextureSlot(texUnitPosition)
        rlEnableTexture(gBuffer.positionTextureId)
        rlActiveTextureSlot(texUnitNormal)
        rlEnableTexture(gBuffer.normalTextureId)
        rlActiveTextureSlot(texUnitAlbedoSpec)
        rlEnableTexture(gBuffer.albedoSpecTextureId)

        rlLoadDrawQuad()

        rlDisableShader()
        rlEnableColorBlend()
      end

      
      rlBindFramebuffer(RL_READ_FRAMEBUFFER, gBuffer.framebufferId)
      rlBindFramebuffer(RL_DRAW_FRAMEBUFFER, 0)
      rlBlitFramebuffer(0, 0, screenWidth, screenHeight, 0, 0, screenWidth, screenHeight, 0x00000100)

      rlDisableFramebuffer()

      BeginMode3D(camera) do
        rlEnableShader(rlGetShaderIdDefault())

        lights.each do |light|
          if light.enabled
            DrawSphereEx(light.position, 0.2, 8, 8, light.color)
          else
            DrawSphereWires(light.position, 0.2, 8, 8, ColorAlpha(light.color, 0.3))
          end
        end

        rlDisableShader();
      end

      DrawText("FINAL RESULT", 10, screenHeight - 30, 20, DARKGREEN)

    when DEFERRED_POSITION
      DrawTextureRec(Texture2D.new( gBuffer.positionTextureId,
                                    screenWidth,
                                    screenHeight),
                     screen_size_neg_y,
                     v2zero,
                     RAYWHITE);
       DrawText("POSITION TEXTURE", 10, screenHeight - 30, 20, DARKGREEN)

    when DEFERRED_NORMAL
      DrawTextureRec(Texture2D.new( gBuffer.normalTextureId,
                                    screenWidth,
                                    screenHeight),
                     screen_size_neg_y,
                     v2zero,
                     RAYWHITE)
      DrawText("NORMAL TEXTURE", 10, screenHeight - 30, 20, DARKGREEN)

    when DEFERRED_ALBEDO
      DrawTextureRec(Texture2D.new( gBuffer.albedoSpecTextureId,
                                    screenWidth,
                                    screenHeight),
                     screen_size_neg_y,
                     v2zero,
                     RAYWHITE)
      DrawText("ALBEDO TEXTURE", 10, screenHeight - 30, 20, DARKGREEN);
    end

    DrawText("Toggle lights keys: [Y][R][G][B]", 10, 40, 20, DARKGRAY)
    DrawText("Switch G-buffer textures: [1][2][3][4]", 10, 70, 20, DARKGRAY)

    DrawFPS(10, 10)
  end
end

UnloadModel(model)
UnloadModel(cube)

UnloadShader(deferredShader)
UnloadShader(gbufferShader)

rlUnloadFramebuffer(gBuffer.framebufferId)
rlUnloadTexture(gBuffer.positionTextureId)
rlUnloadTexture(gBuffer.normalTextureId)
rlUnloadTexture(gBuffer.albedoSpecTextureId)
rlUnloadTexture(gBuffer.depthRenderbufferId)

CloseWindow()

