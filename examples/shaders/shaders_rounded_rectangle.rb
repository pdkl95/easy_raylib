#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")

class RoundedRectangle
  attr_reader :cornerRadius, :shadowOffset

  attr_accessor :shadowRadius, :shadowScale, :borderThickness

  attr_reader :rectangleLoc, :radiusLoc, :colorLoc, :shadowRadiusLoc, :shadowOffsetLoc, :shadowScaleLoc, :shadowColorLoc, :borderThicknessLoc, :borderColorLoc

  def initialize(cornerRadius, shadowRadius, shadowOffset, shadowScale, borderThickness,  shader)
    @cornerRadius = Vector4.new
    @shadowOffset = Vector2.new

    @cornerRadius = cornerRadius
    @shadowRadius = shadowRadius
    @shadowOffset = shadowOffset
    @shadowScale = shadowScale
    @borderThickness = borderThickness

    # Get shader uniform locations
    @rectangleLoc = GetShaderLocation(shader, "rectangle")
    @radiusLoc = GetShaderLocation(shader, "radius")
    @colorLoc = GetShaderLocation(shader, "color")
    @shadowRadiusLoc = GetShaderLocation(shader, "shadowRadius")
    @shadowOffsetLoc = GetShaderLocation(shader, "shadowOffset")
    @shadowScaleLoc = GetShaderLocation(shader, "shadowScale")
    @shadowColorLoc = GetShaderLocation(shader, "shadowColor")
    @borderThicknessLoc = GetShaderLocation(shader, "borderThickness")
    @borderColorLoc = GetShaderLocation(shader, "borderColor")

    update(shader)
  end

  def update(shader)
    SetShaderValue(shader, radiusLoc, cornerRadius, SHADER_UNIFORM_VEC4)
    SetShaderValue(shader, shadowRadiusLoc, shadowRadius, SHADER_UNIFORM_FLOAT)
    SetShaderValue(shader, shadowOffsetLoc, shadowOffset, SHADER_UNIFORM_VEC2)
    SetShaderValue(shader, shadowScaleLoc, shadowScale, SHADER_UNIFORM_FLOAT)
    SetShaderValue(shader, borderThicknessLoc, borderThickness, SHADER_UNIFORM_FLOAT)
  end
end


screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [shaders] example - rounded rectangle")

shader = LoadShader(File.join(SHADER_DIR, "base.vs"),
                    File.join(SHADER_DIR, "rounded_rectangle.fs"))

# Create a rounded rectangle
roundedRectangle = RoundedRectangle.new(
  Vector4.new( 5.0, 10.0, 15.0, 20.0 ),     # Corner radius
  20.0,                                     # Shadow radius
  Vector2.new( 0.0, -5.0 ),                 # Shadow offset
  0.95,                                     # Shadow scale
  5.0,                                      # Border thickness
  shader                                    # Shader
)

# Update shader uniforms
roundedRectangle.update(shader)

rectangleColor = BLUE
shadowColor = DARKBLUE
borderColor = SKYBLUE

SetTargetFPS(60)

until WindowShouldClose()


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    # Draw rectangle box with rounded corners using shader
    rec = Rectangle.new( 50, 70, 110, 60 )
    DrawRectangleLines(rec.x - 20, rec.y - 20, rec.width + 40, rec.height + 40, DARKGRAY)
    DrawText("Rounded rectangle", rec.x - 20, rec.y - 35, 10, DARKGRAY)

    # Flip Y axis to match shader coordinate system
    rec.y = screenHeight - rec.y - rec.height
    SetShaderValue(shader, roundedRectangle.rectangleLoc, [ rec.x, rec.y, rec.width, rec.height ], SHADER_UNIFORM_VEC4)

    # Only rectangle color
    SetShaderValue(shader, roundedRectangle.colorLoc, [ rectangleColor.r/255.0, rectangleColor.g/255.0, rectangleColor.b/255.0, rectangleColor.a/255.0 ], SHADER_UNIFORM_VEC4)
    SetShaderValue(shader, roundedRectangle.shadowColorLoc, [ 0.0, 0.0, 0.0, 0.0 ], SHADER_UNIFORM_VEC4)
    SetShaderValue(shader, roundedRectangle.borderColorLoc, [ 0.0, 0.0, 0.0, 0.0 ], SHADER_UNIFORM_VEC4)

    BeginShaderMode(shader) do
      DrawRectangle(0, 0, screenWidth, screenHeight, WHITE)
    end

    # Draw rectangle shadow using shader
    rec = Rectangle.new( 50, 200, 110, 60 )
    DrawRectangleLines(rec.x - 20, rec.y - 20, rec.width + 40, rec.height + 40, DARKGRAY)
    DrawText("Rounded rectangle shadow", rec.x - 20, rec.y - 35, 10, DARKGRAY)

    rec.y = screenHeight - rec.y - rec.height
    SetShaderValue(shader, roundedRectangle.rectangleLoc, [ rec.x, rec.y, rec.width, rec.height ], SHADER_UNIFORM_VEC4)

    # Only shadow color
    SetShaderValue(shader, roundedRectangle.colorLoc, [ 0.0, 0.0, 0.0, 0.0 ], SHADER_UNIFORM_VEC4)
    SetShaderValue(shader, roundedRectangle.shadowColorLoc, [ shadowColor.r/255.0, shadowColor.g/255.0, shadowColor.b/255.0, shadowColor.a/255.0 ], SHADER_UNIFORM_VEC4)
    SetShaderValue(shader, roundedRectangle.borderColorLoc, [ 0.0, 0.0, 0.0, 0.0 ], SHADER_UNIFORM_VEC4)

    BeginShaderMode(shader) do
      DrawRectangle(0, 0, screenWidth, screenHeight, WHITE)
    end

    # Draw rectangle's border using shader
    rec = Rectangle.new( 50, 330, 110, 60 )
    DrawRectangleLines(rec.x - 20, rec.y - 20, rec.width + 40, rec.height + 40, DARKGRAY)
    DrawText("Rounded rectangle border", rec.x - 20, rec.y - 35, 10, DARKGRAY)

    rec.y = screenHeight - rec.y - rec.height
    SetShaderValue(shader, roundedRectangle.rectangleLoc, [ rec.x, rec.y, rec.width, rec.height ], SHADER_UNIFORM_VEC4)

    # Only border color
    SetShaderValue(shader, roundedRectangle.colorLoc, [ 0.0, 0.0, 0.0, 0.0 ], SHADER_UNIFORM_VEC4)
    SetShaderValue(shader, roundedRectangle.shadowColorLoc, [ 0.0, 0.0, 0.0, 0.0 ], SHADER_UNIFORM_VEC4)
    SetShaderValue(shader, roundedRectangle.borderColorLoc, [ borderColor.r/255.0, borderColor.g/255.0, borderColor.b/255.0, borderColor.a/255.0 ], SHADER_UNIFORM_VEC4)

    BeginShaderMode(shader) do
      DrawRectangle(0, 0, screenWidth, screenHeight, WHITE)
    end

    # Draw one more rectangle with all three colors
    rec = Rectangle.new( 240, 80, 500, 300 )
    DrawRectangleLines(rec.x - 30, rec.y - 30, rec.width + 60, rec.height + 60, DARKGRAY)
    DrawText("Rectangle with all three combined", rec.x - 30, rec.y - 45, 10, DARKGRAY)

    rec.y = screenHeight - rec.y - rec.height
    SetShaderValue(shader, roundedRectangle.rectangleLoc, [ rec.x, rec.y, rec.width, rec.height ], SHADER_UNIFORM_VEC4)

    # All three colors
    SetShaderValue(shader, roundedRectangle.colorLoc, [ rectangleColor.r/255.0, rectangleColor.g/255.0, rectangleColor.b/255.0, rectangleColor.a/255.0 ], SHADER_UNIFORM_VEC4)
    SetShaderValue(shader, roundedRectangle.shadowColorLoc, [ shadowColor.r/255.0, shadowColor.g/255.0, shadowColor.b/255.0, shadowColor.a/255.0 ], SHADER_UNIFORM_VEC4)
    SetShaderValue(shader, roundedRectangle.borderColorLoc, [ borderColor.r/255.0, borderColor.g/255.0, borderColor.b/255.0, borderColor.a/255.0 ], SHADER_UNIFORM_VEC4)

    BeginShaderMode(shader) do
      DrawRectangle(0, 0, screenWidth, screenHeight, WHITE)
    end

    DrawText("(c) Rounded rectangle SDF by Iñigo Quilez. MIT License.", screenWidth - 300, screenHeight - 20, 10, BLACK)
  end
end

UnloadShader(shader)

CloseWindow()
