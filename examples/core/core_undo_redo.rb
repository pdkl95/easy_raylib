#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAX_UNDO_STATES  = 26      # Maximum undo states supported for the ring buffer

GRID_CELL_SIZE   = 24
MAX_GRID_CELLS_X = 30
MAX_GRID_CELLS_Y = 13

class Point
  attr_accessor :x, :y
  def initialize(x = 0, y = 0)
    set x, y
  end

  def copy(other)
    @x = other.x
    @y = other.y
  end

  def set(x, y)
    @x = x
    @y = y
  end

  def ==(other)
    (x == other.x) && (y == other.y)
  end

  def to_s
    inspect
  end
end

class PlayerState
  attr_reader :cell, :color

  def self.clone(other)
    ps = new
    ps.copy(other)
    ps
  end

  def initialize
    @cell = Point.new
    @color = Color.new
  end

  def copy(other)
    @cell.copy(other.cell)
    @color.copy(other.color)
  end

  def ==(other)
    (cell == other.cell) && (color == other.color)
  end
end

screenWidth  = 800
screenHeight = 450

# We have multiple options to implement an Undo/Redo system
# Probably the most professional one is using the Command pattern to
# define Actions and store those actions into an array as the events happen,
# raylib internal Automation System actually uses a similar approach,
# but in this example we are using another more simple solution,
# just record PlayerState changes when detected, checking for changes every certain frames
# This approach requires more memory and is more performance costly but it is quite simple to implement

InitWindow(screenWidth, screenHeight, "raylib [core] example - undo redo")

# Undo/redo system variables
currentUndoIndex = 0
firstUndoIndex = 0
lastUndoIndex = 0
undoFrameCounter = 0
undoInfoPos = Vector2.new( 110, 400 )

# Init current player state and undo/redo recorded states array
player = PlayerState.new
player.cell.set( 10, 10 )
player.color.copy RED

# Init undo buffer to store MAX_UNDO_STATES states
states = Array.new(MAX_UNDO_STATES) { PlayerState.clone(player) }

# Grid variables
gridPosition = Vector2.new( 40, 60 )

SetTargetFPS(60)

until WindowShouldClose()
  # Player movement logic
  if IsKeyPressed(KEY_RIGHT)
    player.cell.x += 1
  elsif IsKeyPressed(KEY_LEFT)
    player.cell.x -= 1
  elsif IsKeyPressed(KEY_UP)
    player.cell.y -= 1
  elsif IsKeyPressed(KEY_DOWN)
    player.cell.y += 1
  end

  # Make sure player does not go out of bounds
  if player.cell.x < 0
    player.cell.x = 0
  elsif player.cell.x >= MAX_GRID_CELLS_X
    player.cell.x = MAX_GRID_CELLS_X - 1
  end

  if player.cell.y < 0
    player.cell.y = 0
  elsif player.cell.y >= MAX_GRID_CELLS_Y
    player.cell.y = MAX_GRID_CELLS_Y - 1
  end

  # Player color change logic
  if IsKeyPressed(KEY_SPACE)
    player.color.r = GetRandomValue(20, 255)
    player.color.g = GetRandomValue(20, 220)
    player.color.b = GetRandomValue(20, 240)
  end

  # Undo state change logic
  undoFrameCounter += 1

  # Waiting a number of frames before checking if we should store a new state snapshot
  if undoFrameCounter >= 2  # Checking every 2 frames
    unless states[currentUndoIndex] == player
      # Move cursor to next available position of the undo ring buffer to record state
      currentUndoIndex += 1
      currentUndoIndex  = 0 if currentUndoIndex >= MAX_UNDO_STATES
      firstUndoIndex   += 1 if currentUndoIndex == firstUndoIndex
      firstUndoIndex    = 0 if firstUndoIndex >= MAX_UNDO_STATES

      states[currentUndoIndex].copy(player)
      lastUndoIndex = currentUndoIndex
    end

    undoFrameCounter = 0
  end

  # Recover previous state from buffer: CTRL+Z
  if IsKeyDown(KEY_LEFT_CONTROL) && IsKeyPressed(KEY_Z)
    if currentUndoIndex != firstUndoIndex
      currentUndoIndex -= 1
      if currentUndoIndex < 0
        currentUndoIndex = MAX_UNDO_STATES - 1
      end

      unless states[currentUndoIndex] == player
        player.copy(states[currentUndoIndex])
      end
    end
  end

  # Recover next state from buffer: CTRL+Y
  if IsKeyDown(KEY_LEFT_CONTROL) && IsKeyPressed(KEY_Y)
    if currentUndoIndex != lastUndoIndex
      nextUndoIndex = currentUndoIndex + 1
       nextUndoIndex = 0 if nextUndoIndex >= MAX_UNDO_STATES

       if nextUndoIndex != firstUndoIndex
         currentUndoIndex = nextUndoIndex

         unless states[currentUndoIndex] == player
           player.copy(states[currentUndoIndex])
         end
       end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw controls info
    DrawText("[ARROWS] MOVE PLAYER - [SPACE] CHANGE PLAYER COLOR", 40, 20, 20, DARKGRAY)

    # Draw player visited cells recorded by undo
    # NOTE: Remember we are using a ring buffer approach so,
    # some cells info could start at the end of the array and end at the beginning
    if lastUndoIndex > firstUndoIndex
      firstUndoIndex.upto(currentUndoIndex - 1) do |i|
        DrawRectangleRec(Rectangle.new(gridPosition.x + states[i].cell.x*GRID_CELL_SIZE, gridPosition.y + states[i].cell.y*GRID_CELL_SIZE, GRID_CELL_SIZE, GRID_CELL_SIZE ), LIGHTGRAY)
      end

    elsif firstUndoIndex > lastUndoIndex
      if (currentUndoIndex < MAX_UNDO_STATES) && (currentUndoIndex > lastUndoIndex)
        firstUndoIndex.upto(currentUndoIndex - 1) do |i|
          DrawRectangleRec(Rectangle.new( gridPosition.x + states[i].cell.x*GRID_CELL_SIZE, gridPosition.y + states[i].cell.y*GRID_CELL_SIZE, GRID_CELL_SIZE, GRID_CELL_SIZE ), LIGHTGRAY)
        end
      else

        firstUndoIndex.upto(MAX_UNDO_STATES - 1) do |i|
          DrawRectangle(gridPosition.x + states[i].cell.x*GRID_CELL_SIZE, gridPosition.y + states[i].cell.y*GRID_CELL_SIZE, GRID_CELL_SIZE, GRID_CELL_SIZE, LIGHTGRAY)
          currentUndoIndex.times do |i|
            DrawRectangle(gridPosition.x + states[i].cell.x*GRID_CELL_SIZE, gridPosition.y + states[i].cell.y*GRID_CELL_SIZE, GRID_CELL_SIZE, GRID_CELL_SIZE, LIGHTGRAY)
          end
        end
      end
    end

    # Draw game grid
    0.upto(MAX_GRID_CELLS_Y) do |y|
      DrawLine(gridPosition.x, gridPosition.y + y*GRID_CELL_SIZE, gridPosition.x + MAX_GRID_CELLS_X*GRID_CELL_SIZE, gridPosition.y + y*GRID_CELL_SIZE, GRAY)
      0.upto(MAX_GRID_CELLS_X) do |x|
        DrawLine(gridPosition.x + x*GRID_CELL_SIZE, gridPosition.y, gridPosition.x + x*GRID_CELL_SIZE, gridPosition.y + MAX_GRID_CELLS_Y*GRID_CELL_SIZE, GRAY)
      end
    end

    # Draw player
    DrawRectangle(gridPosition.x + player.cell.x*GRID_CELL_SIZE, gridPosition.y + player.cell.y*GRID_CELL_SIZE,
                  GRID_CELL_SIZE + 1, GRID_CELL_SIZE + 1, player.color)

    # Draw undo system buffer info
    DrawText("UNDO STATES:", undoInfoPos.x - 85, undoInfoPos.y + 9, 10, DARKGRAY)
    #DrawUndoBuffer(undoInfoPos, firstUndoIndex, lastUndoIndex, currentUndoIndex, 24)

    # Draw undo system visualization logic
    # NOTE: Visualizing the ring buffer array, every square can store a player state
    #def DrawUndoBuffer(position, firstUndoIndex, lastUndoIndex, currentUndoIndex, slotSize)
    position = undoInfoPos
    slotSize = 24

    # Draw index marks
    DrawRectangle(position.x + 8 + slotSize*currentUndoIndex, position.y.to_i - 10, 8, 8, RED)
    DrawRectangleLines(position.x + 2 + slotSize*firstUndoIndex, position.y.to_i + 27, 8, 8, BLACK)
    DrawRectangle(position.x + 14 + slotSize*lastUndoIndex, position.y.to_i + 27, 8, 8, BLACK)

    # Draw background gray slots
    MAX_UNDO_STATES.times do |i|
      DrawRectangle(position.x + slotSize*i, position.y, slotSize, slotSize, LIGHTGRAY)
      DrawRectangleLines(position.x + slotSize*i, position.y, slotSize, slotSize, GRAY)
    end

    # Draw occupied slots: firstUndoIndex --> lastUndoIndex
    if firstUndoIndex <= lastUndoIndex
      firstUndoIndex.upto(lastUndoIndex) do |i|
        DrawRectangle(position.x + slotSize*i, position.y, slotSize, slotSize, SKYBLUE)
        DrawRectangleLines(position.x + slotSize*i, position.y, slotSize, slotSize, BLUE)
      end
    elsif lastUndoIndex < firstUndoIndex
      firstUndoIndex.upto(MAX_UNDO_STATES-1) do |i|
        DrawRectangle(position.x + slotSize*i, position.y, slotSize, slotSize, SKYBLUE)
        DrawRectangleLines(position.x + slotSize*i, position.y, slotSize, slotSize, BLUE)
      end

      (lastUndoIndex + 1).times do |i|
        DrawRectangle(position.x + slotSize*i, position.y, slotSize, slotSize, SKYBLUE)
        DrawRectangleLines(position.x + slotSize*i, position.y, slotSize, slotSize, BLUE)
      end
    end

    # Draw occupied slots: firstUndoIndex --> currentUndoIndex
    if firstUndoIndex < currentUndoIndex
      firstUndoIndex.upto(currentUndoIndex) do |i|
        DrawRectangle(position.x + slotSize*i, position.y, slotSize, slotSize, GREEN)
        DrawRectangleLines(position.x + slotSize*i, position.y, slotSize, slotSize, LIME)
      end
    elsif currentUndoIndex < firstUndoIndex
      firstUndoIndex.upto(MAX_UNDO_STATES) do |i|
        DrawRectangle(position.x + slotSize*i, position.y, slotSize, slotSize, GREEN)
        DrawRectangleLines(position.x + slotSize*i, position.y, slotSize, slotSize, LIME)
      end

      currentUndoIndex.times do |i|
        DrawRectangle(position.x + slotSize*i, position.y, slotSize, slotSize, GREEN)
        DrawRectangleLines(position.x + slotSize*i, position.y, slotSize, slotSize, LIME)
      end
    end

    # Draw current selected UNDO slot
    DrawRectangle(position.x + slotSize*currentUndoIndex, position.y, slotSize, slotSize, GOLD)
    DrawRectangleLines(position.x + slotSize*currentUndoIndex, position.y, slotSize, slotSize, ORANGE)

    #end
  end
end

CloseWindow()
