#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib
unless  Raylib::Config::GRAPHICS_API_OPENGL_43
  raise "Compute shaders require OpenGL 4.3 - build the easy_raylib gem with the --enable-opengl43 option"
end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl430")

# IMPORTANT: This must match gol*.glsl GOL_WIDTH constant
# This must be a multiple of 16 (check golLogic compute dispatch)
GOL_WIDTH = 768

# Maximum amount of queued draw commands (squares draw from mouse down events)
MAX_BUFFERED_TRANSFERTS = 48

class GolUpdateCmd
  attr_reader :buf

  def initialize(carray_buffer)
    @buf = carray_buffer
  end

  def x       ; @buf[0] end
  def y       ; @buf[1] end
  def w       ; @buf[2] end
  def enabled ; @buf[3] end

  def x=(value)       ; @buf[0] = value end
  def y=(value)       ; @buf[1] = value end
  def w=(value)       ; @buf[2] = value end
  def enabled=(value) ; @buf[3] = value end
end

class GolUpdateSSBO
  attr_reader :buf, :commands
  def initialize
    @uint_count = 1 + (4 * MAX_BUFFERED_TRANSFERTS)
    @buf = CArray::UnsignedInt.create(@uint_count)
    @commands = Array.new(MAX_BUFFERED_TRANSFERTS) do |i|
      offset = 1 + (4 * i)
      GolUpdateCmd.new( @buf.slice(offset, 4) )
    end
  end

  def count         ; @buf[0]         end
  def count=(value) ; @buf[0] = value end
end

def gc
  GC.start full_mark: true, immediate_mark: true, immediate_sweep: true
end
screenWidth  = GOL_WIDTH
screenHeight = GOL_WIDTH

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - rlgl compute")

resolution = Vector2.new( screenWidth, screenHeight )
brushSize = 8

# Game of Life logic compute shader
golLogicCode = LoadFileText(File.join(SHADER_DIR, "gol.glsl"))
golLogicShader = rlLoadShader(golLogicCode, RL_COMPUTE_SHADER)
golLogicProgram = rlLoadShaderProgramCompute(golLogicShader)
UnloadFileText(golLogicCode)

# Game of Life logic render shader
golRenderShader = LoadShader(nil, File.join(SHADER_DIR, "gol_render.glsl"))
resUniformLoc = GetShaderLocation(golRenderShader, "resolution")

# Game of Life transfert shader (CPU<->GPU download and upload)
golTransfertCode = LoadFileText(File.join(SHADER_DIR, "gol_transfert.glsl"))
golTransfertShader = rlLoadShader(golTransfertCode, RL_COMPUTE_SHADER)
golTransfertProgram = rlLoadShaderProgramCompute(golTransfertShader)
UnloadFileText(golTransfertCode)

transfertBuffer = GolUpdateSSBO.new

# Load shader storage buffer object (SSBO), id returned
ssbo_element_size = 4
ssboA = rlLoadShaderBuffer(GOL_WIDTH * GOL_WIDTH * 4, nil, RL_DYNAMIC_COPY)
ssboB = rlLoadShaderBuffer(GOL_WIDTH * GOL_WIDTH * 4, nil, RL_DYNAMIC_COPY)
ssboTransfert = rlLoadShaderBuffer(transfertBuffer.buf.size, nil, RL_DYNAMIC_COPY)
#ssboTransfert = rlLoadShaderBuffer(transfertBuffer.buf.size, transfertBuffer.buf, RL_DYNAMIC_COPY)

# Create a white texture of the size of the window to update
# each pixel of the window using the fragment shader: golRenderShader
whiteImage = GenImageColor(GOL_WIDTH, GOL_WIDTH, WHITE)
whiteTex = LoadTextureFromImage(whiteImage)
UnloadImage(whiteImage)

until WindowShouldClose()
  brushSize += GetMouseWheelMove().to_i

  if ((IsMouseButtonDown(MOUSE_BUTTON_LEFT) || IsMouseButtonDown(MOUSE_BUTTON_RIGHT))
      && (transfertBuffer.count < MAX_BUFFERED_TRANSFERTS))

    # Buffer a new command
    transfertBuffer.commands[transfertBuffer.count].x = GetMouseX() - brushSize/2
    transfertBuffer.commands[transfertBuffer.count].y = GetMouseY() - brushSize/2
    transfertBuffer.commands[transfertBuffer.count].w = brushSize
    transfertBuffer.commands[transfertBuffer.count].enabled = IsMouseButtonDownInt(MOUSE_BUTTON_LEFT)
    transfertBuffer.count += 1
  elsif transfertBuffer.count > 0  # Process transfert buffer
    # Send SSBO buffer to GPU
    rlUpdateShaderBuffer(ssboTransfert, transfertBuffer.buf, transfertBuffer.buf.size, 0)

    # Process SSBO commands on GPU
    rlEnableShader(golTransfertProgram)
    rlBindShaderBuffer(ssboA, 1)
    rlBindShaderBuffer(ssboTransfert, 3)
    rlComputeShaderDispatch(transfertBuffer.count, 1, 1) # Each GPU unit will process a command!
    rlDisableShader()

    transfertBuffer.count = 0

  else
    # Process game of life logic
    rlEnableShader(golLogicProgram)
    rlBindShaderBuffer(ssboA, 1)
    rlBindShaderBuffer(ssboB, 2)
    rlComputeShaderDispatch(GOL_WIDTH/16, GOL_WIDTH/16, 1)
    rlDisableShader()

    # ssboA <-> ssboB
    temp = ssboA
    ssboA = ssboB
    ssboB = temp
  end

  rlBindShaderBuffer(ssboA, 1)
  SetShaderValue(golRenderShader, resUniformLoc, resolution, SHADER_UNIFORM_VEC2)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginShaderMode(golRenderShader) do
      DrawTexture(whiteTex, 0, 0, WHITE)
    end

    DrawRectangleLines(GetMouseX() - brushSize/2, GetMouseY() - brushSize/2, brushSize, brushSize, RED)

    DrawText("Use Mouse wheel to increase/decrease brush size", 10, 10, 20, WHITE)
    DrawFPS(GetScreenWidth() - 100, 10)
  end
end

# Unload shader buffers objects
rlUnloadShaderBuffer(ssboA)
rlUnloadShaderBuffer(ssboB)
rlUnloadShaderBuffer(ssboTransfert)

# Unload compute shader
rlUnloadShader(golLogicShader)
rlUnloadShader(golTransfertShader)
rlUnloadShaderProgram(golTransfertProgram)
rlUnloadShaderProgram(golLogicProgram)

UnloadTexture(whiteTex)
UnloadShader(golRenderShader)

CloseWindow()
