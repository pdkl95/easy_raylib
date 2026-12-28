#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

MAP_SIZE = 16

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - lightmap rendering")

# Define the camera to look into our 3d world
camera = Camera3D.new
camera.position   = Vector3.new( 4.0, 6.0, 8.0 )    # Camera position
camera.target     = Vector3.new( 0.0, 0.0, 0.0 )    # Camera looking at point
camera.up         = Vector3.new( 0.0, 1.0, 0.0 )    # Camera up vector (rotation towards target)
camera.fovy       = 45.0                            # Camera field-of-view Y
camera.projection = CAMERA_PERSPECTIVE              # Camera projection type

mesh = GenMeshPlane(MAP_SIZE, MAP_SIZE, 1, 1)

# GenMeshPlane doesn't generate texcoords2 so we will upload them separately
# RUBY NOTE: creating a CArray, which is a c-style array in a contiguous block of memory. 
#mesh.texcoords2 = (float *)RL_MALLOC(mesh.vertexCount*2*sizeof(float));
mesh.texcoords2 = CArray::Float.create(mesh.vertexCount * 2)

# X                         # Y
mesh.texcoords2[0] = 0.0 ;  mesh.texcoords2[1] = 0.0
mesh.texcoords2[2] = 1.0 ;  mesh.texcoords2[3] = 0.0
mesh.texcoords2[4] = 0.0 ;  mesh.texcoords2[5] = 1.0
mesh.texcoords2[6] = 1.0 ;  mesh.texcoords2[7] = 1.0

# Load a new texcoords2 attributes buffer
mesh.vboId[SHADER_LOC_VERTEX_TEXCOORD02] = rlLoadVertexBuffer(mesh.texcoords2,
                                                              mesh.vertexCount * 2 * mesh.texcoords2.element_size,
                                                              false);
rlEnableVertexArray(mesh.vaoId)

# Index 5 is for texcoords2
rlSetVertexAttribute(5, 2, RL_FLOAT, 0, 0, 0)
rlEnableVertexAttribute(5)
rlDisableVertexArray()

# Load lightmap shader
shader = LoadShader(File.join(SHADER_DIR, "lightmap.vs"),
                    File.join(SHADER_DIR, "lightmap.fs"))

texture = LoadTexture(File.join(RESOURCES_DIR, "cubicmap_atlas.png"))
light   = LoadTexture(File.join(RESOURCES_DIR, "spark_flame.png"))

GenTextureMipmaps(texture)
SetTextureFilter(texture, TEXTURE_FILTER_TRILINEAR)

lightmap = LoadRenderTexture(MAP_SIZE, MAP_SIZE)

material = LoadMaterialDefault().dup
material.shader = shader
material.maps[MATERIAL_MAP_ALBEDO].texture = texture
material.maps[MATERIAL_MAP_METALNESS].texture = lightmap.texture

# Drawing to lightmap
BeginTextureMode(lightmap) do
  ClearBackground(BLACK)

  BeginBlendMode(BLEND_ADDITIVE) do
    DrawTexturePro(
      light,
      Rectangle.new( 0, 0, light.width, light.height ),
      Rectangle.new( 0, 0, 2.0*MAP_SIZE, 2.0*MAP_SIZE ),
      Vector2.new( MAP_SIZE, MAP_SIZE ),
      0.0,
      RED
    )
    DrawTexturePro(
      light,
      Rectangle.new( 0, 0, light.width, light.height ),
      Rectangle.new( MAP_SIZE*0.8, MAP_SIZE/2.0, 2.0*MAP_SIZE, 2.0*MAP_SIZE ),
      Vector2.new( MAP_SIZE, MAP_SIZE ),
      0.0,
      BLUE
    )
    DrawTexturePro(
      light,
      Rectangle.new( 0, 0, light.width, light.height ),
      Rectangle.new( MAP_SIZE*0.8, MAP_SIZE*0.8, MAP_SIZE, MAP_SIZE ),
      Vector2.new( MAP_SIZE/2.0, MAP_SIZE/2.0 ),
      0.0,
      GREEN
    )
  end
end

# NOTE: To enable trilinear filtering we need mipmaps available for texture
GenTextureMipmaps(lightmap.texture)
SetTextureFilter(lightmap.texture, TEXTURE_FILTER_TRILINEAR)

SetTargetFPS(60)

lightmap_src_rec = Rectangle.new( 0, 0, -MAP_SIZE, -MAP_SIZE )
lightmap_dst_rec = Rectangle.new( GetRenderWidth() - MAP_SIZE*8 - 10, 10, MAP_SIZE*8, MAP_SIZE*8 )

vec2zero = Vector2.zero

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawMesh(mesh, material, MatrixIdentity())
    end

    DrawTexturePro(lightmap.texture, lightmap_src_rec, lightmap_dst_rec, vec2zero, 0.0, WHITE)

    DrawText("LIGHTMAP: %ix%i pixels" % [MAP_SIZE, MAP_SIZE], GetRenderWidth() - 130, 20 + MAP_SIZE*8, 10, GREEN)

    DrawFPS(10, 10)
  end
end

UnloadMesh(mesh)
UnloadShader(shader)
UnloadTexture(texture)
UnloadTexture(light)

CloseWindow()
