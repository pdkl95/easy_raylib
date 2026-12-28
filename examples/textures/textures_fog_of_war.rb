#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

MAP_TILE_SIZE          = 32  # Tiles size 32x32 pixels
PLAYER_SIZE            = 16  # Player size
PLAYER_TILE_VISIBILITY =  2  # Player can see 2 tiles around its position

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - fog of war")

class Map
  attr_reader :tilesX, :tilesY, :tileIds, :tileFog

  def initialize(x, y)
    @tilesX = x
    @tilesY = y

    @tileIds = Array.new(total_tiles) do
      GetRandomValue(0, 1)
    end

    @tileFog = Array.new(total_tiles, 0)
  end

  def total_tiles
    tilesX * tilesY
  end

  def each_tile_index
    total_tiles.times
  end

  def each_tile_position
    tilesY.times do |y|
      tilesX.times do |x|
        yield x, y
      end
    end
  end
end

map = Map.new(25, 15)

# Player position on the screen (pixel coordinates, not tile coordinates)
playerPosition = Vector2.new( 180, 130 )
playerTileX = 0
playerTileY = 0
playerSize = Vector2.new( PLAYER_SIZE, PLAYER_SIZE )

# Render texture to render fog of war
# NOTE: To get an automatic smooth-fog effect we use a render texture to render fog
# at a smaller size (one pixel per tile) and scale it on drawing with bilinear filtering
fogOfWar = LoadRenderTexture(map.tilesX, map.tilesY)
SetTextureFilter(fogOfWar.texture, TEXTURE_FILTER_BILINEAR)
SetTextureWrap(fogOfWar.texture, TEXTURE_WRAP_CLAMP)

SetTargetFPS(60)

vec2zero = Vector2.new( 0, 0 )

until WindowShouldClose()
  # Move player around
  playerPosition.x += 5 if IsKeyDown(KEY_RIGHT)
  playerPosition.x -= 5 if IsKeyDown(KEY_LEFT)
  playerPosition.y += 5 if IsKeyDown(KEY_DOWN)
  playerPosition.y -= 5 if IsKeyDown(KEY_UP)

  # Check player position to avoid moving outside tilemap limits
  if playerPosition.x < 0
    playerPosition.x = 0
  elsif (playerPosition.x + PLAYER_SIZE) > (map.tilesX*MAP_TILE_SIZE)
    playerPosition.x = map.tilesX.to_f * MAP_TILE_SIZE - PLAYER_SIZE
  end

  if playerPosition.y < 0
    playerPosition.y = 0
  elsif (playerPosition.y + PLAYER_SIZE) > (map.tilesY*MAP_TILE_SIZE)
    playerPosition.y = map.tilesY.to_f * MAP_TILE_SIZE - PLAYER_SIZE
  end

  # Previous visited tiles are set to partial fog
  map.each_tile_index do |i|
    map.tileFog[i] = 2 if map.tileFog[i] == 1
  end

  # Get current tile position from player pixel position
  playerTileX = ((playerPosition.x + MAP_TILE_SIZE.to_f/2)/MAP_TILE_SIZE).to_i
  playerTileY = ((playerPosition.y + MAP_TILE_SIZE.to_f/2)/MAP_TILE_SIZE).to_i

  # Check visibility and update fog
  # NOTE: We check tilemap limits to avoid processing tiles out-of-array-bounds
  # (it could crash program)
  y = playerTileY - PLAYER_TILE_VISIBILITY
  while y < playerTileY + PLAYER_TILE_VISIBILITY
    x = playerTileX - PLAYER_TILE_VISIBILITY
    while x < playerTileX + PLAYER_TILE_VISIBILITY
      if (x >= 0) && (x < map.tilesX.to_i) && (y >= 0) && (y < map.tilesY.to_i)
        map.tileFog[y*map.tilesX + x] = 1
      end
      x += 1
    end
    y += 1
  end

  # Draw fog of war to a small render texture for automatic smoothing on scaling
  BeginTextureMode(fogOfWar) do
    ClearBackground(BLANK)
    map.each_tile_position do |x,y|
      if map.tileFog[y*map.tilesX + x] == 0
        DrawRectangle(x, y, 1, 1, BLACK)
      elsif map.tileFog[y*map.tilesX + x] == 2
        DrawRectangle(x, y, 1, 1, Fade(BLACK, 0.8))
      end
    end
  end
  
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    map.each_tile_position do |x,y|
      # Draw tiles from id (and tile borders)
      DrawRectangle(x*MAP_TILE_SIZE,
                    y*MAP_TILE_SIZE,
                    MAP_TILE_SIZE,
                    MAP_TILE_SIZE,
                    if map.tileIds[y*map.tilesX + x] == 0
                      BLUE
                    else
                      Fade(BLUE, 0.9)
                    end)
      DrawRectangleLines(x*MAP_TILE_SIZE,
                         y*MAP_TILE_SIZE,
                         MAP_TILE_SIZE,
                         MAP_TILE_SIZE,
                         Fade(DARKBLUE, 0.5))
    end

    # Draw player
    DrawRectangleV(playerPosition, playerSize, RED)

    # Draw fog of war (scaled to full map, bilinear filtering)
    DrawTexturePro(fogOfWar.texture,
                   Rectangle.new( 0, 0, fogOfWar.texture.width, -fogOfWar.texture.height ),
                   Rectangle.new( 0, 0, map.tilesX*MAP_TILE_SIZE, map.tilesY*MAP_TILE_SIZE ),
                   vec2zero,
                   0.0,
                   WHITE)

    # Draw player current tile
    DrawText("Current tile: [%i,%i]" % [playerTileX, playerTileY], 10, 10, 20, RAYWHITE)
    DrawText("ARROW KEYS to move", 10, screenHeight-25, 20, RAYWHITE)
  end
end

CloseWindow()
