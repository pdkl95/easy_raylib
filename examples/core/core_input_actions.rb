#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

class ActionInput
  attr_accessor :key, :button, :gamepadIndex

  def initialize(key, button, gamepadIndex = 0)
    @key = key
    @button = button
    @gamepadIndex = gamepadIndex
  end

  def pressed?
    IsKeyPressed(key) || IsGamepadButtonPressed(gamepadIndex, button)
  end

  def released?
    IsKeyReleased(key) || IsGamepadButtonReleased(gamepadIndex, button)
  end

  def down?
    IsKeyDown(key) || IsGamepadButtonDown(gamepadIndex, button)
  end
end

class ActionInputMap
  def input
    @input ||= build_input_map(input_map_data)
  end

  def build_input_map(data)
    data.transform_values do |input_args|
      ActionInput.new(*input_args)
    end
  end

  def pressed?(name)
    input[name].pressed?
  end

  def released?(name)
    input[name].released?
  end

  def down?(name)
    input[name].down?
  end

  class Default < ActionInputMap
    def input_map_data
      { up:    [KEY_W,     GAMEPAD_BUTTON_LEFT_FACE_UP],
        down:  [KEY_S,     GAMEPAD_BUTTON_LEFT_FACE_DOWN],
        left:  [KEY_A,     GAMEPAD_BUTTON_LEFT_FACE_LEFT],
        right: [KEY_D,     GAMEPAD_BUTTON_LEFT_FACE_RIGHT],
        fire:  [KEY_SPACE, GAMEPAD_BUTTON_RIGHT_FACE_DOWN] }
    end

    def description
      "WASD (default)"
    end
  end

  class Cursor < ActionInputMap
    def input_map_data
      { up:    [KEY_UP,    GAMEPAD_BUTTON_RIGHT_FACE_UP],
        down:  [KEY_DOWN,  GAMEPAD_BUTTON_RIGHT_FACE_DOWN],
        left:  [KEY_LEFT,  GAMEPAD_BUTTON_RIGHT_FACE_LEFT],
        right: [KEY_RIGHT, GAMEPAD_BUTTON_RIGHT_FACE_RIGHT],
        fire:  [KEY_SPACE, GAMEPAD_BUTTON_LEFT_FACE_DOWN] }
    end

    def description
      "Arrow keys"
    end
  end
end

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [core] example - input actions")

action_maps = {
  default: ActionInputMap::Default.new,
  cursor:  ActionInputMap::Cursor.new
}

# Set default actions
actionSet = :default
action = action_maps[actionSet]

releaseAction = false

position = Vector2.new( 400.0, 200.0 )
size = Vector2.new( 40.0, 40.0 )

SetTargetFPS(60)

until WindowShouldClose()
  position.y -= 2 if action.down? :up
  position.y += 2 if action.down? :down
  position.x -= 2 if action.down? :left
  position.x += 2 if action.down? :right
  if action.pressed? :fire
    position.x = (screenWidth-size.x)/2
    position.y = (screenHeight-size.y)/2
  end

  # Register release action for one frame
  releaseAction = false
  releaseAction = true if action.released? :fire

  # Switch control scheme by pressing TAB
  if IsKeyPressed(KEY_TAB)
    actionSet = case actionSet
                when :default then :cursor
                when :cursor  then :default
                end
    action = action_maps[actionSet]
  end

  BeginDrawing() do
    ClearBackground(GRAY)

    DrawRectangleV(position, size, releaseAction ? BLUE : RED)

    DrawText("Current input set: #{action.description}", 10, 10, 20, WHITE)

    DrawText("Use TAB key to toggles Actions keyset", 10, 50, 20, GREEN)
  end
end

CloseWindow()
