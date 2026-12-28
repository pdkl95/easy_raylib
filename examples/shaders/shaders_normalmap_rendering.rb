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

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - normalmap rendering")

camera = Camera3D.new
camera.position = Vector3.new( 0.0, 2.0, -4.0 )
camera.target   = Vector3.new( 0.0, 0.0, 0.0 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy     = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load basic normal map lighting shader
shader = LoadShader(File.join(SHADER_DIR, "normalmap.vs"),
                    File.join(SHADER_DIR, "normalmap.fs"))

# Get some required shader locations
shader.locs[SHADER_LOC_MAP_NORMAL] = GetShaderLocation(shader, "normalMap")
shader.locs[SHADER_LOC_VECTOR_VIEW] = GetShaderLocation(shader, "viewPos")

# NOTE: "matModel" location name is automatically assigned on shader loading,
# no need to get the location again if using that uniform name
# shader.locs[SHADER_LOC_MATRIX_MODEL] = GetShaderLocation(shader, "matModel")

# This example uses just 1 point light
lightPosition = Vector3.new( 0.0, 1.0, 0.0 )
lightPosLoc = GetShaderLocation(shader, "lightPos")

# Load a plane model that has proper normals and tangents
plane = LoadModel(File.join(MODELS_DIR, "plane.glb"))

# Set the plane model's shader and texture maps
plane.materials[0].shader = shader
plane.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture = LoadTexture(File.join(RESOURCES_DIR, "tiles_diffuse.png"))
plane.materials[0].maps[MATERIAL_MAP_NORMAL].texture = LoadTexture(File.join(RESOURCES_DIR, "tiles_normal.png"))

# Generate Mipmaps and use TRILINEAR filtering to help with texture aliasing
GenTextureMipmaps(plane.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture)
GenTextureMipmaps(plane.materials[0].maps[MATERIAL_MAP_NORMAL].texture)

SetTextureFilter(plane.materials[0].maps[MATERIAL_MAP_DIFFUSE].texture, TEXTURE_FILTER_TRILINEAR)
SetTextureFilter(plane.materials[0].maps[MATERIAL_MAP_NORMAL].texture, TEXTURE_FILTER_TRILINEAR)

# Specular exponent AKA shininess of the material
specularExponent = 8.0
specularExponentLoc = GetShaderLocation(shader, "specularExponent")

# Allow toggling the normal map on and off for comparison purposes
useNormalMap = 1
useNormalMapLoc = GetShaderLocation(shader, "useNormalMap")

SetTargetFPS(60)

step_W = Vector3.new( 0.0, 0.0, 1.0 )
step_S = Vector3.new( 0.0, 0.0, -1.0 )
step_D = Vector3.new( -1.0, 0.0, 1.0 )
step_A = Vector3.new( 1.0, 0.0, 0.0 )

vec3zero = Vector3.zero
  
until WindowShouldClose()
  # Move the light around on the X and Z axis using WASD keys
  
  direction = Vector3.zero
  direction += step_W if IsKeyDown(KEY_W)
  direction += step_S if IsKeyDown(KEY_S)
  direction += step_D if IsKeyDown(KEY_D)
  direction += step_A  if IsKeyDown(KEY_A)

  direction = direction.normalize
  lightPosition += Vector3Scale(direction, GetFrameTime()*3.0)

  # Increase/Decrease the specular exponent(shininess)
  if IsKeyDown(KEY_UP)
    specularExponent = Clamp(specularExponent + 40.0*GetFrameTime(), 2.0, 128.0)
  end
  if IsKeyDown(KEY_DOWN)
    specularExponent = Clamp(specularExponent - 40.0*GetFrameTime(), 2.0, 128.0)
  end

  # Toggle normal map on and off
  useNormalMap = 1 - useNormalMap if IsKeyPressed(KEY_N)

  # Spin plane model at a constant rate
  plane.transform = MatrixRotateY(GetTime().to_f*0.5)

  # Update shader values
  SetShaderValue(shader, lightPosLoc, lightPosition, SHADER_UNIFORM_VEC3)

  SetShaderValue(shader, shader.locs[SHADER_LOC_VECTOR_VIEW], camera.position, SHADER_UNIFORM_VEC3)

  SetShaderValue(shader, specularExponentLoc, specularExponent, SHADER_UNIFORM_FLOAT)

  SetShaderValue(shader, useNormalMapLoc, useNormalMap, SHADER_UNIFORM_INT)


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      BeginShaderMode(shader) do
        DrawModel(plane, vec3zero, 2.0, WHITE)
      end

      # Draw sphere to show light position
      DrawSphereWires(lightPosition, 0.2, 8, 8, ORANGE)
    end

    textColor = (useNormalMap) ? DARKGREEN : RED
    toggleStr = (useNormalMap) ? "On" : "Off"
    DrawText("Use key [N] to toggle normal map: %s" % toggleStr, 10, 10, 10, textColor)

    yOffset = 24
    DrawText("Use keys [W][A][S][D] to move the light", 10, 10 + yOffset*1, 10, BLACK)
    DrawText("Use keys [Up][Down] to change specular exponent", 10, 10 + yOffset*2, 10, BLACK)
    DrawText("Specular Exponent: %.2f" % specularExponent, 10, 10 + yOffset*3, 10, BLUE)

    DrawFPS(screenWidth - 90, 10)
  end
end

UnloadShader(shader)
UnloadModel(plane)

CloseWindow()
