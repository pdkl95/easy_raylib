#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

pointsOfInterest = [
  [ -0.348827,  0.607167 ],
  [ -0.786268,  0.169728 ],
  [ -0.8,       0.156    ],
  [  0.285,     0.0      ],
  [ -0.835,    -0.2321   ],
  [ -0.70176,  -0.3842   ]
]

screenWidth  = 800
screenHeight = 450

zoomSpeed = 1.01
offsetSpeedMul = 2.0

startingZoom = 0.75

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - julia set");

shader = LoadShader(nil, File.join(SHADER_DIR, "julia_set.fs"))
raise "error loading shader" unless IsShaderValid(shader)

target = LoadRenderTexture(GetScreenWidth(), GetScreenHeight())

c = pointsOfInterest.first.dup

offset = [ 0.0, 0.0 ]
zoom = startingZoom

cLoc = GetShaderLocation(shader, "c")
zoomLoc = GetShaderLocation(shader, "zoom")
offsetLoc = GetShaderLocation(shader, "offset")

SetShaderValue(shader, cLoc, c, SHADER_UNIFORM_VEC2)
SetShaderValue(shader, zoomLoc, zoom, SHADER_UNIFORM_FLOAT)
SetShaderValue(shader, offsetLoc, offset, SHADER_UNIFORM_VEC2)

incrementSpeed = 0
showCintrols = true

SetTargetFPS(60)

zero_vec2 = Vector2.zero

until WindowShouldClose()
  updateShader = false;

  if (IsKeyPressed(KEY_ONE) ||
      IsKeyPressed(KEY_TWO) ||
      IsKeyPressed(KEY_THREE) ||
      IsKeyPressed(KEY_FOUR) ||
      IsKeyPressed(KEY_FIVE) ||
      IsKeyPressed(KEY_SIX))
    interestIndex = 0

    if    IsKeyPressed(KEY_ONE)   then c = pointsOfInterest[0].dup
    elsif IsKeyPressed(KEY_TWO)   then c = pointsOfInterest[1].dup
    elsif IsKeyPressed(KEY_THREE) then c = pointsOfInterest[2].dup
    elsif IsKeyPressed(KEY_FOUR)  then c = pointsOfInterest[3].dup
    elsif IsKeyPressed(KEY_FIVE)  then c = pointsOfInterest[4].dup
    elsif IsKeyPressed(KEY_SIX)   then c = pointsOfInterest[5].dup
    end

    SetShaderValue(shader, cLoc, c, SHADER_UNIFORM_VEC2)
  end

  if IsKeyPressed(KEY_R)
    zoom = startingZoom
    offset[0] = 0.0
    offset[1] = 0.0
    SetShaderValue(shader, zoomLoc, zoom, SHADER_UNIFORM_FLOAT)
    SetShaderValue(shader, offsetLoc, offset, SHADER_UNIFORM_VEC2)
  end

  incrementSpeed = 0 if IsKeyPressed(KEY_SPACE)
  showControls = !showControls if IsKeyPressed(KEY_F1)

  if IsKeyPressed(KEY_RIGHT)
    incrementSpeed += 1
  elsif IsKeyPressed(KEY_LEFT)
    incrementSpeed -= 1
  end

  if IsMouseButtonDown(MOUSE_BUTTON_LEFT) || IsMouseButtonDown(MOUSE_BUTTON_RIGHT)
    zoom *= IsMouseButtonDown(MOUSE_BUTTON_LEFT) ? zoomSpeed : 1.0/zoomSpeed

    mousePos = GetMousePosition()
    offsetVelocity = Vector2.new(
      (mousePos.x / screenWidth.to_f  - 0.5) * offsetSpeedMul / zoom,
      (mousePos.y / screenHeight.to_f - 0.5) * offsetSpeedMul / zoom
    )

    offset[0] += GetFrameTime() * offsetVelocity.x
    offset[1] += GetFrameTime() * offsetVelocity.y

    SetShaderValue(shader, zoomLoc, zoom, SHADER_UNIFORM_FLOAT)
    SetShaderValue(shader, offsetLoc, offset, SHADER_UNIFORM_VEC2)
  end

  dc = GetFrameTime() * incrementSpeed.to_f * 0.0005
  c[0] += dc
  c[1] += dc
  SetShaderValue(shader, cLoc, c, SHADER_UNIFORM_VEC2)

  BeginTextureMode(target) do
    ClearBackground(BLACK)
    DrawRectangle(0, 0, GetScreenWidth(), GetScreenHeight(), BLACK);
  end

  BeginDrawing() do
    ClearBackground(BLACK)

    BeginShaderMode(shader) do
      DrawTextureEx(target.texture, zero_vec2, 0.0, 1.0, WHITE)
    end

    if showControls
      DrawText("Press Mouse buttons right/left to zoom in/out and move", 10, 15, 10, RAYWHITE)
      DrawText("Press KEY_F1 to toggle these controls", 10, 30, 10, RAYWHITE)
      DrawText("Press KEYS [1 - 6] to change point of interest", 10, 45, 10, RAYWHITE)
      DrawText("Press KEY_LEFT | KEY_RIGHT to change speed", 10, 60, 10, RAYWHITE)
      DrawText("Press KEY_SPACE to stop movement animation", 10, 75, 10, RAYWHITE)
      DrawText("Press KEY_R to recenter the camera", 10, 90, 10, RAYWHITE)
    end
  end
end

UnloadShader(shader)
UnloadRenderTexture(target)
CloseWindow()

