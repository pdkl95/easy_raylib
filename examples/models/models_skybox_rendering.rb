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

InitWindow(screenWidth, screenHeight, "raylib [models] example - skybox rendering")

# Generate cubemap texture from HDR texture
def genTextureCubemap(shader, panorama, size, format)
  cubemap = TextureCubemap.new

  rlDisableBackfaceCulling()     # Disable backface culling to render inside the cube

  # STEP 1: Setup framebuffer
  #------------------------------------------------------------------------------------------
  rbo = rlLoadTextureDepth(size, size, true)
  cubemap.id = rlLoadTextureCubemap(0, size, format, 1)

  fbo = rlLoadFramebuffer()
  rlFramebufferAttach(fbo, rbo, RL_ATTACHMENT_DEPTH, RL_ATTACHMENT_RENDERBUFFER, 0)
  rlFramebufferAttach(fbo, cubemap.id, RL_ATTACHMENT_COLOR_CHANNEL0, RL_ATTACHMENT_CUBEMAP_POSITIVE_X, 0)

  # Check if framebuffer is complete with attachments (valid)
  if rlFramebufferComplete(fbo)
    TraceLog(LOG_INFO, "FBO: [ID %i] Framebuffer object created successfully", fbo)
  end
  #------------------------------------------------------------------------------------------

  # STEP 2: Draw to framebuffer
  #------------------------------------------------------------------------------------------
  # NOTE: Shader is used to convert HDR equirectangular environment map to cubemap equivalent (6 faces)
  rlEnableShader(shader.id)

  # Define projection matrix and send it to shader
  matFboProjection = MatrixPerspective(90.0*DEG2RAD, 1.0, rlGetCullDistanceNear(), rlGetCullDistanceFar())
  rlSetUniformMatrix(shader.locs[SHADER_LOC_MATRIX_PROJECTION], matFboProjection)
  # Define view matrix for every side of the cubemap
  fboViews = [
    MatrixLookAt(Vector3.new( 0.0, 0.0, 0.0 ), Vector3.new(  1.0,  0.0,  0.0 ), Vector3.new( 0.0, -1.0,  0.0 )),
    MatrixLookAt(Vector3.new( 0.0, 0.0, 0.0 ), Vector3.new( -1.0,  0.0,  0.0 ), Vector3.new( 0.0, -1.0,  0.0 )),
    MatrixLookAt(Vector3.new( 0.0, 0.0, 0.0 ), Vector3.new(  0.0,  1.0,  0.0 ), Vector3.new( 0.0,  0.0,  1.0 )),
    MatrixLookAt(Vector3.new( 0.0, 0.0, 0.0 ), Vector3.new(  0.0, -1.0,  0.0 ), Vector3.new( 0.0,  0.0, -1.0 )),
    MatrixLookAt(Vector3.new( 0.0, 0.0, 0.0 ), Vector3.new(  0.0,  0.0,  1.0 ), Vector3.new( 0.0, -1.0,  0.0 )),
    MatrixLookAt(Vector3.new( 0.0, 0.0, 0.0 ), Vector3.new(  0.0,  0.0, -1.0 ), Vector3.new( 0.0, -1.0,  0.0 ))
  ]

  rlViewport(0, 0, size, size)   # Set viewport to current fbo dimensions

  # Activate and enable texture for drawing to cubemap faces
  rlActiveTextureSlot(0)
  rlEnableTexture(panorama.id)

  6.times do |i|
    # Set the view matrix for the current cube face
    rlSetUniformMatrix(shader.locs[SHADER_LOC_MATRIX_VIEW], fboViews[i])

    # Select the current cubemap face attachment for the fbo
    # WARNING: This function by default enables->attach->disables fbo!!!
    rlFramebufferAttach(fbo, cubemap.id, RL_ATTACHMENT_COLOR_CHANNEL0, RL_ATTACHMENT_CUBEMAP_POSITIVE_X + i, 0)
    rlEnableFramebuffer(fbo)

    # Load and draw a cube, it uses the current enabled texture
    rlClearScreenBuffers()
    rlLoadDrawCube()

    # ALTERNATIVE: Try to use internal batch system to draw the cube instead of rlLoadDrawCube
    # for some reason this method does not work, maybe due to cube triangles definition? normals pointing out?
    # TODO: Investigate this issue...
    #rlSetTexture(panorama.id) # WARNING: It must be called after enabling current framebuffer if using internal batch system!
    #rlClearScreenBuffers()
    #DrawCubeV(Vector3Zero(), Vector3One(), WHITE)
    #rlDrawRenderBatchActive()
  end

  #------------------------------------------------------------------------------------------
  # STEP 3: Unload framebuffer and reset state
  #------------------------------------------------------------------------------------------
  rlDisableShader()          # Unbind shader
  rlDisableTexture()         # Unbind texture
  rlDisableFramebuffer()     # Unbind framebuffer
  rlUnloadFramebuffer(fbo)   # Unload framebuffer (and automatically attached depth texture/renderbuffer)

  # Reset viewport dimensions to default
  rlViewport(0, 0, rlGetFramebufferWidth(), rlGetFramebufferHeight())
  rlEnableBackfaceCulling()
  #------------------------------------------------------------------------------------------

  cubemap.width = size
  cubemap.height = size
  cubemap.mipmaps = 1
  cubemap.format = format

  cubemap
end

camera = Camera3D.new
camera.position   = Vector3.new  1.0, 1.0, 1.0
camera.target     = Vector3.new  4.0, 1.0, 4.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load skybox model
cube = GenMeshCube(1.0, 1.0, 1.0)
skybox = LoadModelFromMesh(cube)

# Set this to true to use an HDR Texture
# NOTE: raylib must be built with HDR Support for this to work: SUPPORT_FILEFORMAT_HDR
#useHDR = false
useHDR = true
useHDRint = useHDR ? 1 : 0

# Load skybox shader and set required locations
# NOTE: Some locations are automatically set at shader loading
skybox.materials[0].shader = LoadShader(File.join(SHADER_DIR, "skybox.vs"),
                                        File.join(SHADER_DIR, "skybox.fs"))

SetShaderValue(skybox.materials[0].shader, GetShaderLocation(skybox.materials[0].shader, "environmentMap"), MATERIAL_MAP_CUBEMAP, SHADER_UNIFORM_INT)
SetShaderValue(skybox.materials[0].shader, GetShaderLocation(skybox.materials[0].shader, "doGamma" ), useHDRint, SHADER_UNIFORM_INT)
SetShaderValue(skybox.materials[0].shader, GetShaderLocation(skybox.materials[0].shader, "vflipped"), useHDRint, SHADER_UNIFORM_INT)

# Load cubemap shader and setup required shader locations
shdrCubemap = LoadShader(File.join(SHADER_DIR, "cubemap.vs"),
                         File.join(SHADER_DIR, "cubemap.fs"))

SetShaderValue(shdrCubemap, GetShaderLocation(shdrCubemap, "equirectangularMap"), 0, SHADER_UNIFORM_INT)

skyboxFileName = ''

if useHDR
  # Load HDR panorama (sphere) texture
  panorama = LoadTexture(File.join(RESOURCES_DIR, "dresden_square_2k.hdr"))

  # Generate cubemap (texture with 6 quads-cube-mapping) from panorama HDR texture
  # NOTE 1: New texture is generated rendering to texture, shader calculates the sphere->cube coordinates mapping
  # NOTE 2: It seems on some Android devices WebGL, fbo does not properly support a FLOAT-based attachment,
  # despite texture can be successfully created.. so using PIXELFORMAT_UNCOMPRESSED_R8G8B8A8 instead of PIXELFORMAT_UNCOMPRESSED_R32G32B32A32
  skybox.materials[0].maps[MATERIAL_MAP_CUBEMAP].texture = genTextureCubemap(shdrCubemap, panorama, 1024, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8)

  UnloadTexture(panorama)    # Texture not required anymore, cubemap already generated
else
  # TODO: WARNING: On PLATFORM_WEB it requires a big amount of memory to process input image
  # and generate the required cubemap image to be passed to rlLoadTextureCubemap()
  image = LoadImage(File.join(RESOURCES_DIR, "skybox.png"))
  skybox.materials[0].maps[MATERIAL_MAP_CUBEMAP].texture = LoadTextureCubemap(image, CUBEMAP_LAYOUT_AUTO_DETECT)
  UnloadImage(image)
end

DisableCursor()        # Limit cursor to relative movement inside the window

SetTargetFPS(60)

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FIRST_PERSON)

  skyboxFileName = ''

  # Load new cubemap texture on drag&drop
  if IsFileDropped()
    droppedFiles = LoadDroppedFiles()

    if droppedFiles.count == 1        #  Only support one file dropped
      if IsFileExtension(droppedFiles.paths[0], ".png;.jpg;.hdr;.bmp;.tga")
        # Unload current cubemap texture to load new one
        UnloadTexture(skybox.materials[0].maps[MATERIAL_MAP_CUBEMAP].texture)

        if useHDR
          # Load HDR panorama (sphere) texture
          panorama = LoadTexture(skybox_filenamexs)

          # Generate cubemap from panorama texture
          skybox.materials[0].maps[MATERIAL_MAP_CUBEMAP].texture = GenTextureCubemap(shdrCubemap, panorama, 1024, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8)

          UnloadTexture(panorama)    # Texture not required anymore, cubemap already generated
        else
          image = LoadImage(droppedFiles.paths[0])
          skybox.materials[0].maps[MATERIAL_MAP_CUBEMAP].texture = LoadTextureCubemap(image, CUBEMAP_LAYOUT_AUTO_DETECT)
          UnloadImage(image)
        end

        skyboxFileName = droppedFiles.paths[0]
      end
    end

    UnloadDroppedFiles(droppedFiles)    # Unload filepaths from memory
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      # We are inside the cube, we need to disable backface culling!
      rlDisableBackfaceCulling()
      rlDisableDepthMask()
      DrawModel(skybox, Vector3.zero, 1.0, WHITE)
      rlEnableBackfaceCulling()
      rlEnableDepthMask()

      DrawGrid(10, 1.0)

    end

    if useHDR
      DrawText(TextFormat("Panorama image from hdrihaven.com: %s", GetFileName(skyboxFileName)), 10, GetScreenHeight() - 20, 10, BLACK)
    else
      DrawText(TextFormat(": %s", GetFileName(skyboxFileName)), 10, GetScreenHeight() - 20, 10, BLACK)
    end

    DrawFPS(10, 10)
  end
end

UnloadShader(skybox.materials[0].shader)
UnloadTexture(skybox.materials[0].maps[MATERIAL_MAP_CUBEMAP].texture)

UnloadModel(skybox)

CloseWindow()
