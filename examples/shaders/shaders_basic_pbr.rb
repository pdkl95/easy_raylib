#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
MODELS_DIR = File.join(RESOURCES_DIR, 'models')
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

require_relative '../lib/rlights'

MAX_LIGHTS = 4

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - basic pbr")

camera = Camera3D.new
camera.position   = Vector3.new  2.0, 2.0, 6.0
camera.target     = Vector3.new  0.0, 0.5, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load PBR shader and setup all required locations
shader = LoadShader(File.join(SHADER_DIR, "pbr.vs"),
                    File.join(SHADER_DIR, "pbr.fs"))
shader.locs[SHADER_LOC_MAP_ALBEDO] = GetShaderLocation(shader, "albedoMap")
# WARNING: Metalness, roughness, and ambient occlusion are all packed into a MRA texture
# They are passed as to the SHADER_LOC_MAP_METALNESS location for convenience,
# shader already takes care of it accordingly
shader.locs[SHADER_LOC_MAP_METALNESS] = GetShaderLocation(shader, "mraMap")
shader.locs[SHADER_LOC_MAP_NORMAL] = GetShaderLocation(shader, "normalMap")
# WARNING: Similar to the MRA map, the emissive map packs different information
# into a single texture: it stores height and emission data
# It is binded to SHADER_LOC_MAP_EMISSION location an properly processed on shader
shader.locs[SHADER_LOC_MAP_EMISSION] = GetShaderLocation(shader, "emissiveMap")
shader.locs[SHADER_LOC_COLOR_DIFFUSE] = GetShaderLocation(shader, "albedoColor")

# Setup additional required shader locations, including lights data
shader.locs[SHADER_LOC_VECTOR_VIEW] = GetShaderLocation(shader, "viewPos")
lightCountLoc = GetShaderLocation(shader, "numOfLights")
maxLightCount = MAX_LIGHTS
SetShaderValue(shader, lightCountLoc, maxLightCount, SHADER_UNIFORM_INT)

# Setup ambient color and intensity parameters
ambientIntensity = 0.02
ambientColor = Color.new( 26, 32, 135, 255 )
ambientColorNormalized = ambientColor.normalize
SetShaderValue(shader, GetShaderLocation(shader, "ambientColor"), ambientColorNormalized, SHADER_UNIFORM_VEC3)
SetShaderValue(shader, GetShaderLocation(shader, "ambient"), ambientIntensity, SHADER_UNIFORM_FLOAT)

# Get location for shader parameters that can be modified in real time
metallicValueLoc = GetShaderLocation(shader, "metallicValue")
roughnessValueLoc = GetShaderLocation(shader, "roughnessValue")
emissiveIntensityLoc = GetShaderLocation(shader, "emissivePower")
emissiveColorLoc = GetShaderLocation(shader, "emissiveColor")
textureTilingLoc = GetShaderLocation(shader, "tiling")

# Load old car model using PBR maps and shader
# WARNING: We know this model consists of a single model.meshes[0] and
# that model.materials[0] is by default assigned to that mesh
# There could be more complex models consisting of multiple meshes and
# multiple materials defined for those meshes... but always 1 mesh = 1 material
car = LoadModel(File.join(MODELS_DIR, "old_car_new.glb"))

# Assign already setup PBR shader to model.materials[0], used by models.meshes[0]
car.materials[0].shader = shader

# Setup materials[0].maps default parameters
car.materials[0].maps[MATERIAL_MAP_ALBEDO].color = WHITE;
car.materials[0].maps[MATERIAL_MAP_METALNESS].value = 1.0
car.materials[0].maps[MATERIAL_MAP_ROUGHNESS].value = 0.0
car.materials[0].maps[MATERIAL_MAP_OCCLUSION].value = 1.0
car.materials[0].maps[MATERIAL_MAP_EMISSION].color = Color.new( 255, 162, 0, 255 )

# Setup materials[0].maps default textures
car.materials[0].maps[MATERIAL_MAP_ALBEDO].texture = LoadTexture(File.join(RESOURCES_DIR, "old_car_d.png"))
car.materials[0].maps[MATERIAL_MAP_METALNESS].texture = LoadTexture(File.join(RESOURCES_DIR, "old_car_mra.png"))
car.materials[0].maps[MATERIAL_MAP_NORMAL].texture = LoadTexture(File.join(RESOURCES_DIR, "old_car_n.png"))
car.materials[0].maps[MATERIAL_MAP_EMISSION].texture = LoadTexture(File.join(RESOURCES_DIR, "old_car_e.png"))

# Load floor model mesh and assign material parameters
# NOTE: A basic plane shape can be generated instead of being loaded from a model file
floor = LoadModel(File.join(MODELS_DIR, "plane.glb"))
#floorMesh = GenMeshPlane(10, 10, 10, 10)
#GenMeshTangents(floorMesh)      # TODO: Review tangents generation
#floor = LoadModelFromMesh(floorMesh)

# Assign material shader for our floor model, same PBR shader
floor.materials[0].shader = shader

floor.materials[0].maps[MATERIAL_MAP_ALBEDO].color = WHITE
floor.materials[0].maps[MATERIAL_MAP_METALNESS].value = 0.8
floor.materials[0].maps[MATERIAL_MAP_ROUGHNESS].value = 0.1
floor.materials[0].maps[MATERIAL_MAP_OCCLUSION].value = 1.0
floor.materials[0].maps[MATERIAL_MAP_EMISSION].color = BLACK

floor.materials[0].maps[MATERIAL_MAP_ALBEDO].texture = LoadTexture(File.join(RESOURCES_DIR, "road_a.png"))
floor.materials[0].maps[MATERIAL_MAP_METALNESS].texture = LoadTexture(File.join(RESOURCES_DIR, "road_mra.png"))
floor.materials[0].maps[MATERIAL_MAP_NORMAL].texture = LoadTexture(File.join(RESOURCES_DIR, "road_n.png"))

# Models texture tiling parameter can be stored in the Material struct if required (CURRENTLY NOT USED)
# NOTE: Material.params[4] are available for generic parameters storage (float)
carTextureTiling = Vector2.new( 0.5, 0.5 )
floorTextureTiling = Vector2.new( 0.5, 0.5 )

# Create some lights
lights = [
  Light.new(Light::POINT, Vector3.new( -1.0, 1.0, -2.0 ), Vector3.new( 0.0, 0.0, 0.0 ), YELLOW, shader, 4.0),
  Light.new(Light::POINT, Vector3.new(  2.0, 1.0,  1.0 ), Vector3.new( 0.0, 0.0, 0.0 ), GREEN, shader, 3.3),
  Light.new(Light::POINT, Vector3.new( -2.0, 1.0,  1.0 ), Vector3.new( 0.0, 0.0, 0.0 ), RED, shader, 8.3),
  Light.new(Light::POINT, Vector3.new(  1.0, 1.0, -2.0 ), Vector3.new( 0.0, 0.0, 0.0 ), BLUE, shader, 2.0)
]

# Setup material texture maps usage in shader
# NOTE: By default, the texture maps are always used
usage = 1
SetShaderValue(shader, GetShaderLocation(shader, "useTexAlbedo"), usage, SHADER_UNIFORM_INT)
SetShaderValue(shader, GetShaderLocation(shader, "useTexNormal"), usage, SHADER_UNIFORM_INT)
SetShaderValue(shader, GetShaderLocation(shader, "useTexMRA"), usage, SHADER_UNIFORM_INT)
SetShaderValue(shader, GetShaderLocation(shader, "useTexEmissive"), usage, SHADER_UNIFORM_INT)

SetTargetFPS(60)

vec3zero = Vector3.zero

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Update the shader with the camera view vector (points towards { 0.0f, 0.0f, 0.0f })
  SetShaderValue(shader, shader.locs[SHADER_LOC_VECTOR_VIEW], camera.position, SHADER_UNIFORM_VEC3)

  # Check key inputs to enable/disable lights
  if IsKeyPressed(KEY_ONE)   then lights[2].enabled = !lights[2].enabled end
  if IsKeyPressed(KEY_TWO)   then lights[1].enabled = !lights[1].enabled end
  if IsKeyPressed(KEY_THREE) then lights[3].enabled = !lights[3].enabled end
  if IsKeyPressed(KEY_FOUR)  then lights[0].enabled = !lights[0].enabled end

  # Update light values on shader (actually, only enable/disable them)
  lights.each do |light|
    light.update! shader
  end

  BeginDrawing() do
    ClearBackground(BLACK)

    BeginMode3D(camera) do
      # Set floor model texture tiling and emissive color parameters on shader
      SetShaderValue(shader, textureTilingLoc, floorTextureTiling, SHADER_UNIFORM_VEC2)
      floorEmissiveColor = ColorNormalize(floor.materials[0].maps[MATERIAL_MAP_EMISSION].color)
      SetShaderValue(shader, emissiveColorLoc, floorEmissiveColor, SHADER_UNIFORM_VEC4)

      # Set floor metallic and roughness values
      SetShaderValue(shader, metallicValueLoc, floor.materials[0].maps[MATERIAL_MAP_METALNESS].value, SHADER_UNIFORM_FLOAT)
      SetShaderValue(shader, roughnessValueLoc, floor.materials[0].maps[MATERIAL_MAP_ROUGHNESS].value, SHADER_UNIFORM_FLOAT)

      DrawModel(floor, vec3zero, 5.0, WHITE)   # Draw floor model

      # Set old car model texture tiling, emissive color and emissive intensity parameters on shader
      SetShaderValue(shader, textureTilingLoc, carTextureTiling, SHADER_UNIFORM_VEC2)
      carEmissiveColor = ColorNormalize(car.materials[0].maps[MATERIAL_MAP_EMISSION].color)
      SetShaderValue(shader, emissiveColorLoc, carEmissiveColor, SHADER_UNIFORM_VEC4)
      emissiveIntensity = 0.01
      SetShaderValue(shader, emissiveIntensityLoc, emissiveIntensity, SHADER_UNIFORM_FLOAT)

      # Set old car metallic and roughness values
      SetShaderValue(shader, metallicValueLoc, car.materials[0].maps[MATERIAL_MAP_METALNESS].value, SHADER_UNIFORM_FLOAT)
      SetShaderValue(shader, roughnessValueLoc, car.materials[0].maps[MATERIAL_MAP_ROUGHNESS].value, SHADER_UNIFORM_FLOAT)

      DrawModel(car, vec3zero, 0.25, WHITE)   # Draw car model

      # Draw spheres to show the lights positions
      lights.each do |light|
        if light.enabled
          DrawSphereEx(light.position, 0.2, 8, 8, light.color)
        else
          DrawSphereWires(light.position, 0.2, 8, 8, ColorAlpha(light.color, 0.3))
        end
      end
    end

    DrawText("Toggle lights: [1][2][3][4]", 10, 40, 20, LIGHTGRAY)

    DrawText("(c) Old Rusty Car model by Renafox (https://skfb.ly/LxRy)", screenWidth - 320, screenHeight - 20, 10, LIGHTGRAY)

    DrawFPS(10, 10)
  end
end

# Unbind (disconnect) shader from car.material[0]
# to avoid UnloadMaterial() trying to unload it automatically
car.materials[0].shader.id = rlGetShaderIdDefault()
UnloadMaterial(car.materials[0])
car.materials[0].maps = nil
UnloadModel(car)

floor.materials[0].shader.id = rlGetShaderIdDefault()
UnloadMaterial(floor.materials[0])
floor.materials[0].maps = nil
UnloadModel(floor)

UnloadShader(shader)

CloseWindow()
