#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

TEXT_RESOURCES_DIR = File.expand_path('../../text/resources', __FILE__)
TEXT_SHADER_DIR = File.join(TEXT_RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

#####################
###  Game Config  ###
#####################

#GAMEMODE = :easy
GAMEMODE = :hard

case GAMEMODE
when :easy
  MAX_BRIDGE_DENSITY = 1    # only values [1, 2] supported
  GRID_WIDTH  = 11   # tiles
  GRID_HEIGHT = 9    # tiles
  MINIMUM_ISLANDS = 9
  BCOUNT_POOL = [ 1 ]
when :hard
  MAX_BRIDGE_DENSITY = 2    # only values [1, 2] supported
  GRID_WIDTH  = 14   # tiles
  GRID_HEIGHT = 12   # tiles
  MINIMUM_ISLANDS = 18
  BCOUNT_POOL = [ 1, 1, 2 ]
  #BCOUNT_POOL = [ 1, 2 ]
end

#########################
###  Graphics Config  ###
#########################

TILE_SIZE = 56 #64     # pixels
TILE_PADDING = 4   # pixels

#TILE_CENTER_OFFSET = Vector2.new(TILE_SIZE * 0.5, TILE_SIZE * 0.5)
TILE_CENTER_OFFSET = Vector2.new(TILE_SIZE / 2, TILE_SIZE / 2)

ISLAND_RING_THICKNESS = 7
ISLAND_RING_SEGMENTS = 16
ISLAND_OUTER_RADIUS = (TILE_SIZE / 2) - TILE_PADDING
ISLAND_INNER_RADIUS = ISLAND_OUTER_RADIUS - ISLAND_RING_THICKNESS
ISLAND_MIDDLE_RADIUS = (ISLAND_INNER_RADIUS + ISLAND_OUTER_RADIUS) / 2
ISLAND_TEXT_RADIUS_MARGIN = 2
ISLAND_TEXT_RADIUS = ISLAND_INNER_RADIUS - ISLAND_TEXT_RADIUS_MARGIN

ISLAND_MOUSE_RADIUS = Math.sqrt( 2 * ((TILE_SIZE / 2) ** 2) )
ISLAND_HIGHLIGHT_RING_RADIUS = ISLAND_OUTER_RADIUS + (3 * TILE_PADDING)

ISLAND_SHADOW_OFFSET = Vector2.new(-2, 1)
ISLAND_SHADOW_MARGIN = 4

BRIDGE_THICKNESS = ISLAND_RING_THICKNESS - 2
BRIDGE_MOUSE_HOVER_THICKNESS = TILE_SIZE / 3
BRIDGE_MULTI_PADDING = 4

BRIDGE_CLICK_ISLAND_PADDING = 4

BRIDGE_START_OFFSET = {
  v: Vector2.new(0, ISLAND_MIDDLE_RADIUS),
  h: Vector2.new(ISLAND_MIDDLE_RADIUS, 0)
}

SCREEN_PADDING = 8
SCREEN_WIDTH  = (2 * SCREEN_PADDING) + (TILE_SIZE * GRID_WIDTH)
SCREEN_HEIGHT = (2 * SCREEN_PADDING) + (TILE_SIZE * GRID_HEIGHT)

BRIDGE_COLOR = Color.new(67, 87, 185, 255)
BRIDGE_COLOR_WIN = Color.new(255, 0, 0, 255)
BRIDGE_BORDER_COLOR = Color.new(29, 42, 120, 255)
BRIDGE_BORDER_COLOR_WIN = Color.new(0, 255, 0, 255)
ISLAND_BG_COLOR = Color.new(190, 190, 190, 255)
SCREEN_BG_COLOR = {
  win: SKYBLUE,
  normal: Color.new(40, 40, 40, 255)
}

RESTART_BTN_COLOR = Color.new(75, 59, 255, 255)
RESTART_BTN_BORDER_COLOR = Color.new(200, 64, 218, 255)
RESTART_BTN_SEGMENTS = 8

SIZE_TRANSITION_DURATION = 0.5

DEBUG_EDGES = false
#DEBUG_EDGES = true

# Check that the board (window) size is sane!
#
# Change this to false if you want to use
# very large/small board (window) sizes.
if true
#if false
  sane_width  = 160..2560
  sane_height = 160..1440
  unless sane_width.include?(SCREEN_WIDTH) && sane_height.include?(SCREEN_HEIGHT)
    raise "A window size of #{SCREEN_WIDTH}x#{SCREEN_HEIGHT} does not seem sane. Aborting."
  end
end

##############
###  Edge  ###
##############

class Edge
  class << self
    attr_accessor :win_shader, :win_shader_loc
  end

  attr_reader :cell_tl, :cell_br, :edge_start, :edge_end,
              :draw_rect, :mouse_hover_rect, :click_rect,
              :connected, :bridge_count

  attr_accessor :hover, :show_preview

  def initialize(_tl, _br, _bridge_count)
    @id = "#{_tl.x}_#{_tl.y}-#{_br.x}_#{_br.y}"
    @bridge_count = _bridge_count
    @connected = 0

    @cell_tl = _tl
    @cell_br = _br
    @orient = if _tl.x == _br.x
                :v
              elsif _tl.y == _br.y
                :h
              else
                raise "Not vert or horiz aligned #{_tl.inspect}, #{_br.inspect}"
              end

    tl_cent = _tl.center_pixel
    br_cent = _br.center_pixel
    start_offset = BRIDGE_START_OFFSET[@orient]
    @edge_start = tl_cent + start_offset
    @edge_end   = br_cent - start_offset

    #printf "Edge: <%03d, %03d> to <%03d,%03d>\n", @edge_start.x, @edge_start.y, @edge_end.x, @edge_end.y

    @center = tl_cent.lerp(br_cent, 0.5)

    @draw_rect = mkrect(BRIDGE_THICKNESS, false, true)
    @mouse_hover_rect = mkrect(BRIDGE_MOUSE_HOVER_THICKNESS, true, false)
    @hover = false
    @show_preview = false
  end

  def inspect
    name = case @orient
           when :v then 'VEdge'
           when :h then 'HEdge'
           end
    fields = [
      :edge_start,
      :edge_stop,
      :draw_rect
    ].map do |f|
      "#{f}=#{send(f)}"
    end.join(' ')
    "#{name}<#{fields}>"
  end

  def mkrect(padding, include_endcap, save_offset_vector)
    endcap = if include_endcap
               padding
             else
               0
             end

    rec = Rectangle.new

    s_to_e = @edge_end - @edge_start

    case @orient
    when :v
      left = s_to_e.rotateCW90.normalize.scale(padding)
      rec.position = @edge_start - left
      rec.width = 2 * padding
      rec.height = s_to_e.y
      rec.y -= endcap
      rec.height += 2 * endcap

      if save_offset_vector
        left.x += BRIDGE_MULTI_PADDING
        @pair_offset_a = rec.dup
        @pair_offset_b = rec.dup
        @pair_offset_a.position += left
        @pair_offset_b.position -= left

        @click_rect = @pair_offset_b.dup
        xright = @pair_offset_a.x + @pair_offset_a.width
        @click_rect.width = xright - @pair_offset_b.x
        @click_rect.y += BRIDGE_CLICK_ISLAND_PADDING
        @click_rect.height -= 2 * BRIDGE_CLICK_ISLAND_PADDING
      end
    when :h
      up = s_to_e.rotateCCW90.normalize.scale(padding)
      rec.position = @edge_start - up
      rec.width = s_to_e.x
      rec.height = 2 * padding
      rec.x -= endcap
      rec.width += 2 * endcap

      if save_offset_vector
        up.y += BRIDGE_MULTI_PADDING
        @pair_offset_a = rec.dup
        @pair_offset_b = rec.dup
        @pair_offset_a.position += up
        @pair_offset_b.position -= up

        @click_rect = @pair_offset_b.dup
        ydown = @pair_offset_a.y + @pair_offset_a.height
        @click_rect.height = ydown - @pair_offset_b.y
        @click_rect.x += BRIDGE_CLICK_ISLAND_PADDING
        @click_rect.width -= 2 * BRIDGE_CLICK_ISLAND_PADDING
      end
    end
    #puts "#{@id} #{@orient}: @click_rect=#{@click_rect}" if save_offset_vector
    rec
  end

  def tl
    @cell_tl
  end

  def br
    @cell_br
  end

  def min_bridge_count
    @min_bridge_count ||= [@cell_tl.total_bridges, @cell_br.total_bridges].min
  end

  def each_covered_cell(&block)
    @cell_tl.grid.each_cell_between(@cell_tl, @cell_br, &block)
  end

  def occupy_covered_cells
    each_covered_cell do |cell|
      cell.occupied_by_edge = true
    end
  end

  def release_covered_cells
    each_covered_cell do |cell|
      cell.occupied_by_edge = false
    end
  end

  def covered_cells_free?
    each_covered_cell do |cell|
      return false if cell.occupied_by_edge
    end
    true
  end

  def set_connected(newvalue)
    if (newvalue < 0) || (newvalue > MAX_BRIDGE_DENSITY)
      raise "bad @connected value: #{newvalue}"
    end
    if (@connected == 0) && (newvalue > 0)
      occupy_covered_cells
    else (@connected > 0) && (newvalue == 0)
      release_covered_cells
    end
    @connected = newvalue

    tl.update_connected_total
    br.update_connected_total

    @connected
  end

  def contains_point(p)
    CheckCollisionPointRec(p, @click_rect)
  end

  def remove_one_connection
    if @connected > 0
      set_connected(@connected - 1)
    end
  end

  def click
    case @connected
    when 0
      if covered_cells_free?
        set_connected 1
      end
    when 1
      if (min_bridge_count < 2) || (MAX_BRIDGE_DENSITY < 2)
        set_connected 0
      else
        set_connected 2
      end
    when 2
      set_connected 0
    end
  end

  def anticlick
    case @connected
    when 0
      if covered_cells_free?
        if (min_bridge_count < 2) || (MAX_BRIDGE_DENSITY < 2)
          set_connected 1
        else
          set_connected 2
        end
      end
    when 1
      set_connected 0
    when 2
      set_connected 1
    end
  end

  def preview_modify(state)
    return state unless show_preview
    case state
    when 0
      if covered_cells_free?
        1
      else
        0
      end
    when 1
      if (min_bridge_count < 2) || (MAX_BRIDGE_DENSITY < 2)
        0
      else
        2
      end
    when 2
      0
    end
  end

  def draw_edge(rect)
    win = tl.grid.win
    DrawRectangleRec(rect, win ? BRIDGE_COLOR_WIN : BRIDGE_COLOR)
    DrawRectangleLinesEx(rect, 1.0, win ? BRIDGE_BORDER_COLOR_WIN : BRIDGE_BORDER_COLOR)
  end

  def draw
    case preview_modify(@connected)
    when 0
      if DEBUG_EDGES
        draw_edge(draw_rect)
      end
    when 1
      draw_edge(draw_rect)
    when 2
      draw_edge(@pair_offset_a)
      draw_edge(@pair_offset_b)
    end
  end
end

class EdgeExtra < Edge
  def draw_edge(rect)
    if DEBUG_EDGES
      DrawRectangleLinesEx(rect, 1.0, BRIDGE_BORDER_COLOR)
    else
      super
    end
  end
end

################
###  Island  ###
################

class Island
  class << self
    attr_accessor :font, :font_shader,
                  :highlight_ring_shader, :highlight_ring_shader_loc,
                  :island_sdf_shader, :island_sdf_shader_loc
  end

  DIRECTIONS = [ :north, :south, :west, :east ]

  OPPOSITE_DIRECTION = {
    south: :north,
    north: :south,
    east: :west,
    west: :east
  }

  attr_reader :x, :y,
              :edge_east, :edge_south,
              :grid

  attr_accessor :north, :south, :west, :east,
                :edge_west, :edge_north,
                :available,
                :occupied_by_edge,
                :fixed_bridge_count,
                :marker, :hover, :hover_preview

  def initialize(_grid, _x, _y)
    @available = true
    @occupied_by_edge = false

    @grid = _grid
    @x = _x
    @y = _y

    # bridge count for each direction
    @north = 0
    @south = 0
    @west  = 0
    @east  = 0

    @edge_north = nil
    @edge_south = nil
    @edge_west  = nil
    @edge_east  = nil

    @fixed_bridge_count = nil

    @highlight_ring = Vector4.new
    @highlight_ring.z = ISLAND_HIGHLIGHT_RING_RADIUS

    @island_sizes = [0] * 4
    @island_data = Vector4.new(
      center_pixel.x,
      center_pixel.y,
      0.0,
      0.0
    )
    @island_data.w = rand

    now = GetTime()
    @size_transition_start_time = now
    @size_transition_end_time = now + (SIZE_TRANSITION_DURATION * 1.0)
    @prev_connected_total = 9
    @connected_total = 0
  end

  def inspect
    name = empty? ? 'Cell' : 'Island'
    fields = [
      :x, :y,
      :north, :south, :west, :east,
      :available
    ].map do |f|
      "#{f}=#{send(f)}"
    end.join(' ')
    "#{name}<#{fields}>"
  end

  def max_x
    @grid.max_x
  end

  def max_y
    @grid.max_y
  end

  def valigned_with(other)
    x == other.x
  end

  def haligned_with(other)
    y == other.y
  end

  def current_bridge_count
    @north + @south + @west + @east
  end

  def total_bridges
    if @fixed_bridge_count.nil?
      current_bridge_count
    else
      @fixed_bridge_count
    end
  end

  def freeze_bridge_count
    reset_connection_total
    @fixed_bridge_count = total_bridges
    @island_sizes[3] = @fixed_bridge_count
  end

  def reset_connection_total
    @prev_connected_total = 9
    @connected_total = 0
  end

  def get_connected_total
    total = 0
    total += @edge_north.connected if @edge_north
    total += @edge_south.connected if @edge_south
    total += @edge_west.connected  if @edge_west
    total += @edge_east.connected  if @edge_east
    total
  end

  def update_connected_total
    @prev_connected_total = @connected_total
    @connected_total = get_connected_total

    if @prev_connected_total != @connected_total
      @size_transition_start_time = GetTime()
      @size_transition_end_time = @size_transition_start_time + SIZE_TRANSITION_DURATION
    end

    @connected_total
  end

  def connected_total
    @connected_total ||= get_connected_total
  end

  def prev_connected_total
    @prev_connected_total ||= 9
  end

  def connected_count_correct?
    connected_total == total_bridges
  end

  def connected_count_overload?
    connected_total > total_bridges
  end

  def empty?
    total_bridges < 1
  end

  def island?
    available && !empty?
  end

  def add_to_bridge_count(value, dir)
    curvalue = send(dir)
    curvalue += value
    send("#{dir}=", curvalue)
  end

  def each_neighboring_cell(&block)
    @grid.yield_cell(x - 1, y, &block)
    @grid.yield_cell(x + 1, y, &block)
    @grid.yield_cell(x, y - 1, &block)
    @grid.yield_cell(x, y + 1, &block)
  end
  
  def has_island_direct_neighbors
    each_neighboring_cell do |cell|
      cell.island?
    end
  end

  def fix_bridge_counts
    DIRECTIONS.each do |dir|
      neighbor = @grid.get_island_by_direction(self, dir)
      if neighbor
        opp_dir = OPPOSITE_DIRECTION[dir]
        self_count = send(dir)
        ngbr_count = neighbor.send(opp_dir)
        if self_count != ngbr_count
          if self_count == 0
            send("#{dir}=", ngbr_count)
          elsif ngbr_count == 0
            neighbor.send("#{opp_dir}=", self_count)
          else
            min_count = [self_count, ngbr_count].min
            send("#{dir}=", min_count)
            neighbor.send("#{opp_dir}=", min_count)
          end
        end
      end
    end
  end

  def mkisland!
    each_neighboring_cell do |cell|
      cell.available = false
    end
    fix_bridge_counts
    @occupied_by_edge = false
  end

  def tile_pixel_tl
    @tile_pixel_tl ||= Vector2.new(x * TILE_SIZE, y * TILE_SIZE) + @grid.origin_pixel
  end

  def center_pixel
    @center_pixel ||= tile_pixel_tl + TILE_CENTER_OFFSET
  end

  def center_pixel_inner_bg_offset
    @center_pixel_inner_bg_offset ||= center_pixel + Vector2.new(1.25, 1.25)
  end

  def contains_point(p)
    center_pixel.distance(p) < ISLAND_OUTER_RADIUS
  end

  def neighbors_with_edge(skip)
    list = []
    list << @edge_east.br  if @edge_east
    list << @edge_west.tl  if @edge_west
    list << @edge_south.br if @edge_south
    list << @edge_north.tl if @edge_north
    list.delete(skip) if skip
    list
  end

  def has_loop?(skip = nil)
    return true if marker
    @marker = true
    
    neighbors_with_edge(skip).any? do |neighbor|
      neighbor.has_loop?(self)
    end
  end

  def create_edge(neighbor, count)
    edge = Edge.new(self, neighbor, count)
    if @grid.has_loop_with?(edge)
      #puts "loop detected"
      nil
    else
      edge
    end
  end

  def build_edges!
    if @east > 0
      cell_east = @grid.get_island_east_of(self)
      if cell_east
        if @east != cell_east.west
          raise "self[#{x}, #{y}].east (#{@east}) does not match cell_east[#{cell_east.x}, #{cell_east.y}].west (#{cell_east.west})"
        end
        @edge_east = create_edge(cell_east, @east)
        if @edge_east
          cell_east.edge_west = @edge_east
          @grid.edges << @edge_east
        end
      else
        raise "why is cell_east nil but @east == #{@east}?"
      end
    end

    if @south > 0
      cell_south = @grid.get_island_south_of(self)
      if cell_south
        if @south != cell_south.north
          raise "self[#{x}, #{y}].south (#{@south}) does not match cell_south[#{cell_south.x}, #{cell_south.y}].north (#{cell_south.north})"
        end
        @edge_south = create_edge(cell_south, @south)
        if @edge_south
          cell_south.edge_north = @edge_south
          @grid.edges << @edge_south
        end
      else
        raise "why is cell_south nil but @south == #{@south}?"
      end
    end
  end

  def build_all_possible_edges!
    if @edge_east.nil?
      cell_east = @grid.get_island_east_of(self)
      if cell_east #&& !@grid.crosses_existing_line(self, cell_east)
        @edge_east = EdgeExtra.new(self, cell_east, @east)
        if @edge_east
          cell_east.edge_west = @edge_east
          @grid.edges << @edge_east
        end
      end
    end

    if @edge_south.nil?
      cell_south = @grid.get_island_south_of(self)
      if cell_south #&& !@grid.crosses_existing_line(self, cell_south)
        @edge_south = EdgeExtra.new(self, cell_south, @south)
        if @edge_south
          cell_south.edge_north = @edge_south
          @grid.edges << @edge_south
        end
      end      
    end
  end

  OFFSET_HACK_VALUES = {
    1 => Vector2.new(1.5, 0),
    2 => Vector2.new(0.5, 0),
    3 => Vector2.new(0.25, 0.25),
    3 => Vector2.new(1, 0)
  }
  OFFSET_HACK_BY_TOTAL_BRIDGES = Hash.new(Vector2.zero).merge(OFFSET_HACK_VALUES)

  def text_offset_hack
    OFFSET_HACK_BY_TOTAL_BRIDGES[total_bridges]
  end

  def build_text!
    @text = total_bridges.to_s
    @fontSize = 100
    size = Island.font.measure_text(@text, @fontSize, 0).scale(0.5)
    r = Math.sqrt((size.x ** 2) + (size.y ** 2))    
    @fontSize *= ISLAND_TEXT_RADIUS / r
    @fontSize = @fontSize.floor.to_i
    @text_rect = Rectangle.new
    @text_rect.size = Island.font.measure_text(@text, @fontSize, 0) 
    @text_rect.position = center_pixel - @text_rect.size.scale(0.5) + text_offset_hack
  end

  def find_existing_neighbor(dir)
    @grid.get_island_by_direction(self, dir)
  end

  def find_neighbor(dir)
    ngbr = find_existing_neighbor(dir)
    return ngbr if ngbr
    @grid.get_available_skipped_cells.sample
  end

  def find_edge(dir)
    case dir
    when :west  then @edge_west
    when :east  then @edge_east
    when :north then @edge_north
    when :south then @edge_south
    end    
  end

  def directions_with_neighbors
    DIRECTIONS.select do |dir|
      send(dir) > 0
    end
  end

  def directions_without_neighbors
    DIRECTIONS.select do |dir|
      send(dir) < 1
    end
  end

  def other_existing_neighbor(notdir)
    dirs = directions_with_neighbors
    dirs.delete(notdir) if notdir
    return nil if dirs.empty?
    neighbor_dir = dirs.sample
    [ find_existing_neighbor(neighbor_dir), neighbor_dir ]
  end

  def available_directions
    d = DIRECTIONS.dup
    d.delete(:west)  if (west  >= MAX_BRIDGE_DENSITY) || (x == 0)
    d.delete(:east)  if (east  >= MAX_BRIDGE_DENSITY) || (x == max_x)
    d.delete(:north) if (north >= MAX_BRIDGE_DENSITY) || (y == 0)
    d.delete(:south) if (south >= MAX_BRIDGE_DENSITY) || (y == max_y)
    d
  end

  def directions_available_for_new_node
    available_directions - directions_with_neighbors
  end

  def add_random_bridge(notdir)
    avail = available_directions
    return if avail.empty?
    dir = avail.sample
    if notdir
      return if dir == notdir
    end
    neighbor = find_neighbor(dir)
    if neighbor
      @grid.add_bridge(self, neighbor, dir)
    end
  end

  def add_bridges(n, notdir)
    n.times do
      add_random_bridge(notdir)
    end
  end

  def is_not_adjacent_to_island?
    each_neighboring_cell do |cell|
      if cell && !cell.empty?
        return false
      end
    end
    true
  end

  def attempt_connect_to_line
    directions_without_neighbors.shuffle.each do |dir|
      @grid.each_available_cell_until_edge(self, dir) do |cell|
        if cell.occupied_by_edge && cell.is_not_adjacent_to_island?
          cell.mkisland!
          return true
        end
      end
    end
    false
  end

  def boost_existing_bridge_once
    dirs = directions_with_neighbors
    dirs.shuffle.each do |dir|
      self_count = send(dir)
      if self_count < MAX_BRIDGE_DENSITY
        opp_dir = OPPOSITE_DIRECTION[dir]
        neighbor = find_existing_neighbor(dir)
        ngbr_count = neighbor.send(opp_dir)
        if ngbr_count < MAX_BRIDGE_DENSITY
          self_count += 1
          ngbr_count += 1

          send("#{dir}=", self_count)
          neighbor.send("#{opp_dir}=", ngbr_count)
          return
        end
      end
    end
  end

  def boost_existing_bridges
    3.times do
      boost_existing_bridge_once
    end
  end

  def erode
    dir = directions_with_neighbors.sort do |a,b|
      send(b) <=> send(a)
    end.first
    count = send(dir)
    return unless count > 1
    neighbor = @grid.get_island_by_direction(self, dir)
    if neighbor
      opp_dir = OPPOSITE_DIRECTION[dir]
      count -= 1
      send("#{dir}=", count)
      neighbor.send("#{opp_dir}=", count)
    end
  end

  def is_win?
    connected_total == total_bridges    
  end

  def recursive_mark!(check_win = false)
    return if marker
    if check_win
      if is_win?
        @marker = true
      else
        return
      end
    else
      @marker = true
    end
    directions_with_neighbors.each do |dir|
      neighbor = @grid.get_island_by_direction(self, dir)
      if neighbor
        neighbor.recursive_mark!
      end
    end
  end

  def draw_hover_highlight
    SetShaderValue(Island.highlight_ring_shader,
                   Island.highlight_ring_shader_loc[:time],
                   GetTime(),
                   SHADER_UNIFORM_FLOAT)

    @highlight_ring.x = center_pixel.x
    @highlight_ring.y = center_pixel.y
    @highlight_ring.w = current_bridge_count

    SetShaderValue(Island.highlight_ring_shader,
                   Island.highlight_ring_shader_loc[:highlight_ring],
                   @highlight_ring,
                   SHADER_UNIFORM_VEC4)

    BeginShaderMode(Island.highlight_ring_shader) do
      DrawCircleV(center_pixel,
                  2.0 * ISLAND_OUTER_RADIUS,
                  WHITE)
    end
  end

  def ring_color
    conn  = connected_total
    total = total_bridges

    if conn == total
      GREEN
    elsif conn > total
      MAROON
    else
      DARKGREEN
    end
  end

  def ring_color_id
    conn  = connected_total
    total = total_bridges

    if conn == total
      1
    elsif conn > total
      -1
    else
      0
    end    
  end

  def draw_old
    if false
    DrawCircleGradient(
      center_pixel +
      ISLAND_SHADOW_OFFSET,
      ISLAND_OUTER_RADIUS +
      ISLAND_SHADOW_MARGIN,
      ColorAlpha(BLACK, 0.55),
      BLANK)
    end

    DrawCircleV(center_pixel,
                ISLAND_OUTER_RADIUS,
                BLACK);

    current_ring_color = ring_color
    DrawCircleV(center_pixel,
                ISLAND_MIDDLE_RADIUS,
                ColorLerp(BLACK, current_ring_color, 0.666));

    DrawCircleV(center_pixel_inner_bg_offset,
                ISLAND_INNER_RADIUS,
                ISLAND_BG_COLOR)

    DrawRing(center_pixel,
             ISLAND_INNER_RADIUS,
             ISLAND_OUTER_RADIUS,
             0.0,
             360.0,
             ISLAND_RING_SEGMENTS,
             current_ring_color)

    #DrawCircleLinesV(center_pixel, ISLAND_OUTER_RADIUS, ColorAlpha(BLACK, 0.5));

    draw_hover_highlight if hover
  end

  def size_transition_fade
    now = GetTime()
    if now > @size_transition_end_time
      @prev_connected_total = @connected_total
      1.0
    else
      delta = @size_transition_end_time - @size_transition_start_time
      progress = now - @size_transition_start_time
      progress / delta
    end
  end

  def draw
    if Island.island_sdf_shader_loc[:time] >= 0
      SetShaderValue(Island.island_sdf_shader,
                     Island.island_sdf_shader_loc[:time],
                     GetTime(),
                     SHADER_UNIFORM_FLOAT)
    end

    @island_data.z = size_transition_fade
    SetShaderValue(Island.island_sdf_shader,
                   Island.island_sdf_shader_loc[:island_data],
                   @island_data,
                   SHADER_UNIFORM_VEC4)

    color_id = ring_color_id
    @island_sizes[0] = @prev_connected_total
    @island_sizes[1] = @connected_total
    @island_sizes[2] = color_id
    @island_sizes[3] = (ring_color_id == 1) ? 9 : total_bridges
    SetShaderValue(Island.island_sdf_shader,
                   Island.island_sdf_shader_loc[:island_sizes],
                   @island_sizes,
                   SHADER_UNIFORM_IVEC4)

    BeginShaderMode(Island.island_sdf_shader) do
      DrawCircleV(center_pixel,
                  1.5 * ISLAND_MOUSE_RADIUS,
                  BLACK);
    end
  end

  def text_alpha
    if @prev_connected_total == 9
      fade = size_transition_fade
      fade * fade * fade
    else
      1.0
    end
  end

  def draw_text
    DrawTextEx(Island.font,
               @text,
               @text_rect.position,
               @fontSize,
               0.0,
               ColorAlpha(BLACK, text_alpha))
  end
end

##############
###  Grid  ###
##############

class Grid
  attr_reader :max_x, :max_y,
              :width, :height,
              :edges, :win

  def initialize(_width = GRID_WIDTH, _height = GRID_HEIGHT)
    @width  = _width
    @height = _height
    @win = false
    @max_x = @width - 1
    @max_y = @height - 1
    @xrange = (0..@max_x)
    @yrange = (0..@max_y)
    @cell_count = @width * @height
    @edges = []
    @cells = Array.new(@cell_count) do |i|
      Island.new(self, *index_to_xy(i))
    end
  end

  def origin_pixel
    @origin_pixel ||= Vector2.new( SCREEN_PADDING, SCREEN_PADDING )
  end

  def index_to_xy(i)
    i.divmod(height)
  end

  def xy_to_index(x, y)
    (x * height) + y
  end

  def get_cell(x, y)
    return nil unless @xrange.include?(x)
    return nil unless @yrange.include?(y)
    @cells[xy_to_index(x, y)]
  end
  alias_method '[]', :get_cell

  def yield_cell(x, y)
    cell = get_cell(x, y)
    yield cell if cell
  end

  def each_available_cell_until_edge(cell, dir)
    x, y = cell.x, cell.y
    case dir
    when :west
      (x - 1).downto(0) do |x_west|
        yield get_cell(x_west, y)
      end

    when :east
      (x + 1).upto(@max_x) do |x_east|
        yield get_cell(x_east, y)
      end

    when :north
      (y - 1).downto(0) do |y_north|
        yield get_cell(x, y_north)
      end

    when :south      
      (y + 1).upto(@max_y) do |y_south|
        yield get_cell(x, y_south)
      end
    end
  end

  def available_cell_until_edge(cell, dir)
    list = []
    each_available_cell_until_edge(cell, dir) do |cell|
      list << cell
    end
    list
  end

  def available_new_island_cells_in_dir(cell, dir)
    available_cell_until_edge(cell, dir).reject do |other|
      dist = (cell.x - other.x).abs + (cell.y - other.y).abs
      other.has_island_direct_neighbors || (dist == 1)
    end
  end

  def get_island_west_of(cell)
    x, y = cell.x, cell.y
    @get_island_skipped_cells = []
    (x - 1).downto(0) do |x_west|
      cell_west = get_cell(x_west, y)
      return cell_west unless cell_west.empty?
      @get_island_skipped_cells << cell_west
    end
    nil
  end

  def get_island_east_of(cell)
    x, y = cell.x, cell.y
    @get_island_skipped_cells = []
    (x + 1).upto(@max_x) do |x_east|
      cell_east = get_cell(x_east, y)
      return cell_east unless cell_east.empty?
      @get_island_skipped_cells << cell_east
    end
    nil
  end

  def get_island_north_of(cell)
    x, y = cell.x, cell.y
    @get_island_skipped_cells = []
    (y - 1).downto(0) do |y_north|
      cell_north = get_cell(x, y_north)
      return cell_north unless cell_north.empty?
      @get_island_skipped_cells << cell_north
    end
    nil    
  end

  def get_island_south_of(cell)
    x, y = cell.x, cell.y
    @get_island_skipped_cells = []
    (y + 1).upto(@max_y) do |y_south|
      cell_south = get_cell(x, y_south)
      return cell_south unless cell_south.empty?
      @get_island_skipped_cells << cell_south
    end
    nil    
  end

  def get_island_by_direction(cell, dir)
    case dir
    when :west  then get_island_west_of(cell)
    when :east  then get_island_east_of(cell)
    when :north then get_island_north_of(cell)
    when :south then get_island_south_of(cell)
    end
  end

  def get_available_skipped_cells
    @get_island_skipped_cells.select(&:available)
  end

  def each_cell_between(a, b, &block)
    if a.valigned_with(b)
      a, b = b, a if a.y > b.y
      (a.y + 1).upto(b.y - 1) do |yi|
        yield_cell(a.x, yi, &block)
      end
    elsif a.haligned_with(b)
      a, b = b, a if a.x > b.x
      (a.x + 1).upto(b.x - 1) do |xi|
        yield_cell(xi, a.y, &block)
      end
    end
  end

  def random_cell
    get_cell(rand(width), rand(height))
  end

  def available_cells
    @cells.select do |cell|
      cell.available #&& cell.has_island_direct_neighbors
    end
  end

  def random_available_cell
    available_cells.sample
  end

  def each_edge
    @edges.each do |edge|
      yield edge
    end
  end

  def each_island
    @cells.each do |cell|
      unless cell.empty?
        yield cell
      end
    end
  end

  def islands
    @cells.select(&:available).reject(&:empty?)
  end

  def islands_available_for_new_node
    islands.select do |island|
      dirs = island.directions_available_for_new_node
      dirs.length > 0
    end
  end

  def remote_islands
    islands.sort do |a, b|
      b.total_bridges <=> a.total_bridges
    end.first(4)
  end

  def islands_with_n_bridges(n, or_greater = false)
    islands.select do |island|
      if or_greater
        island.total_bridges >= n
      else
        island.total_bridges == n
      end
    end
  end

  def crosses_existing_line(a, b)
    each_cell_between(a, b) do |cell|
      return true if cell.occupied_by_edge
    end
    false
  end

  def mark_line_occupied(a, b)
    each_cell_between(a, b) do |cell|
      cell.occupied_by_edge = true
    end
  end

  def basic_add_vbridge(n, s, bcount = 1)
    return if crosses_existing_line(n, s)
    dist = (s.y - n.y).abs
    return if dist < 2
    n.south += bcount
    s.north = n.south
    n.mkisland!
    s.mkisland!
    mark_line_occupied(n, s)
  end

  def add_vbridge(n, s, bcount = 1)
    if (n.south == MAX_BRIDGE_DENSITY) || (s.north == MAX_BRIDGE_DENSITY)
      # if n.south == MAX_BRIDGE_DENSITY
      #   puts "n.south == MAX_BRIDGE_DENSITY"
      # elsif s.north == MAX_BRIDGE_DENSITY
      #   puts "s.north == MAX_BRIDGE_DENSITY"
      # else
      #   puts "Impossibe MAX_BRIDGE_DENSITY error n s"
      # end
      return
    end
    unless s.empty?
      tiledist = s.y - n.y
      if tiledist >= 5
        get_island_south_of(n)
        alt = get_available_skipped_cells.reject(&:has_island_direct_neighbors).sample
        if alt
          n_alt_dist = (n.y - alt.y).abs
          alt_s_dist = (alt.y - s.y).abs
          if (n_alt_dist > 1) && (alt_s_dist > 1)
            basic_add_vbridge(n, alt, bcount)
            basic_add_vbridge(alt, s, bcount)
            return
          # else
          #   puts "Rejecte n s alt (dist)"
          end
        end
      end
    end
    basic_add_vbridge(n, s, bcount)
  end

  def basic_add_hbridge(w, e, bcount = 1)
    return if crosses_existing_line(w, e)
    dist = (e.x - w.x).abs
    return if dist < 2
    w.east += bcount
    e.west = w.east
    w.mkisland!
    e.mkisland!
    mark_line_occupied(w, e)
  end

  def add_hbridge(w, e, bcount = 1)
    if (w.east == MAX_BRIDGE_DENSITY) || (e.west == MAX_BRIDGE_DENSITY)
      # if w.east == MAX_BRIDGE_DENSITY
      #   puts "w.east == MAX_BRIDGE_DENSITY"
      # elsif e.west == MAX_BRIDGE_DENSITY
      #   puts "e.west == MAX_BRIDGE_DENSITY"
      # else
      #   puts "Impossibe MAX_BRIDGE_DENSITY error w e"
      # end
      return
    end
    unless e.empty?
      tiledist = e.x - w.x
      if tiledist >= 5
        get_island_east_of(w)
        alt = get_available_skipped_cells.reject(&:has_island_direct_neighbors).sample
        if alt
          w_alt_dist = (w.x - alt.x).abs
          alt_e_dist = (alt.x - e.x).abs
          if (w_alt_dist > 1) && (alt_e_dist > 1)
            basic_add_hbridge(w, alt, bcount)
            basic_add_hbridge(alt, e, bcount)
            return
          # else
          #   puts "Rejecte w e alt (dist)"
          end
        end
      end
    end
    basic_add_hbridge(w, e, bcount)
  end

  def add_bridge(cell_self, cell_ngbr, dir, bcount = 1)
    case dir
    when :west  then add_hbridge(cell_ngbr, cell_self, bcount)
    when :east  then add_hbridge(cell_self, cell_ngbr, bcount)
    when :north then add_vbridge(cell_ngbr, cell_self, bcount)
    when :south then add_vbridge(cell_self, cell_ngbr, bcount)
    end
  end

  def build_islands_recursive(island, depth)
    return nil if island.nil?
    island.mkisland!
    fromdir = nil
    
    while (depth > 0) && island
      num_bridges = (depth > 7) ? 7 : depth
      depth -= 1
      island.add_bridges(num_bridges, fromdir)
      island, fromdir = island.other_existing_neighbor(fromdir)
    end
    island
  end

  def erode_islands
    busy_islands = islands_with_n_bridges(4, true).shuffle
    erode_count = busy_islands.length / 6
    busy_islands.first(erode_count).each do |island|
      island.erode
    end
  end

  def add_more_random_connections(max = 3)
    islands.each do |island|
      if island.attempt_connect_to_line
        max -= 1
        return if max < 1
      end
    end
  end

  def boost_remote_islands
    3.times do
      boost = remote_islands.shuffle.first
      boost.attempt_connect_to_line
      boost.boost_existing_bridges
    end
  end

  def remove_double_8s
    each_island do |island|
      island.directions_with_neighbors do |dir|
        if island.total_bridges > 7
          neighbor = get_island_by_direction(island, dir)
          if neighbor
            opp_dir = OPPOSITE_DIRECTION[dir]
            if neighbor.total_bridges > 7
              send("#{dir}=", 0)
              neighbor.send("#{opp_dir}=", 0)
            end
          end
        end
      end
    end
  end

  def cleanup_build
    case GAMEMODE
    when :easy
      erode_islands
    when :hard
      #add_more_random_connections
      boost_remote_islands
      #remove_double_8s
    end
  end

  def freeze_bridge_counts
    islands.each do |island|
      island.freeze_bridge_count
    end
  end

  def add_island_extension(first = false)
    @cycle_step += 1
    island = if first
               random_cell
             else
               islands_available_for_new_node.sample
             end
    return nil if island.nil?
    island.directions_available_for_new_node.shuffle.each do |dir|
      cells = available_new_island_cells_in_dir(island, dir)
      next if cells.empty?
      cell = cells.sample
      next if cell.has_island_direct_neighbors
      dist = (island.x - cell.x).abs + (island.y - cell.y).abs
      next if dist == 1
      #puts "pre-add_bridge: dx #{island.x - cell.x}, dy #{island.y - cell.y} island=<#{island.x},#{island.y}> cell=<#{cell.x},#{cell.y}> dist=#{dist}"
      add_bridge(island, cell, dir, BCOUNT_POOL.sample)
      return cell
    end
    # none of the directions were usable
    nil
  end

  def build_max_puzzle
    extra_attempts = 10
    loop do 
      new_island = add_island_extension
      break if extra_attempts < 1
      if new_island.nil? || (islands.length >= MINIMUM_ISLANDS)
        extra_attempts -= 1
      end
      if 0 == (@cycle_step % 100)
        puts "cycle step #{@cycle_step}"
      end
      if @cycle_step > 1000
        puts "max cycle step reached"
        break
      end
    end
  end

  def build_island_network!
    @cycle_step = 0
    add_island_extension(true)
    build_max_puzzle
    puts "*** Max Puzzle (#{@cycle_step} cycle steps, #{islands.length} islands) ***"

    # islands.each.with_index do |island,i|
    #   print "#{i}: "
    #   p island
    # end

    # case GAMEMODE
    # when :easy
    #   @last = build_islands_recursive(random_available_cell, 5)
    #   build_islands_recursive(@last, 3)
    #   @last = build_islands_recursive(random_available_cell, 4)
    #   build_islands_recursive(@last, 3)
    #   build_islands_recursive(remote_islands.sample, 3)
    #   build_islands_recursive(remote_islands.sample, 2)

    # when :hard
    #   @last = build_islands_recursive(random_available_cell, 9)
    #   build_islands_recursive(@last, 6)
    #   @last = build_islands_recursive(random_available_cell, 5)
    #   build_islands_recursive(@last, 5)
    #   @last = build_islands_recursive(remote_islands.sample, 4)
    #   build_islands_recursive(@last, 2)
    #   build_islands_recursive(@last, 3)
    #   @last = build_islands_recursive(remote_islands.sample, 4)
    #   build_islands_recursive(@last, 3)
    #   build_islands_recursive(@last, 3)
    #   @last = build_islands_recursive(remote_islands.sample, 4)
    #   build_islands_recursive(@last, 3)
    #   build_islands_recursive(@last, 3)
    #   build_islands_recursive(remote_islands.sample, 3)
    #   build_islands_recursive(remote_islands.sample, 3)
    #   build_islands_recursive(remote_islands.sample, 3)
    #   build_islands_recursive(remote_islands.sample, 3)
    # end

    # cleanup_build

    freeze_bridge_counts
  end

  def build_edges!
    @edges = []
    each_island do |cell|
      cell.build_edges!
    end
    each_island do |cell|
      cell.build_all_possible_edges!
    end
  end

  def reset_occupied_flags
    @cells.each do |cell|
      cell.occupied_by_edge = false
    end
  end

  def build_text!
    each_island do |cell|
      cell.build_text!
    end
  end

  def grid_text
    (0..@max_y).to_a.map do |y|
      (0..@max_x).to_a.map do |x|
        cell = get_cell(x, y)
        if !cell.available
          '  .  '
        elsif cell.empty?
          ' < > '
        else
          "#{cell.west}[#{cell.total_bridges}]#{cell.east}"
        end
      end.join(' ')
    end.join("\n")
  end

  def print_grid
    puts
    puts grid_text
    puts
  end

  def post_build_actions
    begin
      reset_occupied_flags
      build_text!
    rescue => e
      puts "ERROR - last grid was:"
      print_grid
      raise e
    end    
  end

  def build!
    #puts "[BUILD START]]"
    begin
      build_island_network!
      build_edges!
      post_build_actions
    rescue => e
      puts "ERROR - last grid was:"
      print_grid
      raise e
    end
  end

  def has_loop_with?(edge)
    each_island do |cell|
      cell.marker = false
    end

    edge.tl.marker = true
    edge.br.has_loop?
  end

  def connected?(check_win = false)
    each_island do |cell|
      cell.marker = false
    end

    islands.sample.recursive_mark!(check_win)

    each_island do |cell|
      return false unless cell.marker
    end
    true
  end

  def rebuild_required?
    return true if islands.length < MINIMUM_ISLANDS
    !connected?
  end

  def is_win?
    islands.all? do |island|
      island.is_win?
    end
  end

  def check_for_win
    if is_win?
      @win = true
      puts "Win!"
    end
  end

  def finish_drag(mouse_pos)
    if @preview_edge
      @preview_edge.click
      check_for_win
    end
  end

  def preview_drag_result(mouse_pos)
    return if @drag_src.contains_point(mouse_pos)

    relmouse = mouse_pos - @drag_src.center_pixel

    dir = if relmouse.x.abs > relmouse.y.abs
            # Horizontal
            if relmouse.x > 0
              :east
            else
              :west
            end
          else
            # Vertical
            if relmouse.y > 0
              :south
            else
              :north
            end
          end

    @preview_edge = @drag_src.find_edge(dir)
    if @preview_edge
      @preview_edge.show_preview = true
    end
  end

  def handle_mouse_input(mouse_pos, left_pressed, left_released, right_pressed, right_released)
    return unless IsCursorOnScreen()

    if @preview_edge
      @preview_edge.show_preview = false
      @preview_edge = nil
    end

    if @hover
      @hover.hover = false
      @hover = nil
    end

    each_island do |island|
      if CheckCollisionPointCircle(mouse_pos, island.center_pixel, ISLAND_MOUSE_RADIUS)
        island.hover = true
        @hover = island

        unless @drag_src
          if left_pressed
            @drag_src = island
          end
        end
        break
      end
    end

    if left_released
      if @drag_src
        preview_drag_result(mouse_pos)
        finish_drag(mouse_pos)
        @drag_src = nil
      end
    elsif @drag_src
      preview_drag_result(mouse_pos)
    end

    unless @drag_src
      if right_released
        each_edge do |edge|
          if edge.contains_point(mouse_pos)
            edge.remove_one_connection
            check_for_win
          end
        end
      end
    end
  end

  def _draw_edges
    @edges.each do |edge|
      edge.draw
    end
  end

  def draw_edges
    if @win
      curtime = GetTime()
      SetShaderValue(Edge.win_shader,
                     Edge.win_shader_loc[:time],
                     curtime,
                     SHADER_UNIFORM_FLOAT)

      BeginShaderMode(Edge.win_shader) do
        _draw_edges
      end
    else
      _draw_edges
    end
  end

  def draw_islands
    each_island do |island|
      island.draw
    end
  end

  def draw_island_text
    BeginShaderMode(Island.font_shader) do
      each_island do |island|
        island.draw_text
      end
    end
  end

  def draw_hover_highlight
    @hover.draw_hover_highlight if @hover
  end

  def draw
    draw_edges
    draw_islands
    draw_island_text
    draw_hover_highlight
  end
end

##############
### main() ###
##############

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, 'raylib [easy_raylib] example - bridges')

SetTargetFPS(60)

def prepare_shader_locs(shader, loc_names)
  loc_names.map do |name|
    loc = GetShaderLocation(shader, name.to_s)
    [ name, loc ]
  end.to_h
end

def prepare_shader(name, save_obj, uniform_names, save_accessor_prefix = name)
  [ :resolution,
    :time
  ].each do |auto_name|
    uniform_names << auto_name unless uniform_names.include?(auto_name)
  end

  #Island.highlight_ring_shader
  filename = "#{name}.frag.glsl"
  shader = LoadShader(nil, File.join(SHADER_DIR, filename))
  raise "Error loading shader program #{filename}" unless shader.valid?

  #Island.highlight_ring_shader_loc
  locs = prepare_shader_locs(shader, uniform_names)

  if locs[:resolution] >= 0
    SetShaderValue(shader,
                   locs[:resolution],
                   [SCREEN_WIDTH, SCREEN_HEIGHT],
                   SHADER_UNIFORM_VEC2)
  end

  save_obj.send "#{save_accessor_prefix}_shader=",     shader
  save_obj.send "#{save_accessor_prefix}_shader_loc=", locs
end

###########
# Shaders #
###########

# Ring highlignt effext
prepare_shader(:highlight_ring, Island, [
                 :highlight_ring
               ])

# Island rendering as a modifyable SDF
prepare_shader(:island_sdf, Island, [
                 :island_sizes,
                 :island_data
               ])

# Edge win effext
prepare_shader(:edge_win, Edge, [], :win)

#################
# SDF font setup

fontData = File.read(File.join(TEXT_RESOURCES_DIR, 'anonymous_pro_bold.ttf'))
font = Font.new
font.baseSize = 16
font.glyphCount = 95

count_tmp = font.glyphCount.to_mut
font.glyphs = LoadFontData(fontData, 16, 0, 0, FONT_SDF, count_tmp)
font.glyphCount = count_tmp

atlas = GenImageFontAtlas(font, 95, 16, 4, 0)
font.texture = LoadTextureFromImage(atlas)
UnloadImage(atlas)

SetTextureFilter(font.texture, TEXTURE_FILTER_BILINEAR)

if font.valid?
  Island.font = font
else
  raise 'SDF font is not ready?!'
end

Island.font_shader = LoadShader(0, File.join(TEXT_SHADER_DIR, 'sdf.fs'))

############################
# build a random game board

def generate_random_game
  grid = Grid.new
  grid.build!
  rebuild_count = 0
  while grid.rebuild_required?
    if rebuild_count > 5
      #raise
      puts "Giving up - is the random generator broken?"
      exit
    end
    # ...and rebuild if the random generation had problens or was too simple
    print '*** Rebuilding!'
    case rebuild_count
    when 0
      puts
    when 1,2
      puts ' (again)'
    when 3,4,5,6
      puts " (attempt #{rebuild_count + 1})"
    when 7,8,9,10
      puts " (attempt #{rebuild_count + 1}) (sorry!)"
    else
      puts " (final attempt)"
    end
    grid = Grid.new()
    grid.build!
    rebuild_count += 1
  end

  grid
end

class RestartBtn
  def initialize
    @text = "Restart?"
    @font_size = 36
    @roundness = 0.25
    @line_width = 5.0
    @size = Island.font.measure_text(@text, @font_size, 0)
    @rect = Rectangle.new
    @rect.size = @size + (2 * TILE_PADDING)
    window_size = Vector2.new(SCREEN_WIDTH, SCREEN_HEIGHT)
    window_padding = Vector2.new(SCREEN_PADDING, SCREEN_PADDING).scale(2)
    @rect.position = window_size - @rect.size - window_padding
    @text_position = @rect.position + TILE_PADDING
  end

  def contains_point(p)
    CheckCollisionPointRec(p, @rect)
  end

  def draw(hover = false)
    DrawRectangleRounded(@rect,
                         @roundness,
                         RESTART_BTN_SEGMENTS,
                         if hover
                           RESTART_BTN_BORDER_COLOR
                         else
                           RESTART_BTN_COLOR
                         end)

    DrawRectangleRoundedLinesEx(@rect,
                                @roundness,
                                RESTART_BTN_SEGMENTS,
                                @line_width,
                                if hover
                                  RESTART_BTN_COLOR
                                else
                                  RESTART_BTN_BORDER_COLOR
                                end)

    DrawTextEx(Island.font,
               @text,
               @text_position,
               @font_size,
               0.0,
               if hover
                 BLACK
               else
                 WHITE
               end)
  end
end

def run_game(grid)
  winspinner = Vector2.new(0.5, 1.5)
  screenrect = Rectangle.new(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT)
  restart_btn = RestartBtn.new
  mouse_pos = Vector2.new

  loop do
    return true if WindowShouldClose()

    mouse_pos.copy GetMousePosition()
    left_pressed   = IsMouseButtonPressed( MOUSE_BUTTON_LEFT)
    left_released  = IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
    right_pressed  = IsMouseButtonPressed( MOUSE_BUTTON_RIGHT)
    right_released = IsMouseButtonReleased(MOUSE_BUTTON_RIGHT)
    grid.handle_mouse_input(mouse_pos,
                            left_pressed,
                            left_released,
                            right_pressed,
                            right_released)

    winspinner = winspinner.rotate(GetTime() * 0.001)

    BeginDrawing() do
      ClearBackground(SCREEN_BG_COLOR[grid.win ? :win : :normal])

      grid.draw()

      if grid.win
        # draw win message in silly colors & mild spinning/wobble abimation
        DrawRectangleRec(screenrect, ColorAlpha(BLACK, 0.2));
        BeginShaderMode(Island.font_shader) do
          pos = Vector2.new(100, 140)
          DrawTextEx(Island.font, 'WIN!', pos + winspinner.rotateCCW90(), 256.0, 0.0, ColorAlpha(VIOLET, 0.6))
          pos.x += 8.0
          pos.y -= 1.5
          DrawTextEx(Island.font, 'WIN!', pos + winspinner, 256.0, 0.0, ColorAlpha(YELLOW, 0.7))
          pos.x -= 3.0
          pos.y -= 3.5
          DrawTextEx(Island.font, 'WIN!', pos, 256.0, 0.0, LIME)

          if restart_btn.contains_point(mouse_pos)
            if left_pressed
              return false
            end

            restart_btn.draw true
          else
            restart_btn.draw false
          end
        end
      end
    end
  end
end

loop do
  grid = generate_random_game()
  break if run_game(grid)
end

CloseWindow()
