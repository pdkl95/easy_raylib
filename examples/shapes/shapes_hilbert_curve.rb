#!/usr/bin/env ruby

if RubyVM.const_defined?(:YJIT)
  RubyVM::YJIT.enable
  if RubyVM::YJIT.enabled?
    puts "Successfully enabled YJIT"
  else
    puts "WARNING: YJIT is not enabled! This will be slow!"
  end
end

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - hilbert curve")

# Hilbert points base pattern
HilbertPoints = [
  Vector2.new(0, 0),
  Vector2.new(0, 1),
  Vector2.new(1, 1),
  Vector2.new(1, 0)
]

# Compute Hilbert path U positions
def ComputeHilbertStep(order, index)
  hilbertIndex = index & 3
  vect = HilbertPoints[hilbertIndex].dup
  temp = 0.0
  len = 0

  1.upto(order) do |j|
    index = index >> 2;
    hilbertIndex = index & 3
    len = 1 << j

    case (hilbertIndex)
    when 0
      temp = vect.x
      vect.x = vect.y
      vect.y = temp

    when 1
      vect.y += len

    when 2
      vect.x += len
      vect.y += len

    when 3
      temp = len - 1 - vect.x
      vect.x = 2*len - 1 - vect.y
      vect.y = temp
    end
  end

  vect
end

def LoadHilbertPath(order, size, strokeCount)
  n = 1 << order
  len = size / n
  strokeCount = n*n

  hilbertPath = Array.new(strokeCount) { Vector2.new }
  
  strokeCount.times do |i|
    hilbertPath[i] = ComputeHilbertStep(order, i)
    hilbertPath[i].x = hilbertPath[i].x*len + len/2.0
    hilbertPath[i].y = hilbertPath[i].y*len + len/2.0
  end

  [hilbertPath, strokeCount]
end

order = 2.to_mut
size = GetScreenHeight().to_f.to_mut
strokeCount = 0
hilbertPath, strokeCount = LoadHilbertPath(order, size, strokeCount)

prevOrder = order.dup
prevSize = size.to_i.to_mut       # NOTE: Size from slider is float but for comparison we use int
counter = 0
thick = 2.0.to_mut
animate = true.to_mut

SetTargetFPS(60)

total_size_slider_rec = Rectangle.new( 524, 190, 240, 24 )
thickness_slider_rec = Rectangle.new( 524, 150, 240, 24 )
hilbert_order_spinner_rec = Rectangle.new( 585, 100, 180, 30 )
animate_gen_checkbox_rec = Rectangle.new( 450, 50, 20, 20 )

until WindowShouldClose()
  # Check if order or size have changed to regenerate
  # NOTE: Size from slider is float but for comparison we use int
  if (prevOrder != order) || (prevSize != size.to_i)
    #UnloadHilbertPath(hilbertPath)
    hilbertPath, strokeCount = LoadHilbertPath(order, size, strokeCount)
    if animate.to_bool
      counter = 0
    else
      counter = strokeCount
    end

    prevOrder = order.dup
    prevSize = size.to_i
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if counter < strokeCount
      # Draw Hilbert path animation, one stroke every frame
      1.upto(counter) do |i|
        DrawLineEx(hilbertPath[i], hilbertPath[i - 1], thick, ColorFromHSV((i.to_f/strokeCount)*360.0, 1.0, 1.0))
      end

      counter += 1
    else
      # Draw full Hilbert path
       1.upto(strokeCount - 1) do |i|
         DrawLineEx(hilbertPath[i], hilbertPath[i - 1], thick, ColorFromHSV((i.to_f/strokeCount)*360.0, 1.0, 1.0))
       end
    end

    # Draw UI using raygui
    old = animate.dup
    GuiCheckBox(animate_gen_checkbox_rec, "ANIMATE GENERATION ON CHANGE", animate)
    GuiSpinner(hilbert_order_spinner_rec, "HILBERT CURVE ORDER:  ", order, 2, 8, false)
    GuiSlider(thickness_slider_rec, "THICKNESS:  ", nil, thick, 1.0, 10.0)
    GuiSlider(total_size_slider_rec, "TOTAL SIZE: ", nil, size, 10.0, GetScreenHeight()*1.5)    
  end
end

CloseWindow()
