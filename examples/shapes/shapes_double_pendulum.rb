#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'easy_raylib'

include Raylib

LENGTH_SCALER = 0.1
SIMULATION_STEPS = 30
G = 9.81

screenWidth = 800
screenHeight = 450

SetConfigFlags(FLAG_WINDOW_HIGHDPI)

InitWindow(screenWidth, screenHeight, "raylib [shapes] example - double pendulum")

Pendulum = Struct.new(:l, :m, :w, :theta) do
  def calculate_pendulum_end_point
    Vector2.new( 10.0 * l * Math.sin(theta),
                 10.0 * l * Math.cos(theta) )
  end

  def ww
    w * w
  end

  def length_scaled
    l * LENGTH_SCALER
  end
end

p1 = Pendulum.new l: 15.0, m: 0.2, w: 0, theta: DEG2RAD * 170
p2 = Pendulum.new l: 15.0, m: 0.1, w: 0, theta: DEG2RAD * 0

totalM = p1.m + p2.m

def CalculateDoublePendulumEndPoint(p1, p2)
  endpoint1 = p1.calculate_pendulum_end_point
  endpoint2 = p2.calculate_pendulum_end_point
  endpoint1 + endpoint2
end

previousPosition = CalculateDoublePendulumEndPoint(p1, p2)
previousPosition.x += (screenWidth.to_f/2.0)
previousPosition.y += (screenHeight.to_f/2 - 100.0)

lineThick  = 10.0
trailThick =  2.0
fateAlpha  =  0.01

target = LoadRenderTexture(screenWidth, screenHeight)
SetTextureFilter(target.texture, TEXTURE_FILTER_BILINEAR)

SetTargetFPS(60)

until WindowShouldClose()
  dt = GetFrameTime()
  step = dt / SIMULATION_STEPS.to_f
  step2 = step*step

  (0..SIMULATION_STEPS).each do |i|
    delta = p1.theta - p2.theta
    sinD = Math.sin(delta)
    cosD = Math.cos(delta)
    cos2D = Math.cos(2.0*delta)
    
    a1n = -G * (2.0*p1.m + p2.m)*Math.sin(p1.theta) -
          p2.m * G*Math.sin(p1.theta - 2.0 * p2.theta) -
          2.0 * sinD * p2.m * ((p2.ww * p2.length_scaled) +
                               (p1.ww * p1.length_scaled * cosD))

    a1d = p1.length_scaled * ((2.0 * p1.m) + p2.m - p2.m*cos2D)

    a2n = 2.0 * sinD * ( (p1.ww * p1.length_scaled * totalM) +
                         (G * totalM * Math.cos(p1.theta)) +
                         (p2.ww * p2.length_scaled * p2.m * cosD) )
    a2d = p2.length_scaled * ( (2.0 * p1.m) + p2.m - (p2.m * cos2D))

    a1 = a1n / a2d
    a2 = a2n / a2d

    p1.theta += p1.w*step + 0.5*a1*step2
    p2.theta += p2.w*step + 0.5*a2*step2

    p1.w += a1 * step
    p2.w += a2 * step
  end

  currentPosition = CalculateDoublePendulumEndPoint(p1, p2)
  currentPosition.x += 0.5 * screenWidth.to_f
  currentPosition.y += 0.5 * screenHeight.to_f - 100.0

  ########################################################

  BeginTextureMode(target) do
    DrawRectangle(0.0, 0.0, screenWidth, screenHeight, Fade(BLACK, fateAlpha));

    DrawCircleV(previousPosition, trailThick, RED)
    DrawLineEx(previousPosition, currentPosition, trailThick*2.0, RED)
  end

  previousPosition = currentPosition

  ########################################################

  BeginDrawing() do
    ClearBackground(BLACK)

    DrawTextureRec(target.texture, Rectangle.new( 0.0, 0.0, target.texture.width, -target.texture.height ), Vector2.zero, WHITE)

    DrawRectanglePro(Rectangle.new( screenWidth/2.0, screenHeight/2.0 - 100.0, 10.0*p1.l, lineThick ),
                     Vector2.new(0, lineThick*0.5), 90 - RAD2DEG*p1.theta, RAYWHITE)

    endpoint1 = p1.calculate_pendulum_end_point
    DrawRectanglePro(Rectangle.new( screenWidth/2.0 + endpoint1.x, screenHeight/2.0 - 100.0 + endpoint1.y, 10*p2.l, lineThick ),
                     Vector2.new(0, lineThick*0.5), 90.0 - RAD2DEG*p2.theta, RAYWHITE)
  end
end

UnloadRenderTexture(target)

CloseWindow()

