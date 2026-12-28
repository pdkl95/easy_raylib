#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")


pointsOfInterest = [
  [ -1.76826775,   -0.00422996283, 28435.9238  ],
  [  0.322004497,  -0.0357099883,  56499.7266  ],
  [ -0.748880744,  -0.0562955774,   9237.59082 ],
  [ -1.78385007,   -0.0156200649,  14599.5283  ],
  [ -0.0985441282, -0.924688697,   26259.8535  ],
  [  0.317785531,  -0.0322612226,  29297.9258  ]
]

screenWidth  = 800
screenHeight = 450

zoomSpeed = 1.01
offsetSpeedMul = 2.0

startingZoom = 0.6
startingOffset = [ -0.5, 0.0 ]

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "raylib [shaders] example - mandelbrot set");

shader = LoadShader(nil, File.join(SHADER_DIR, "mandelbrot_set.fs"))
raise "error loading shader" unless IsShaderValid(shader)
target = LoadRenderTexture(GetScreenWidth(), GetScreenHeight())

offset = startingOffset.dup
zoom = startingZoom

maxIterations = 1333
#maxIterations = 43

maxIterationsMultiplier = 166.5
#maxIterationsMultiplier = 22.0f

zoomLoc = GetShaderLocation(shader, "zoom")
offsetLoc = GetShaderLocation(shader, "offset")
maxIterationsLoc = GetShaderLocation(shader, "maxIterations")

SetShaderValue(shader, zoomLoc, zoom, SHADER_UNIFORM_FLOAT)
SetShaderValue(shader, offsetLoc, offset, SHADER_UNIFORM_VEC2)
SetShaderValue(shader, maxIterationsLoc, maxIterations, SHADER_UNIFORM_INT)

showControls = true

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

    if      IsKeyPressed(KEY_ONE) then interestIndex = 0
    elsif IsKeyPressed(KEY_TWO)   then interestIndex = 1
    elsif IsKeyPressed(KEY_THREE) then interestIndex = 2
    elsif IsKeyPressed(KEY_FOUR)  then interestIndex = 3
    elsif IsKeyPressed(KEY_FIVE)  then interestIndex = 4
    elsif IsKeyPressed(KEY_SIX)   then interestIndex = 5
    end

    offset[0] = pointsOfInterest[interestIndex][0]
    offset[1] = pointsOfInterest[interestIndex][1]
    zoom = pointsOfInterest[interestIndex][2]
    updateShader = true;
  end

  if IsKeyPressed(KEY_R)
    offset[0] = startingOffset[0]
    offset[1] = startingOffset[1]
    zoom = startingZoom
    updateShader = true
  end

  showControls = !showControls if IsKeyPressed(KEY_F1)

  if IsKeyPressed(KEY_UP)
    maxIterationsMultiplier *= 1.4
    updateShader = true
  elsif IsKeyPressed(KEY_DOWN)
    maxIterationsMultiplier /= 1.4
    updateShader = true
  end

  if IsMouseButtonDown(MOUSE_BUTTON_LEFT) || IsMouseButtonDown(MOUSE_BUTTON_RIGHT)
    zoom *= if IsMouseButtonDown(MOUSE_BUTTON_LEFT)
              zoomSpeed
            else
              1.0 / zoomSpeed
            end

    mousePos = GetMousePosition()
    offsetVelocity = Vector2.new
    offsetVelocity.x = (mousePos.x / screenWidth  - 0.5) * offsetSpeedMul / zoom
    offsetVelocity.y = (mousePos.y / screenHeight - 0.5) * offsetSpeedMul / zoom

    offset[0] += GetFrameTime() * offsetVelocity.x
    offset[1] += GetFrameTime() * offsetVelocity.y

    updateShader = true
  end

  if updateShader
    maxIterations = ( Math.sqrt(2.0 * Math.sqrt( (1.0 - Math.sqrt(37.5 * zoom)).abs )) * maxIterationsMultiplier).to_i

    SetShaderValue(shader, zoomLoc, zoom, SHADER_UNIFORM_FLOAT)
    SetShaderValue(shader, offsetLoc, offset, SHADER_UNIFORM_VEC2)
    SetShaderValue(shader, maxIterationsLoc, maxIterations, SHADER_UNIFORM_INT)
  end

  BeginTextureMode(target) do
    ClearBackground(BLACK)
    DrawRectangle(0, 0, GetScreenWidth(), GetScreenHeight(), BLACK);
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(shader) do
      DrawTextureEx(target.texture, zero_vec2, 0.0, 1.0, WHITE)
    end

    if showControls
      DrawText("Press Mouse buttons right/left to zoom in/out and move", 10, 15, 10, RAYWHITE)
      DrawText("Press F1 to toggle these controls", 10, 30, 10, RAYWHITE)
      DrawText("Press [1 - 6] to change point of interest", 10, 45, 10, RAYWHITE)
      DrawText("Press UP | DOWN to change number of iterations", 10, 60, 10, RAYWHITE)
      DrawText("Press R to recenter the camera", 10, 75, 10, RAYWHITE)
    end
  end
end

UnloadShader(shader)
UnloadRenderTexture(target)
CloseWindow()

