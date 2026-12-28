#!/usr/bin/env ruby

# A reimlementation of parts of https://github.com/pdkl95/lerping_splines

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

# TAU is easier to understand than PI
TAU = 2.0 * Math::PI

START_BEZIER_ORDER = 2
MIN_BEZIER_ORDER = 1
MAX_BEZIER_ORDER = 9

SCREEN_WIDTH  = 800
SCREEN_HEIGHT = 600

MIN_RAND_POINT_DISTANCE = 250

POINT_MAX_RANDOM_RETRY = 20
POINT_MARGIN = 30
POINT_RADIUS = 8
LERP_RADIUS = 6

# make mouse hover/drag easier
MOUSE_HOVER_RADIUS_BONUS = 6

FONT_SIZE = 20
SCREEN_MARGIN = 20

HOVER_INFO_X = 20
HOVER_INFO_Y = SCREEN_HEIGHT - 100

START_T_STEP = 0.01
CHANGE_T_STEP = 0.001
MIN_T_STEP = 0.001
MAX_T_STEP = 0.02

class Integer
  def to_ordinal_string
    case self
    when 1 then "1st"
    when 2 then "2nd"
    when 3 then "3rd"
    else "#{self}th"
    end
  end
end
class Node
  attr_reader :position, :radius
  attr_accessor :hover, :drag

  def initialize
    @hover = false
    @drag = false
    @position = Vector2.new
  end

  def check_mouse_position(mouse_position = nil)
    unless mouse_position.nil?
      @hover = position.distance(mouse_position) < (radius + MOUSE_HOVER_RADIUS_BONUS)
    end
    false
  end

  def update
    # do nothing
  end
end

class Point < Node
  class << self
    def random(other_points = [])
      width  = SCREEN_WIDTH  - (POINT_MARGIN * 2)
      height = SCREEN_HEIGHT - (POINT_MARGIN * 2)
      x = rand(width)  + POINT_MARGIN
      y = rand(height) + POINT_MARGIN
      new_point = new(x, y)
      retries = 0
      while other_points.any? { |p| p.position.distance(new_point.position) < MIN_RAND_POINT_DISTANCE }
        x = rand(width)  + POINT_MARGIN
        y = rand(height) + POINT_MARGIN
        new_point = new(x, y)
        retries += 1
        break if retries > POINT_MAX_RANDOM_RETRY
      end
      new_point
    end
  end

  def initialize(x = SCREEN_WIDTH / 2, y = SCREEN_HEIGHT / 2)
    super()
    @position.x = x
    @position.y = y
    @radius = POINT_RADIUS
  end

  def eval_at(eval_t)
    @position
  end

  def check_mouse_position(mouse_position)
    ret = super(mouse_position)

    if hover && IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
      @drag = true
      @drag_start = mouse_position.dup
      @position_at_drag_start = @position.dup
    elsif drag && IsMouseButtonReleased(MOUSE_BUTTON_LEFT)
      @drag = false
    end

    if drag
      delta = mouse_position - @drag_start
      newpos = @position_at_drag_start + delta
      if @position != newpos
        @position.copy(newpos)
        ret = true
      end
    end

    ret
  end

  def draw
    r = radius
    c = GRAY
    if hover
      r += 1
      c = ORANGE
    end
    if drag
      r += 2
      c = YELLOW
    end
    DrawCircleLinesV(position, r, c)
  end
end

class Lerp < Node
  class << self
    attr_accessor :t
  end
  attr_reader :from, :to

  COLORS = [
    nil,

    GREEN,
    BLUE,
    PINK,

    GREEN,
    BLUE,
    PINK,

    GREEN,
    BLUE,
    PINK
  ]

  def initialize(oid, pfrom, pto)
    @oid  = oid
    @from = pfrom
    @to   = pto
    super()
    @radius = LERP_RADIUS
    update
  end

  def eval_at(eval_t)
    @from.position.dup.lerp!(@to.position, eval_t)
  end

  def update
    @position.copy(@from.position)
    @position.lerp!(@to.position, Lerp.t)
  end

  def draw
    DrawLineV(from.position, to.position, DARKGRAY)
    if hover
      DrawCircleV(position, radius, COLORS[@oid])
    end
    DrawCircleLinesV(position, radius, COLORS[@oid])
  end
end

class Bezier
  attr_reader :order, :t
  attr_accessor :t_step

  def initialize(_order, old_bezier = nil)
    raise "Minimum Bezier order is 1!" if _order < 1
    raise "Maximum Bezier order is #{MAX_BEZIER_ORDER}!" if _order > MAX_BEZIER_ORDER
    @order = _order
    @running = true
    @rebuild_segments = true

    @t_step = if old_bezier.nil?
                START_T_STEP
              else
                old_bezier.t_step
              end

    @curve_thickness = 2.0

    @nearby_point = Vector2.new

    build!(old_bezier)
  end

  def set_t(value)
    value += 1.0 while value < 0.0
    value -= 1.0 while value > 1.0
    Lerp.t = value
    @t = value
    update_nodes
  end

  def step_t
    set_t(@t + @t_step)
  end

  def points
    @layers[0]
  end

  def point_positions
    points.map(&:position)
  end

  def build!(old_bezier)
    @layers = []

    @layers[0] = build_points(old_bezier)
    @order.times do |i|
      oid = i + 1
      @layers[oid] = build_lerps(oid)
    end

    @pen = @layers.last.first

    set_t 0.0
  end

  def build_points(old_bezier)
    old_points = if old_bezier
                   old_bezier.points
                 else
                   []
                 end
    other_points = []
    Array.new(@order + 1) do |i|
      p = Point.random(other_points)
      if old_points.length > i
        p.position.copy old_points[i].position
      end
      other_points << p
      p
    end
  end

  def build_lerps(oid)
    @layers[oid - 1].each_cons(2).map do |pair|
      Lerp.new(oid, *pair)
    end
  end

  def each_node
    # all nodes in lower layers yield before
    # any node in the current layer
    @layers.each do |layer|
      layer.each do |node|
        yield node
      end
    end
  end

  def check_mouse_position(mouse_position)
    @hover_node = nil
    each_node do |node|
      if node.check_mouse_position(mouse_position)
        @rebuild_segments = true
      end
      if @hover_node.nil? && node.hover
        @hover_node = node
      end
    end
    if @hover_node && @hover_node.is_a?(Lerp)
      @hover_node.from.hover = true
      @hover_node.to.hover = true
    end
  end

  def update_nodes
    each_node do |node|
      node.update
    end    
  end

  def update
    if IsKeyPressed(KEY_SPACE)
      @running = !@running
    end
    step_t if @running
    rebuild_draw_segments if @rebuild_segments
  end

  def eval_at(eval_t)
    if eval_t == t
      return @pen.position.dup
    end
    backup_t = t
    set_t(eval_t)
    ret = @pen.position.dup

    set_t(backup_t)

    ret
  end

  def current_tangent
    if t < 0.5
      @pen.position - eval_at(t + @t_step)
    else
      eval_at(t - @t_step) - @pen.position
    end
  end

  def current_normal
    current_tangent.normalize!.rotateCW90!
  end

  def rebuild_draw_segments
    @rebuild_segments = false
    return if @order < 4

    step = @t_step
    n = (1.0 / step).to_i

    @curve_points = CArray::Vector2.create(n + 1)
    n.times do |i|
      @curve_points[i].copy eval_at(step * i)
    end
    @curve_points[n].copy eval_at(1.0)
  end

  def draw_curve_segments
    rebuild_draw_segments if @curve_points.nil?

    if @curve_thickness == 1.0
      DrawLineStrip(@curve_points, @curve_points.length, BLUE)
    else
      DrawSplineLinear(@curve_points, @curve_points.length, @curve_thickness, BLUE)
    end
  end

  def draw_curve
    case @order
    when 1
      # do nothing
    when 2
      DrawSplineSegmentBezierQuadratic(*point_positions, @curve_thickness, BLUE)
    when 3
      DrawSplineSegmentBezierCubic(*point_positions, @curve_thickness, BLUE)
    else
      draw_curve_segments
    end
  end

  def draw_normal_arrow
    norm = current_normal

    arrow_tip  = @pen.position + norm.scale(12)
    arrow_tail = @pen.position + norm.scale(55)

    arrow_norm = (arrow_tail - arrow_tip).normalize!
    arrow_norm.scale! 15
    arrow_norm.rotate! TAU / 8
    arrow_side1 = arrow_tip + arrow_norm
    arrow_norm.rotateCW90!
    arrow_side2 = arrow_tip + arrow_norm

    color = VIOLET
    thickness = 2.0

    DrawLineEx(arrow_tip, arrow_tail,  thickness, color)
    DrawLineEx(arrow_tip, arrow_side1, thickness, color)
    DrawLineEx(arrow_tip, arrow_side2, thickness, color)
  end

  def draw_hover_node_info
    postext = "Node position: <%d, %d>" % [@hover_node.position.x, @hover_node.position.y]
    DrawText(postext, HOVER_INFO_X, HOVER_INFO_Y, 20, WHITE)
    if @hover_node.is_a?(Lerp)
      postext = "%d%% of <%d, %d> + %d%% of <%d, %d>" % [
           t  * 100, @hover_node.from.position.x, @hover_node.from.position.y,
        (1-t) * 100, @hover_node.to.position.x,   @hover_node.to.position.y
      ]
      DrawText(postext, HOVER_INFO_X, HOVER_INFO_Y + 26, 20, WHITE)
    end
  end

  def draw
    draw_curve
    each_node(&:draw)
    draw_normal_arrow
    draw_hover_node_info if @hover_node
  end
end

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "Lerping Splines")

SetTargetFPS(30)

Lerp.t = 0.0

bezier_order = START_BEZIER_ORDER
bezier = nil
rebuild_bezier = true

mouse_position = Vector2.new

change_order_buttons_text = "Press 1, 2, 3, <left>, <right> to change Bézier curve order"
change_order_buttons_text_width = MeasureText(change_order_buttons_text, FONT_SIZE)
change_order_buttons_text_position = Vector2.new(
  SCREEN_WIDTH - change_order_buttons_text_width - SCREEN_MARGIN,
  SCREEN_HEIGHT - FONT_SIZE - SCREEN_MARGIN
)

until WindowShouldClose()
  if IsKeyPressed(KEY_UP)
    bezier.t_step += CHANGE_T_STEP
    bezier.t_step = MAX_T_STEP if bezier.t_step > MAX_T_STEP
  end

  if IsKeyPressed(KEY_DOWN)
    bezier.t_step -= CHANGE_T_STEP
    bezier.t_step = MIN_T_STEP if bezier.t_step < MIN_T_STEP
  end

  if IsKeyPressed(KEY_ONE) && bezier_order != 1
    bezier_order = 1
    rebuild_bezier = true
  end

  if IsKeyPressed(KEY_TWO) && bezier_order != 2
    bezier_order = 2
    rebuild_bezier = true
  end

  if IsKeyPressed(KEY_THREE) && bezier_order != 3
    bezier_order = 3
    rebuild_bezier = true
  end

  if IsKeyPressed(KEY_LEFT) || IsKeyPressed(KEY_RIGHT)
    old_order = bezier_order
    if IsKeyPressed(KEY_LEFT)
      bezier_order -= 1
      if bezier_order < MIN_BEZIER_ORDER
        bezier_order = MIN_BEZIER_ORDER
      end
    elsif IsKeyPressed(KEY_RIGHT)
      bezier_order += 1
      if bezier_order > MAX_BEZIER_ORDER
        bezier_order = MAX_BEZIER_ORDER
      end
    end
    if bezier_order != old_order
      rebuild_bezier = true
    end
  end

  if rebuild_bezier
    bezier = Bezier.new(bezier_order, bezier)
    rebuild_bezier = false
  end

  mouse_position.x = GetMouseX()
  mouse_position.y = GetMouseY()

  bezier.check_mouse_position(mouse_position)
  bezier.update

  BeginDrawing() do
    ClearBackground(BLACK)
    bezier.draw

    order_text = "%s order Bézier curve" % bezier_order.to_ordinal_string
    DrawText(order_text,
             SCREEN_WIDTH - SCREEN_MARGIN - MeasureText(order_text, FONT_SIZE),
             SCREEN_MARGIN,
             FONT_SIZE,
             WHITE)

    DrawText("t_step = %3.3f" % bezier.t_step,
             SCREEN_MARGIN,
             SCREEN_MARGIN,
             FONT_SIZE,
             WHITE)

    DrawText("t = %3.3f" % bezier.t,
             SCREEN_MARGIN,
             SCREEN_MARGIN + 26,
             FONT_SIZE,
             WHITE)

    DrawText(change_order_buttons_text,
             change_order_buttons_text_position.x, 
             change_order_buttons_text_position.y,
             FONT_SIZE,
             WHITE)
  end
end

CloseWindow()
