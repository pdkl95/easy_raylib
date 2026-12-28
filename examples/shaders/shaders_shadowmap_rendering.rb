#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

SHADOWMAP_RESOLUTION = 1024

# Load render texture for shadowmap projection
# NOTE: Load framebuffer with only a texture depth attachment,
# no color attachment required for shadowmap
def loadShadowmapRenderTexture(width, height)
  target = RenderTexture2D.new

  target.id = rlLoadFramebuffer()  # Load an empty framebuffer
  target.texture.width = width
  target.texture.height = height

  if target.id > 0
    rlEnableFramebuffer(target.id)

    # Create depth texture
    # NOTE: No need a color texture attachment for the shadowmap
    target.depth.id = rlLoadTextureDepth(width, height, false)
    target.depth.width = width
    target.depth.height = height
    target.depth.format = 19  # DEPTH_COMPONENT_24BIT?
    target.depth.mipmaps = 1

    # Attach depth texture to FBO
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

# Unload shadowmap render texture from GPU memory (VRAM)
def unloadShadowmapRenderTexture(target)
  if target.id > 0
    # NOTE: Depth texture/renderbuffer is automatically
    # queried and deleted before deleting framebuffer
    rlUnloadFramebuffer(target.id)
  end
end

# Draw full scene projecting shadows
# NOTE: Required  to be called several time to generate shadowmap
def drawScene(cube, robot)
  DrawModelEx(cube, Vector3.zero, Vector3.new( 0.0, 1.0, 0.0 ), 0.0, Vector3.new( 10.0, 1.0, 10.0 ), BLUE)
  DrawModelEx(cube, Vector3.new( 1.5, 1.0, -1.5 ), Vector3.new( 0.0, 1.0, 0.0 ), 0.0, Vector3.one, WHITE)
  DrawModelEx(robot, Vector3.new( 0.0, 0.5, 0.0 ), Vector3.new( 0.0, 1.0, 0.0 ), 0.0, Vector3.new( 1.0, 1.0, 1.0 ), RED)
end

screenWidth  = 800
screenHeight = 450

# Shadows are a HUGE topic, and this example shows an extremely simple implementation of the shadowmapping algorithm,
# which is the industry standard for shadows. This algorithm can be extended in a ridiculous number of ways to improve
# realism and also adapt it for different scenes. This is pretty much the simplest possible implementation

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib shaders] example - shadowmap rendering")

camera = Camera3D.new
camera.position = Vector3.new( 10.0, 10.0, 10.0 )
camera.target = Vector3.zero
camera.projection = CAMERA_PERSPECTIVE
camera.up = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 45.0

shadowShader = LoadShader(File.join(SHADER_DIR, "shadowmap.vs"),
                          File.join(SHADER_DIR, "shadowmap.fs"))
shadowShader.locs[SHADER_LOC_VECTOR_VIEW] = GetShaderLocation(shadowShader, "viewPos")

lightDir = Vector3Normalize(Vector3.new( 0.35, -1.0, -0.35 ))
lightColor = WHITE.dup
lightColorNormalized = ColorNormalize(lightColor)
lightDirLoc = GetShaderLocation(shadowShader, "lightDir")
lightColLoc = GetShaderLocation(shadowShader, "lightColor")
SetShaderValue(shadowShader, lightDirLoc, lightDir, SHADER_UNIFORM_VEC3)
SetShaderValue(shadowShader, lightColLoc, lightColorNormalized, SHADER_UNIFORM_VEC4)
ambientLoc = GetShaderLocation(shadowShader, "ambient")
ambient = [0.1, 0.1, 0.1, 1.0]
SetShaderValue(shadowShader, ambientLoc, ambient, SHADER_UNIFORM_VEC4)
lightVPLoc = GetShaderLocation(shadowShader, "lightVP")
shadowMapLoc = GetShaderLocation(shadowShader, "shadowMap")
shadowMapResolution = SHADOWMAP_RESOLUTION
SetShaderValue(shadowShader, GetShaderLocation(shadowShader, "shadowMapResolution"), shadowMapResolution, SHADER_UNIFORM_INT)

cube = LoadModelFromMesh(GenMeshCube(1.0, 1.0, 1.0))
cube.materials[0].shader = shadowShader
robot = LoadModel(File.join(MODELS_DIR, "robot.glb"))
robot.materialCount.times do |i|
  robot.materials[i].shader = shadowShader
end

animCount = 0.to_mut
anims = LoadModelAnimations(File.join(MODELS_DIR, "robot.glb"))

shadowMap = loadShadowmapRenderTexture(SHADOWMAP_RESOLUTION, SHADOWMAP_RESOLUTION)
# For the shadowmapping algorithm, we will be rendering everything from the light's point of view
lightCamera = Camera3D.new
lightCamera.position = Vector3Scale(lightDir, -15.0)
lightCamera.target = Vector3.zero
lightCamera.projection = CAMERA_ORTHOGRAPHIC # Use an orthographic projection for directional lights
lightCamera.up = Vector3.new( 0.0, 1.0, 0.0 )
lightCamera.fovy = 20.0

frameCounter = 0

# Store the light matrices
lightView = Matrix.new
lightProj = Matrix.new
lightViewProj = Matrix.new
textureActiveSlot = 10  # Can be anything 0 to 15, but 0 will probably be taken up

SetTargetFPS(60)

until WindowShouldClose()
  deltaTime = GetFrameTime()

  UpdateCamera(camera, CAMERA_ORBITAL)

  cameraPos = camera.position

  # send the updated camera position to the shader so that it can
  # calculate the correct lighting for the scene
  SetShaderValue(shadowShader, shadowShader.locs[SHADER_LOC_VECTOR_VIEW], cameraPos, SHADER_UNIFORM_VEC3)

  frameCounter += 1
  frameCounter = frameCounter % anims[0].keyframeCount
  UpdateModelAnimation(robot, anims[0], frameCounter.to_f)

  # Move light with arrow keys
  cameraSpeed = 0.05
  if IsKeyDown(KEY_LEFT)
    if lightDir.x < 0.6
      lightDir.x += cameraSpeed*60.0*deltaTime
    end
  end
  if IsKeyDown(KEY_RIGHT)
    if lightDir.x > -0.6
      lightDir.x -= cameraSpeed*60.0*deltaTime
    end
  end
  if IsKeyDown(KEY_UP)
    if lightDir.z < 0.6
      lightDir.z += cameraSpeed*60.0*deltaTime
    end
  end
  if IsKeyDown(KEY_DOWN)
    if lightDir.z > -0.6
      lightDir.z -= cameraSpeed*60.0*deltaTime
    end
  end

  lightDir = Vector3Normalize(lightDir)
  lightCamera.position = Vector3Scale(lightDir, -15.0)
  SetShaderValue(shadowShader, lightDirLoc, lightDir, SHADER_UNIFORM_VEC3)

  # PASS 01: Render all objects into the shadowmap render texture
  # We record all the objects' depths (as rendered from the light source's point of view) in a buffer
  # Anything that is "visible" to the light is in light, anything that isn't is in shadow
  # We can later use the depth buffer when rendering everything from the player's point of view
  # to determine whether a given point is "visible" to the light
  BeginTextureMode(shadowMap) do
    ClearBackground(WHITE)

    BeginMode3D(lightCamera) do
      lightView = rlGetMatrixModelview()
      lightProj = rlGetMatrixProjection()
      drawScene(cube, robot)
    end
  end

  lightViewProj = MatrixMultiply(lightView, lightProj)

  # PASS 02: Draw the scene into main framebuffer, using the generated shadowmap
  BeginDrawing() do
    ClearBackground(RAYWHITE)
    SetShaderValueMatrix(shadowShader, lightVPLoc, lightViewProj)
    rlEnableShader(shadowShader.id)

    rlActiveTextureSlot(textureActiveSlot)
    rlEnableTexture(shadowMap.depth.id)
    rlSetUniform(shadowMapLoc, textureActiveSlot, SHADER_UNIFORM_INT, 1)

    BeginMode3D(camera) do
      drawScene(cube, robot)  # Draw the same exact things as we drew in the shadowmap!
    end
    rlActiveTextureSlot(textureActiveSlot)
    rlDisableTexture()

    DrawText("Use the arrow keys to rotate the light!", 10, 10, 30, RED)
    DrawText("Shadows in raylib using the shadowmapping algorithm!", screenWidth - 280, screenHeight - 20, 10, GRAY)
  end

  TakeScreenshot("shaders_shadowmap.png") if IsKeyPressed(KEY_F)
end

UnloadShader(shadowShader)
UnloadModel(cube)
UnloadModel(robot)
UnloadModelAnimations(anims, animCount)
unloadShadowmapRenderTexture(shadowMap)

CloseWindow()
