#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

TEXT_RESOURCES_DIR = File.expand_path('../../text/resources', __FILE__)

TAU = 2.0 * Math::PI

WINDOW_HEIGHT = 768
WINDOW_WIDTH = (WINDOW_HEIGHT * (9.0/16.0)).to_i

WINDOW_X_RANGE = 0..WINDOW_WIDTH
WINDOW_Y_RANGE = 0..WINDOW_HEIGHT

FPS = 60

BG_SCROLL_SPEED = 80.0 / FPS

PLAYER_MOVE_H = 170.0 / FPS
PLAYER_MOVE_V = 150.0 / FPS
PLAYER_RADIUS = 7.0
PLAYER_BULLET_VELOCITY = Vector2.new(0.0, -600.0/FPS)
PLAYER_BULLET_SPREAD = Math::PI / 128
PLAYER_BULLET_RADIUS = 2.5
PLAYER_MAX_BULLETS = 64

PLAYER_FILL_COLOR = Color.new(44, 44, 44, 255)
PLAYER_EDGE_COLOR = Color.new(188, 218, 242, 255)

class Range
  def random_float
    size = last - first
    (rand * size.to_f) + first
  end
end

class Bullet
  attr_accessor :enabled, :radius
  attr_reader :position, :velocity
  def initialize
    @position = Vector2.new
    @velocity = Vector2.new
    @enabled = false
    @radius = 5.0
  end
end

class BulletGroup
  attr_reader :max_bullets, :enabled_count
  def initialize(_max_bullets, _radius)
    @max_bullets = _max_bullets
    @radius = _radius

    @next_index = 0
    @enabled_count = 0

    @bullets = Array.new(@max_bullets) { Bullet.new }
  end

  def each
    @bullets.each do |b|
      next unless b.enabled
      yield b
    end
  end

  def any_enabled?
    @bullets.any?(&:enabled)
  end

  def create(position, velocity)
    b = @bullets[@next_index]

    @enabled_count += 1 unless b.enabled

    b.position.copy(position)
    b.velocity.copy(velocity)
    b.enabled = true
    b.radius = @radius

    @next_index += 1
    @next_index = 0 if @next_index >= @max_bullets
  end

  def update
    @bullets.each do |b|
      next unless b.enabled

      b.position.add! b.velocity

      unless WINDOW_X_RANGE.include?(b.position.x) && WINDOW_Y_RANGE.include?(b.position.y)
        @enabled_count -= 1
        b.enabled = false
      end
    end
  end

  def draw
    @bullets.each do |b|
      next unless b.enabled

      DrawCircleV(b.position, b.radius, PINK)
      scale = 5.0
      DrawLineV(b.position,
                b.position + b.velocity.normalize.scale(scale),
                YELLOW)
    end
  end
end

class Frag
  attr_reader :enabled
  def initialize(p1, p2, vel, explosion_center, ttl = 2.0)
    @enabled = true

    @ttl = ttl
    @create_time = GetTime()
    @destroy_time = @create_time + @ttl
    
    @angvel = (0.0035 * TAU) + (rand * (0.013 * TAU))
    @angvel *= -1.0 if rand < 0.5
    @p1 = p1.dup
    @p2 = p2.dup
    @position = Vector2.new(p1.midpoint(p2))
    @radius = @position.distance(p1)
    @angle = Math.atan2(@p2.y - @p1.y, @p1.x - @p2.x) - (TAU * 0.25)
    @velocity = Vector2.new(vel)
    boostdir = @position - explosion_center
    @velocity.add! boostdir.normalize.scale((60.0 - ttl)/FPS)
  end

  def update
    @position += @velocity
    @angle += @angvel
    @angle += TAU while @angle < -TAU
    @angle -= TAU while @angle > TAU
    s = Math.sin(@angle)
    c = Math.cos(@angle)
    @p1.set(s, c).scale!(@radius).add!(@position)
    @p2.set(-s, -c).scale!(@radius).add!(@position)

    t = GetTime()
    @fade = 1.0 - (t - @create_time) / @ttl

    @enabled = false if t > @destroy_time
  end

  def draw
    return unless @enabled
    DrawLineV(@p1, @p2, ColorAlpha(GRAY, @fade))
  end
end

class Explosion
  class << self
    def explosions
      @explosions ||= []
    end

    def update
      explosions.each(&:update)
    end

    def draw
      explosions.each(&:draw)
    end
  end

  def initialize(pos, vel, lines: nil, radius: nil, frag_ttl: 2.0)
    @position = Vector2.new(pos)
    @velocity = Vector2.new(vel)

    @frags = if lines
               generate_from_lines(lines, frag_ttl)
             elsif radius
               generate_random_frags(5, radius, frag_ttl)
             end
    Explosion.explosions << self
  end

  def generate_from_lines(lines, frag_ttl)
    lines.map do |line|
      Frag.new(line[0], line[1], @velocity, @position, frag_ttl)
    end
  end

  def generate_random_frags(n, radius, frag_ttl)
    frag_radius = 0.5 * ((TAU * radius) / n.to_f)

    n.times.map do |i|
      fract = i.to_f/n.to_f
      angle = TAU * fract
      frag_offset = Vector2.new(Math.sin(angle), Math.cos(angle)).scale(radius)
      frag_position = frag_offset + @position

      perpendicular = frag_offset.rotateCW90.normalize.scale(frag_radius)
      p1 = frag_position + perpendicular
      p2 = frag_position - perpendicular

      Frag.new(p1, p2, @velocity, @position, frag_ttl)
    end
  end

  def update
    @frags.each(&:update)
    unless @frags.any?(&:enabled)
      Explosion.explosions.delete(self)      
    end
  end

  def draw
    @frags.each(&:draw)
  end
end

class Enemy
  attr_reader :score, :position, :velocity, :radius
  attr_accessor :alive
  def initialize
    @score = 1
    @alive = true
    @create_time = GetTime()
    @bullets = BulletGroup.new(@max_bullets, @bullet_radius)
    @position = Vector2.new
    @velocity = Vector2.new
    @age = 0.0
  end

  def update
    @age = GetTime() - @create_time
    @bullets.update
    update_enemy if @alive
  end

  def collide_player?(player)
    p_pos = player.position
    p_rad = player.radius
    if @alive
      dist = p_pos.distance(@position)
      if dist < (p_rad + @radius)
        player.hit_velocity.copy @velocity
        return true
      end
    end
    @bullets.each do |b|
      dist = p_pos.distance(b.position)
      if dist < (p_rad + @radius)
        player.hit_velocity.copy b.velocity
        return true
      end
    end
    false
  end

  def draw
    draw_enemy if @alive
    @bullets.draw
  end

  def active
    @alive || @bullets.any_enabled?
  end

  def player_dir
    ($game.player.position - @position).normalize
  end

  class Waver < Enemy
    def initialize
      @radius = 15.0
      @amplitude = (0.05 * WINDOW_HEIGHT).to_i
      @frequency = 5.0
      @base_y = ((0.2 * WINDOW_HEIGHT) + (rand * (0.15 * WINDOW_HEIGHT))).to_i
      @min_x = (0.1 * WINDOW_WIDTH).to_i
      @max_x = WINDOW_WIDTH - @min_x
      @max_bullets = 8
      @bullet_radius = 5.0
      @fire_timer = 0
      @fire_delay = (1.3 * FPS).to_i
      @pos_sin = 0
      super
      @score = 5
      @position.y = @base_y
      @velocity.y = 0.0
      if rand > 0.5
        @position.x = @min_x
        @velocity.x = 88.0 / FPS
        @spin_sign = -1
      else     
        @position.x = @max_x
        @velocity.x = -88.0 / FPS
        @spin_sign = 1
      end
    end

    def update_enemy
      @position.x += @velocity.x
      if (@position.x < @min_x) || (@position.x > @max_x)
        @velocity.x *= -1.0
        @spin_sign *= -1
      end
      @pos_sin = Math.sin(@age * @frequency)
      @position.y = @base_y + (@amplitude * @pos_sin)

      if @fire_timer >= @fire_delay
        @fire_timer = 0
        fire!
      else
        @fire_timer += 1
      end
    end

    def fire!
      @bullets.create(@position, player_dir.scale(180/FPS))
    end

    def draw_enemy
      rot = @age * @frequency * 90.0 * @spin_sign
      DrawRing(@position, @radius - 5.0, @radius, 0.0 - rot, 180 - rot, 0, GREEN)
      DrawRing(@position, @radius - 5.0, @radius, 180 - rot, 360 - rot, 0, BLUE)
    end
  end

  class Hopper < Enemy
    def initialize
      @radius = 13.0
      @max_bullets = 16
      @bullet_radius = 3.5
      margin = 20.0
      @target_x_range = margin..(WINDOW_WIDTH - margin)
      @target_y_range = margin..(WINDOW_HEIGHT * 0.5)
      @target = Vector2.new
      @rot = 0.0
      @edge_radius_boost = 0.0
      @spin_offset = rand * 360.0
      super
      @score = 8
      @position.y = -20.0
      if rand < 0.5
        @position.x = WINDOW_WIDTH
      else
        @position.x = 0.0
      end
      pick_target
    end

    def pick_target
      @target.x = @target_x_range.random_float
      @target.y = @target_y_range.random_float
      @velocity = (@target - @position).normalize.scale(90.0/FPS)
      @dist_to_target = @position.distance(@target) - @radius
      @spin_mul = (@dist_to_target / 100).ceil
      @dist_to_target *= -1.0 if rand < 0.5
      @edge_radius_boost = 0.0
      @state = :move_to_target
    end

    def update_enemy
      case @state
      when :move_to_target
        @position.add! @velocity
        dist = @position.distance(@target)
        @rot = dist / @dist_to_target
        if dist < @radius
          @state = :pause_before_firing
          @pause_end_time = @age + 0.8
          @rot = 0.0
          @edge_radius_boost = 4.0
        end

      when :pause_before_firing
        if @age > @pause_end_time
          fire!
          @state = :pause_after_firing
          @pause_end_time = @age + 0.5
        end

      when :pause_after_firing
        if @age > @pause_end_time
          pick_target
        end
      end
    end

    def fire!
      vel = player_dir.scale(180/FPS)
      angle = TAU/40.0
      @bullets.create(@position, vel)
      @bullets.create(@position, vel.rotate( angle))
      @bullets.create(@position, vel.rotate(-angle))
      @bullets.create(@position, vel.rotate( angle * 2.0))
      @bullets.create(@position, vel.rotate(-angle * 2.0))
    end

    def draw_enemy
      #spin = (@age * RAD2DEG) * 2.0
      spin = @spin_mul * @rot * 360.0
      spin += @spin_offset
      DrawPoly(@position, 5, @radius, spin, DARKBLUE)
      DrawPolyLines(@position, 5, @radius + @edge_radius_boost, -spin, GREEN)
    end
  end
end

class EnemyGroup
  attr_reader :enemies

  def initialize
    @enemies = []
  end

  def create(klass)
    return unless $game.player.alive
    @enemies << klass.new
  end

  def create_waver
    create Enemy::Waver
  end

  def create_hopper
    create Enemy::Hopper
  end

  def collide_with(bullets)
    bullets.each do |b|
      @enemies.each do |e|
        if e.alive
          dist = e.position.distance(b.position)
          if dist < (b.radius + e.radius)
            $game.player.score += e.score
            b.enabled = false
            e.alive = false
            Explosion.new(e.position, e.velocity + b.velocity.scale(0.2), radius: e.radius)
          end
        end
      end

      @enemies.select!(&:active)
    end
  end

  def update
    @enemies.each do |e|
      e.update
      $game.player.hit! if e.collide_player?($game.player)
    end

    create_hopper if IsKeyPressed(KEY_H)
    create_waver  if IsKeyPressed(KEY_W)

    create_waver if ($game.frame % (2 * FPS)) == FPS
    create_hopper if ($game.frame % (3 * FPS)) == FPS * 2
  end

  def draw
    @enemies.each(&:draw)
  end
end

class Player
  attr_reader :position, :velocity, :radius, :alive, :hit_velocity
  attr_accessor :score

  def initialize
    @score = 0

    @alive = true

    @bullets = BulletGroup.new(PLAYER_MAX_BULLETS,
                               PLAYER_BULLET_RADIUS)

    @enemies = EnemyGroup.new

    @position = Vector2.new(0.5 * WINDOW_WIDTH,
                            0.85 * WINDOW_HEIGHT)
    @velocity = Vector2.new
    @hit_velocity = Vector2.new

    @radius = PLAYER_RADIUS

    @shot_timeout_len = [ FPS/8, FPS/8, (FPS/8) * 5 ].map(&:to_i)
    @shot_timeout_len_seq = 0
    @shot_timeout = 0

    @shot_velocities = [
      PLAYER_BULLET_VELOCITY.rotate(PLAYER_BULLET_SPREAD),
      PLAYER_BULLET_VELOCITY,
      PLAYER_BULLET_VELOCITY.rotate(-PLAYER_BULLET_SPREAD)
    ]

    # vertex relative offsets
    @vf = Vector2.new(  0.0, -12.0)  # front
    @vb = Vector2.new(  0.0,   2.0)  # back/center
    @vl = Vector2.new(-10.0,  10.0)  # left
    @vr = Vector2.new( 10.0,  10.0)  # right

    # extra vectors to store the absolute vertex positions
    @vfa = Vector2.new
    @vba = Vector2.new
    @vla = Vector2.new
    @vra = Vector2.new
  end

  def update
    @velocity.set(0,0)

    @velocity.x -= PLAYER_MOVE_H if IsKeyDown(KEY_LEFT)  || IsKeyDown(KEY_A)
    @velocity.x += PLAYER_MOVE_H if IsKeyDown(KEY_RIGHT) || IsKeyDown(KEY_D)
    @velocity.y -= PLAYER_MOVE_V if IsKeyDown(KEY_UP)    || IsKeyDown(KEY_W)
    @velocity.y += PLAYER_MOVE_V if IsKeyDown(KEY_DOWN)  || IsKeyDown(KEY_S)

    @position.add! @velocity

    @position.x = @position.x.clamp(WINDOW_X_RANGE)
    @position.y = @position.y.clamp(WINDOW_Y_RANGE)

    @shot_timeout -= 1
    if (@shot_timeout < 1) && IsKeyDown(KEY_SPACE)
      @shot_velocities.each do |vel|
        @bullets.create(@position, vel + (@velocity * 0.666))
      end
      @shot_timeout = @shot_timeout_len[@shot_timeout_len_seq]
      @shot_timeout_len_seq += 1
      @shot_timeout_len_seq = 0 if @shot_timeout_len_seq >= @shot_timeout_len.length
    end

    @vfa.copy @vf
    @vba.copy @vb
    @vla.copy @vl
    @vra.copy @vr

    @vfa.add! @position
    @vba.add! @position
    @vla.add! @position
    @vra.add! @position

    @bullets.update
    @enemies.update
    @enemies.collide_with(@bullets)
  end

  def draw_ship
    DrawTriangle(@vba, @vfa, @vla, PLAYER_FILL_COLOR)
    DrawTriangle(@vfa, @vba, @vra, PLAYER_FILL_COLOR)
    DrawLineV(@vfa, @vla, PLAYER_EDGE_COLOR)
    DrawLineV(@vfa, @vra, PLAYER_EDGE_COLOR)
    DrawLineV(@vba, @vla, PLAYER_EDGE_COLOR)
    DrawLineV(@vba, @vra, PLAYER_EDGE_COLOR)
  end

  def draw
    @bullets.draw
    @enemies.draw
    draw_ship if @alive
  end

  def hit!
    return unless @alive
    @alive = false

    puts "HIT!"

    lines = [
      [ @vfa, @vla ],
      [ @vfa, @vra ],
      [ @vba, @vla ],
      [ @vba, @vra ]
    ]

    Explosion.new(@position, @velocity.scale(0.5) + @hit_velocity.scale(0.666), lines: lines, frag_ttl: 5.0)
  end
end

class Game
  class << self
    attr_accessor :bg_texture, :font
  end

  attr_reader :player, :scroll, :frame

  def initialize
    @player = Player.new
    @scroll = 0.0
    @bg_pos = Vector2.new
    @frame = 0

    @score_font_size = 22
    @score_text_spacing = 3
    @score_margin  = Vector2.new(10.0, 10.0)
    @score_padding = Vector2.new(7.0, 5.0)
    @score_size = Game.font.measure_text(player_score, @score_font_size, @score_text_spacing)
    @score_rect = Rectangle.new
    @score_rect.size = @score_size + @score_padding.scale(2.0)
    @score_rect.x = WINDOW_WIDTH - @score_rect.width - @score_margin.x
    @score_rect.y = @score_margin.y

    @score_text_position = @score_rect.position + @score_padding
    @score_text_position.x += 1.0
    @score_text_position.y += 1.0

    @score_border_color = Color.new(0x59, 0xB0, 0xDB, 255)

    @game_over_text = "Game Over"
    @game_over_font_size = 64
    @game_over_size = Game.font.measure_text(@game_over_text, @game_over_font_size, 0)
    @game_over_text_position = Vector2.new(WINDOW_WIDTH, WINDOW_HEIGHT).scale(0.5) - @game_over_size.scale(0.5)
    @game_over_text_offset = Vector2.new(0.5, 0.5)
    @game_over_text_bg_position = @game_over_text_position - @game_over_text_offset
    @game_over_text_fg_position = @game_over_text_position + @game_over_text_offset
  end

  def update
    @scroll += BG_SCROLL_SPEED
    @scroll -= Game.bg_texture.height if @scroll > Game.bg_texture.height

    @player.update
    Explosion.update
  end

  def draw_bg
    @bg_pos.y = @scroll - Game.bg_texture.height

    while @bg_pos.y < WINDOW_HEIGHT
      @bg_pos.x = 0

      while @bg_pos.x < WINDOW_WIDTH
        DrawTextureV(Game.bg_texture, @bg_pos, WHITE)
        @bg_pos.x += Game.bg_texture.width
      end

      @bg_pos.y += Game.bg_texture.height
    end
  end

  def player_score
    "%06d" % @player.score
  end

  def draw_score
    DrawRectangleRounded(@score_rect, 0.5, 0, BLACK)
    DrawRectangleRoundedLines(@score_rect, 0.5, 0, @score_border_color)
    DrawTextEx(Game.font, player_score, @score_text_position, @score_font_size, @score_text_spacing, WHITE)
  end

  def draw_game_over
    DrawTextEx(Game.font, @game_over_text, @game_over_text_bg_position, @game_over_font_size, 0, RED)
    DrawTextEx(Game.font, @game_over_text, @game_over_text_fg_position, @game_over_font_size, 0, BLACK)
  end

  def draw
    BeginDrawing() do
      draw_bg

      @player.draw
      Explosion.draw

      draw_score

      draw_game_over unless @player.alive
    end
  end

  def run!
    loop do
      return true if WindowShouldClose()
      @frame += 1
      update
      draw
    end
  end
end


##############
### main() ###
##############

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, 'raylib [easy_raylib] example - shmup')

Game.bg_texture = LoadTexture(File.join(RESOURCES_DIR, "shmup_bg.png"))
Game.font = LoadFont(File.join(TEXT_RESOURCES_DIR, "anonymous_pro_bold.ttf"))

### Two ways to call the same raylib functions:
### <Traditional C/raylib Style>
#GenTextureMipmaps(Game.font.texture)
#SetTextureFilter(Game.font.texture, TEXTURE_FILTER_TRILINEAR)
### <Ruby Object Style>
Game.font.texture.gen_mipmaps!
Game.font.texture.set_filter! TEXTURE_FILTER_TRILINEAR

SetTargetFPS(FPS)

loop do
  $game = Game.new
  break if $game.run!
end

CloseWindow()
