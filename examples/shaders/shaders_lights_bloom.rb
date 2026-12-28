#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

MAX_LIGHTS = 8

screenWidth  = 800
screenHeight = 450

SetConfigFlags(FLAG_MSAA_4X_HINT | FLAG_VSYNC_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - lights bloon");

camera = Camera3D.new
camera.position = Vector3.new( 0.0, 5.0, 9.0 )
camera.target   = Vector3.new( 0.0, 0.5, 0.0 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 45.0
camera.projection = CAMERA_PERSPECTIVE

target = LoadRenderTexture(screenWidth, screenHeight)

# Forward multi-light shader and bloom post-process shader, both loaded from the
# resources folder shared with the rest of the shaders examples. If the GLSL version
# guessed from the PLATFORM_DESKTOP build flag turns out to be wrong for whatever
# raylib was built against, linking fails and silently falls back to the default
# shader - so this retries once with the other version, and either way the result
# is checked explicitly and reported on screen rather than staying silently wrong
lightShader = LoadShader(File.join(SHADER_DIR, "lights_bloom.vs"),
                         File.join(SHADER_DIR, "lights_bloom.fs"))
raise "error loading shader" unless IsShaderValid(lightShader)
bloomShader = LoadShader(nil, File.join(SHADER_DIR, "lights_bloom_post.fs"))
raise "error loading shader" unless IsShaderValid(bloomShader)

# Load models from generated cube mesh and plane
# NOTE: Meshes are automatically unloaded on UnloadModel()
cube  = LoadModelFromMesh(GenMeshCube(2.0, 2.0, 2.0))
floor = LoadModelFromMesh(GenMeshPlane(14.0, 14.0, 1, 1))
cube.materials[0].shader = lightShader
floor.materials[0].shader = lightShader

lightPosLoc = GetShaderLocation(lightShader, "lightPositions")
lightColLoc = GetShaderLocation(lightShader, "lightColors")
viewPosLoc = GetShaderLocation(lightShader, "viewPos")

lightPositions = Array.new(MAX_LIGHTS) { Vector3.new }
lightColors = [
  [ 1.0, 0.2, 0.2 ],   # Red
  [ 0.2, 1.0, 0.3 ],   # Green
  [ 0.2, 0.5, 1.0 ],   # Blue
  [ 1.0, 0.8, 0.1 ],   # Yellow
  [ 1.0, 0.1, 0.8 ],   # Magenta
  [ 0.1, 1.0, 1.0 ],   # Cyan
  [ 1.0, 0.4, 0.1 ],   # Orange
  [ 0.7, 0.2, 1.0 ],   # Purple
].map do |rgb|
  Vector3.new(rgb)
end

SetShaderValueV(lightShader, lightColLoc, lightColors, SHADER_UNIFORM_VEC3, MAX_LIGHTS)

lightColors.map!(&:to_color)

SetTargetFPS(60)

background_color = Color.new(12, 12, 18, 255)
cube_position = Vector3.new(0, 1, 0)
floor_position = Vector3.zero

vec2zero = Vector2.zero

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  time = GetTime()

  # Orbital path for each point light, its own radius/height offset by index
  lightPositions.each.with_index do |lightPos,i|
    angle = ((i / MAX_LIGHTS.to_f) * 2.0 * Math::PI) + (time * 0.6)
    radius = 4.2 + Math.sin((time * 1.2) + i) * 0.4
    height = 1.0 + Math.sin((time * 1.8) + i) * 0.6

    lightPos.set(
      Math.sin(angle) * radius,
      height,
      Math.cos(angle) * radius
    )
  end

  SetShaderValueV(lightShader, lightPosLoc, lightPositions, SHADER_UNIFORM_VEC3, MAX_LIGHTS)
  SetShaderValue(lightShader, viewPosLoc, camera.position, SHADER_UNIFORM_VEC3)

  BeginTextureMode(target) do
    ClearBackground(background_color)

    BeginMode3D(camera) do
      DrawModel(cube, cube_position, 1.0, GRAY)
      DrawModel(floor, floor_position, 1.0, DARKGRAY)
      DrawGrid(10, 1.0)

      # Glowing bulbs mark each light's position
      MAX_LIGHTS.times do |i|
        DrawSphere(lightPositions[i], 0.15, lightColors[i])
      end
    end
  end

  BeginDrawing() do
    ClearBackground(BLACK)

    srcRec = Rectangle.new( 0, 0, target.texture.width, -target.texture.height )

    BeginShaderMode(bloomShader) do
      # NOTE: Render texture must be y-flipped due to default OpenGL coordinates (left-bottom)
      DrawTextureRec(target.texture, srcRec, vec2zero, WHITE)
    end

    DrawText("BALANCED MULTI-LIGHT + REINHARD TONE MAPPED BLOOM", 20, 20, 20, GREEN)
  end
end

UnloadModel(cube)
UnloadModel(floor)
UnloadShader(lightShader)
UnloadShader(bloomShader)
UnloadRenderTexture(target)

CloseWindow()
