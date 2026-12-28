#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

unless Raylib::BUILD_RAYGUI
  raise "This demo requires the easy_raylib gem to be built with raygui support. (rebuild WITHOUT '--disable-raygui')"
end

include Raylib

class GuiWindowFloating
  CLOSE_TITLE_SIZE_DELTA_HALF = (RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT - RAYGUI_WINDOWBOX_CLOSEBUTTON_HEIGHT) / 2

  def initialize(position, size, content_size, title, &draw_content_block)
    @position = position
    @size = size
    @content_size = content_size
    @title = title

    @draw_content_block = draw_content_block
    @have_draw_content_block = true

    @minimized = false
    @moving    = false
    @resizing  = false

    @scroll = Vector2.new
  end

  def draw
    # window movement and resize input and collision check
    if IsMouseButtonPressed(MOUSE_LEFT_BUTTON) && !@moving && !@resizing
      mouse_position = GetMousePosition()

      title_collision_rect = Rectangle.new(
        @position.x,
        @position.y,
        @size.x - (RAYGUI_WINDOWBOX_CLOSEBUTTON_HEIGHT + CLOSE_TITLE_SIZE_DELTA_HALF),
        RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT
      )

      resize_collision_rect = Rectangle.new(
        @position.x + @size.x - 20,
        @position.y + @size.y - 20,
        20,
        20
      )

      if CheckCollisionPointRec(mouse_position, title_collision_rect)
        @moving = true
      elsif !@minimized && CheckCollisionPointRec(mouse_position, resize_collision_rect)
        @resizing = true
      end
    end

    # window movement and resize update
    if @moving
      mouse_delta = GetMouseDelta()
      @position.x += mouse_delta.x
      @position.y += mouse_delta.y

      if IsMouseButtonReleased(MOUSE_LEFT_BUTTON)
        @moving = false

        # clamp window position keep it inside the application area
        if @position.x < 0
          @position.x = 0
        elsif @position.x > (GetScreenWidth() - @size.x)
          @position.x = GetScreenWidth() - @size.x
        end

        if @position.y < 0
          @position.y = 0
        elsif @position.y > GetScreenHeight()
          @position.y = GetScreenHeight() - RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT
        end
      end

    elsif @resizing
      mouse = GetMousePosition()
      if mouse.x > @position.x
        @size.x = mouse.x - @position.x
      end
      if mouse.y > @position.y
        @size.y = mouse.y - @position.y
      end

      # clamp window size to an arbitrary minimum value and the window size as the maximum
      if @size.x < 100
        @size.x = 100
      elsif @size.x > GetScreenWidth()
        @size.x = GetScreenWidth()
      end
      if @size.y < 100
        @size.y = 100
      elsif @size.y > GetScreenHeight()
        @size.y = GetScreenHeight()
      end

      if IsMouseButtonReleased(MOUSE_LEFT_BUTTON)
        @resizing = false
      end
    end

    # window and content drawing with scissor and scroll area
    if @minimized
      statusbar_bounds = Rectangle.new(
        @position.x,
        @position.y,
        @size.x,
        RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT
      )
      GuiStatusBar(statusbar_bounds, @title)

      btn_bounds = Rectangle.new(
        @position.x + @size.x - RAYGUI_WINDOWBOX_CLOSEBUTTON_HEIGHT - CLOSE_TITLE_SIZE_DELTA_HALF,
        @position.y + CLOSE_TITLE_SIZE_DELTA_HALF,
        RAYGUI_WINDOWBOX_CLOSEBUTTON_HEIGHT,
        RAYGUI_WINDOWBOX_CLOSEBUTTON_HEIGHT
      )
      if GuiButton(btn_bounds, "#120#")
        @minimized = false
      end

    else
      @minimized = GuiWindowBox(Rectangle.new( @position.x, @position.y, @size.x, @size.y ), @title)

      # scissor and draw content within a scroll panel
      if @have_draw_content_block
        scissor = Rectangle.new

        scrollpanel_bounds = Rectangle.new(
          @position.x,
          @position.y + RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT,
          @size.x,
          @size.y - RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT
        )

        content_bounds = Rectangle.new(
          @position.x,
          @position.y,
          @content_size.x,
          @content_size.y
        )

        GuiScrollPanel(scrollpanel_bounds,
                       nil,
                       content_bounds,
                       @scroll,
                       scissor)

        require_scissor = (@size.x < @content_size.x) || (@size.y < @content_size.y)

        if require_scissor
          BeginScissorMode(scissor.x, scissor.y, scissor.width, scissor.height)
        end

        @draw_content_block.call(@position, @scroll)

        if require_scissor
          EndScissorMode()
        end
      end

      # draw the resize button/icon
      GuiDrawIcon(71, @position.x + @size.x - 20, @position.y + @size.y - 20, 1, WHITE)
    end
  end
end

def draw_content(position, scroll)
  rect = Rectangle.new( position.x + 20 + scroll.x, position.y + 50  + scroll.y, 100, 25 )
  GuiButton(rect, "Button 1")

  rect.y += 50
  GuiButton(rect, "Button 2")

  rect.y += 50
  GuiButton(rect, "Button 3")

  rect.y += 50
  rect.width = 250
  GuiLabel(rect, "A Label")

  rect.y += 50
  GuiLabel(rect, "Another Label")

  rect.y += 50
  GuiLabel(rect, "Yet Another Label")
end
                 
############################################################################
# main()

screenWidth = 960
screenHeight = 560

InitWindow(screenWidth, screenHeight, "raygui - floating window example")

content_size = Vector2.new(140, 320)
draw_content_block = method(:draw_content).to_proc

win1pos = Vector2.new( 10, 10 )
win2pos = Vector2.new( 250, 10 )
winsize = Vector2.new( 200, 400 )

window1 = GuiWindowFloating.new(win1pos, winsize, content_size, "Movable & Scalable Window", &draw_content_block)
window2 = GuiWindowFloating.new(win2pos, winsize, content_size, "Another Window", &draw_content_block)

SetTargetFPS(60)

until WindowShouldClose()
  BeginDrawing() do
    ClearBackground(DARKGREEN)

    window1.draw
    window2.draw
  end
end

CloseWindow()
