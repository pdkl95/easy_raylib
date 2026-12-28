#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOLUTION_COUNT = 4

# Only upscale, useful for pixel art
KEEP_ASPECT_INTEGER = 0
KEEP_HEIGHT_INTEGER = 1
KEEP_WIDTH_INTEGER  = 2
# Can also downscale
KEEP_ASPECT         = 3
KEEP_HEIGHT         = 4
KEEP_WIDTH          = 5
# For itteration purposes and as a teaching example
VIEWPORT_TYPE_COUNT = 6

# For displaying on GUI
ViewportTypeNames = [
  "KEEP_ASPECT_INTEGER",
  "KEEP_HEIGHT_INTEGER",
  "KEEP_WIDTH_INTEGER",
  "KEEP_ASPECT",
  "KEEP_HEIGHT",
  "KEEP_WIDTH"
]

class ViewportState
  attr_accessor :type, :screenWidth, :screenHeight, :gameWidth, :gameHeight, :sourceRect, :destRect, :target

  def keepAspectCenteredInteger
    sourceRect.x = 0.0
    sourceRect.y = gameHeight
    sourceRect.width = gameWidth
    sourceRect.height = -gameHeight

    ratio_x = screenWidth.to_f / gameWidth.to_f
    ratio_y = screenHeight.to_f / gameHeight.to_f
    resizeRatio = (ratio_x < ratio_y) ? ratio_x : ratio_y

    destRect.x = (screenWidth - (gameWidth * resizeRatio)) * 0.5
    destRect.y = (screenHeight - (gameHeight * resizeRatio)) * 0.5
    destRect.width  = gameWidth.to_f  * resizeRatio
    destRect.height = gameHeight.to_f * resizeRatio
  end

  def keepHeightCenteredInteger
    resizeRatio = screenHeight.to_f / gameHeight
    sourceRect.x = 0.0
    sourceRect.y = 0.0
    sourceRect.width  = screenWidth.to_f / resizeRatio
    sourceRect.height = -gameHeight.to_f

    destRect.x = (screenWidth - (sourceRect.width * resizeRatio)) * 0.5
    destRect.y = (screenHeight - (gameHeight * resizeRatio)) * 0.5
    destRect.width  = sourceRect.width * resizeRatio
    destRect.height = gameHeight * resizeRatio
  end

  def keepWidthCenteredInteger
    resizeRatio = screenWidth / gameWidth
    sourceRect.x = 0.0
    sourceRect.y = 0.0
    sourceRect.width  = gameWidth;
    sourceRect.height = screenHeight / resizeRatio

    destRect.x = (screenWidth - (gameWidth * resizeRatio)) * 0.5
    destRect.y = (screenHeight - (sourceRect.height * resizeRatio)) * 0.5
    destRect.width  = gameWidth * resizeRatio
    destRect.height = sourceRect.height * resizeRatio

    sourceRect.height *= -1.0
  end

  def keepAspectCentered
    sourceRect.x = 0.0
    sourceRect.y = gameHeight.to_f
    sourceRect.width = gameWidth.to_f
    sourceRect.height = -gameHeight.to_f

    ratio_x = screenWidth.to_f  / gameWidth.to_f
    ratio_y = screenHeight.to_f / gameHeight.to_f
    resizeRatio = ratio_x < ratio_y ? ratio_x : ratio_y

    destRect.x = (screenWidth - (gameWidth * resizeRatio)) * 0.5
    destRect.y = (screenHeight - (gameHeight*resizeRatio)) * 0.5
    destRect.width  = gameWidth  * resizeRatio
    destRect.height = gameHeight * resizeRatio
  end

  def keepHeightCentered
    resizeRatio = screenHeight.to_f / gameHeight.to_f
    sourceRect.x = 0.0
    sourceRect.y = 0.0
    sourceRect.width  = screenWidth.to_f / resizeRatio
    sourceRect.height = -gameHeight.to_f

    destRect.x = (screenWidth - (sourceRect.width * resizeRatio)) * 0.5
    destRect.y = (screenHeight - (gameHeight*resizeRatio)) * 0.5
    destRect.width = sourceRect.width * resizeRatio
    destRect.height = gameHeight.to_f * resizeRatio
  end

  def keepWidthCentered
    resizeRatio = screenWidth.to_f / gameWidth.to_f
    sourceRect.x = 0.0
    sourceRect.y = 0.0
    sourceRect.width  = gameWidth.to_f
    sourceRect.height = screenHeight.to_f / resizeRatio

    destRect.x = (screenWidth  - (gameWidth * resizeRatio)) * 0.5
    destRect.y = (screenHeight - (sourceRect.height * resizeRatio)) * 0.5
    destRect.width  = gameWidth * resizeRatio
    destRect.height = sourceRect.height * resizeRatio

    sourceRect.height *= -1.0
  end

  def resizeRenderSize
    self.screenWidth  = GetScreenWidth()
    self.screenHeight = GetScreenHeight()

    case type
    when KEEP_ASPECT_INTEGER then keepAspectCenteredInteger
    when KEEP_HEIGHT_INTEGER then keepHeightCenteredInteger
    when KEEP_WIDTH_INTEGER  then keepWidthCenteredInteger
    when KEEP_ASPECT         then keepAspectCentered
    when KEEP_HEIGHT         then keepHeightCentered
    when KEEP_WIDTH          then keepWidthCentered
    end

    UnloadRenderTexture(target);
    self.target = LoadRenderTexture(sourceRect.width, -sourceRect.height)
  end
end

# Example how to calculate position on RenderTexture
def screen2RenderTexturePosition(point, textureRect, scaledRect)
  relativePosition = Vector2.new(point.x - scaledRect.x, point.y - scaledRect.y)
  ratio = Vector2.new(textureRect.width/scaledRect.width, -textureRect.height/scaledRect.height)

  Vector2.new(relativePosition.x*ratio.x, relativePosition.y*ratio.x)
end

state = ViewportState.new

state.screenWidth  = 800
state.screenHeight = 450

SetConfigFlags(FLAG_WINDOW_RESIZABLE)
InitWindow(state.screenWidth, state.screenHeight, "raylib [core] example - viewport scaling")

# Preset resolutions that could be created by subdividing screen resolution
resolutionList = [
  Vector2.new( 64, 64 ),
  Vector2.new( 256, 240 ),
  Vector2.new( 320, 180 ),
  # 4K doesn't work with integer scaling but included for example purposes with non-integer scaling
  Vector2.new( 3840, 2160 )
]

resolutionIndex = 0
state.gameWidth = 64
state.gameHeight = 64

state.target = RenderTexture2D.new
state.sourceRect = Rectangle.new
state.destRect = Rectangle.new

state.type = KEEP_ASPECT_INTEGER;
state.resizeRenderSize()

# Button rectangles
decreaseResolutionButton = Rectangle.new( 200, 30, 10, 10 )
increaseResolutionButton = Rectangle.new( 215, 30, 10, 10 )
decreaseTypeButton = Rectangle.new( 200, 45, 10, 10 )
increaseTypeButton = Rectangle.new( 215, 45, 10, 10 )

SetTargetFPS(60)

infoRect = Rectangle.new( 5, 5, 330, 105 )

until WindowShouldClose()
  if IsWindowResized()
    state.resizeRenderSize()
  end

  mousePosition = GetMousePosition()
  mousePressed = IsMouseButtonPressed(MOUSE_BUTTON_LEFT)

  # Check buttons and rescale
  if CheckCollisionPointRec(mousePosition, decreaseResolutionButton) && mousePressed
    resolutionIndex = (resolutionIndex + RESOLUTION_COUNT - 1) % RESOLUTION_COUNT
    state.gameWidth = resolutionList[resolutionIndex].x
    state.gameHeight = resolutionList[resolutionIndex].y
    state.resizeRenderSize()
  end

  if CheckCollisionPointRec(mousePosition, increaseResolutionButton) && mousePressed
    resolutionIndex = (resolutionIndex + 1)%RESOLUTION_COUNT
    state.gameWidth = resolutionList[resolutionIndex].x
    state.gameHeight = resolutionList[resolutionIndex].y
    state.resizeRenderSize()
  end

  if CheckCollisionPointRec(mousePosition, decreaseTypeButton) && mousePressed
    state.type = (state.type + VIEWPORT_TYPE_COUNT - 1) % VIEWPORT_TYPE_COUNT
    state.resizeRenderSize()
  end

  if CheckCollisionPointRec(mousePosition, increaseTypeButton) && mousePressed
    state.type = (state.type + 1) % VIEWPORT_TYPE_COUNT
    state.resizeRenderSize()
  end

  textureMousePosition = screen2RenderTexturePosition(mousePosition, state.sourceRect, state.destRect)

  # Draw our scene to the render texture
  BeginTextureMode(state.target) do
    ClearBackground(WHITE)
    DrawCircleV(textureMousePosition, 20.0, LIME)
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw our render texture with rotation applied
    DrawTexturePro(state.target.texture, state.sourceRect, state.destRect, Vector2.zero, 0.0, WHITE)

    # Draw Native resolution (GUI or anything)
    # Draw info box
    DrawRectangleRec(infoRect, Fade(LIGHTGRAY, 0.7))
    DrawRectangleLinesEx(infoRect, 1, BLUE)

    DrawText("Window Resolution: %d x %d" % [state.screenWidth, state.screenHeight], 15, 15, 10, BLACK)
    DrawText("Game Resolution: %d x %d" % [state.gameWidth, state.gameHeight], 15, 30, 10, BLACK)

    DrawText("Type: %s" % ViewportTypeNames[state.type], 15, 45, 10, BLACK)
    scaleRatio = Vector2.new( state.destRect.width/state.sourceRect.width, -state.destRect.height/state.sourceRect.height )
    if scaleRatio.x < 0.001 || scaleRatio.y < 0.001
      DrawText("Scale ratio: INVALID", 15, 60, 10, BLACK)
    else
      DrawText("Scale ratio: %.2f x %.2f" % [scaleRatio.x, scaleRatio.y], 15, 60, 10, BLACK)
    end

    DrawText("Source size: %.2f x %.2f" % [state.sourceRect.width, -state.sourceRect.height], 15, 75, 10, BLACK)
    DrawText("Destination size: %.2f x %.2f" % [state.destRect.width, state.destRect.height], 15, 90, 10, BLACK)

    # Draw buttons
    DrawRectangleRec(decreaseTypeButton, SKYBLUE)
    DrawRectangleRec(increaseTypeButton, SKYBLUE)
    DrawRectangleRec(decreaseResolutionButton, SKYBLUE)
    DrawRectangleRec(increaseResolutionButton, SKYBLUE)
    DrawText("<", decreaseTypeButton.x + 3, decreaseTypeButton.y + 1, 10, BLACK)
    DrawText(">", increaseTypeButton.x + 3, increaseTypeButton.y + 1, 10, BLACK)
    DrawText("<", decreaseResolutionButton.x + 3, decreaseResolutionButton.y + 1, 10, BLACK)
    DrawText(">", increaseResolutionButton.x + 3, increaseResolutionButton.y + 1, 10, BLACK)
  end
end

CloseWindow()
