#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

# TAU is easier to understand than PI
TAU = 2.0 * Math::PI

screenWidth, screenHeight = 800, 600

SetConfigFlags(FLAG_MSAA_4X_HINT)
InitWindow(screenWidth, screenHeight, "Feedback")

SetTargetFPS(30)

feedback_shader = if Raylib::Config::GRAPHICS_API_OPENGL_33
                    Shader.load_from_memory nil, <<GLSL
#version 330

in vec2 fragTexCoord;
in vec4 fragColor;

uniform sampler2D texture0;
uniform vec4 colDiffuse;
uniform float time;
uniform float fade;

out vec4 finalColor;

vec2 rotate(vec2 point, float rads) {
    float cs = cos(rads);
    float sn = sin(rads);
    return point * mat2(cs, -sn, sn, cs);
}

float spiralSDF(vec2 st, float t) {
    st -= 0.5;
    float r = dot(st, st);
    float a = atan(st.y, st.x);
    return abs(sin(fract(log(r) * t + a * 0.159)));
}

void main()
{
    float cdist = distance(fragTexCoord, vec2(0.5));

    float turns = abs(sin(time * 0.333)) + 1.0;
    float s1 = spiralSDF(fragTexCoord, turns);
    float s2 = spiralSDF(fragTexCoord.yx, turns);
    vec2 spiral = vec2(s1, s2);

    ivec2 munch_coord = ivec2(gl_FragCoord.xy) % 256;
    int munch_time = int(time * 137.0) % 512;
    if (munch_time >= 256) { munch_time = 512 - munch_time; }
    int munch = munch_coord.x ^ munch_coord.y;
    float munch_mask = float((munch + munch_time) ^ 256) / 256.0;

    vec2 offset = spiral * 0.5 * cdist * sin(time * 0.57);
    offset *= munch_mask;
    offset *= fade;

    float spin = 0.5 * cdist * sin(time * 0.237) * fade;
    vec2 rFragTexCoord = rotate(fragTexCoord - vec2(0.5), spin) + vec2(0.5);

    vec4 texel1 = texture(texture0, fragTexCoord);
    vec4 texel2 = texture(texture0, rFragTexCoord);
    vec4 texel3 = texture(texture0, fragTexCoord + offset);
    vec4 texel4 = texture(texture0, rFragTexCoord + offset);
    float mix1amount = 0.5 + (0.3 * sin(time * 3.0));
    mix1amount = mix(mix1amount, mix1amount * munch_mask, 0.333);
    vec4 texel13 = mix(texel1, texel3, mix1amount);
    vec4 texel24 = mix(texel2, texel4, mix1amount);
    vec4 mixed_texel = mix(texel13, texel24, 0.5 + (0.13 * sin(time * 0.7)));
    vec4 texel = mix(texel1, mixed_texel, fade);
    vec3 color = texel.rgb;
    finalColor = vec4(color, texel.a) * colDiffuse * fragColor;
}
GLSL
                  else
                    nil
                  end

if feedback_shader
  feedback_shader_time_loc = feedback_shader.get_location('time')
  feedback_shader_fade_loc = feedback_shader.get_location('fade')
end

feedback_shader_fade = 50

center = Vector2.new(screenWidth / 2, screenHeight / 2)

do_feedback_effect = true
do_position_lissajous = true

# Effect Variations
feedback_effect_mode = :spread   # "spread/"/"star" feedback effect
#feedback_effect_mode = :smooth   # "smooth"/"bloom" feedback effect
#feedback_effect_mode = :quad     # "quad"/"multi-render" feedback effect
#feedback_effect_mode = :target   # "target follower" feedback effect

feedback_rotation_data = {
  target: {
    base: -15.5,
    freq: 0.811,
    mag: 180.0
  },
  quad: {
    base: 0.0,
    freq: 1.7,
    mag: 38.0
  },
  spread: {
    base: -15.5,
    freq: 0.811,
    mag: 180.0
  },
  smooth: {
    base: 1.5,
    freq: 0,
    mag: 0
  }
}

feedback_rotation_remap_mode = :sqrt

# Some constants that define the spin/waving of
# the 3 polygons. Each component in the vec3s
# are associated with one of the polygons.
# Vectors are used instead of arrays or a Polygon
# class because it allows e.g. the rotation math
# to be done in parallel.
poly_radius    = Vector3.new(220, 150, 80)
poly_step_base = Vector3.new(1.15, 0.0, -0.73)
poly_step_freq = Vector3.new(4.2, 2, 3.67)
poly_step_mag  = Vector3.new(0.33, 0.333, 0.4) * TAU
poly_step_off  = Vector3.new(0.333, 0.25, 0.25)

# Lissajous curve parameters that offset
# the position of each polygon
move_unit = screenWidth / 200
poly_pos_hmag  = [ 0.0, 5.0, 6.0 ].map { |x| x * move_unit }
poly_pos_vmag  = [ 0.0, 4.0, 3.0 ].map { |x| x * move_unit }
poly_pos_hfreq = [ 1.0, 2.0, 5.0 ]
poly_pos_vfreq = [ 1.0, 3.0, 4.0 ]

# current rotation 
poly_rotate = Vector3.zero

# We need TWO window size textures so can read
# the previous frane's texture while drawing
# to a texture for the current frame.
#
# At the end of each rrame, these two tectures
# will be swapped so this frame's "current"
# becomes next frame's "previous".
target_current  = LoadRenderTexture(screenWidth, screenHeight)
target_previous = LoadRenderTexture(screenWidth, screenHeight)

target_current.texture.set_wrap! TEXTURE_WRAP_CLAMP
target_previous.texture.set_wrap! TEXTURE_WRAP_CLAMP

# Color used to fade out the effect in the 1st texture draw
fade_gray = 0xFA
feedback_fade_color = Color.new(fade_gray, fade_gray, fade_gray, 0xFF)
# Alpha blending varation used in the 2nd texture draw
feedback_fade_blend_color = ColorAlpha(feedback_fade_color, 0.77)

# Texture source region. Just the full window sizel same as the render targets
# NOTE: Due to the way raylib uses OpenGL, rendering to a texture and then
#       drawing that testure will flip the Y coordinate, The height in this
#       Rectangle is negated to compensate.
feedback_srcrec = Rectangle.new( 0, 0, screenWidth, -screenHeight )
# Texture draw region. Starts the same as feedback_source with an ofset origin.
feedback_dstrec = Rectangle.new( center.x, center.y, screenWidth, screenHeight )
# Texture draw regions for quad mode
quad_center = Vector2.new( center.x / 2, center.y / 2 )
feedback_quad_dstrec = [
  Rectangle.new( center.x + quad_center.x, center.y + quad_center.y, screenWidth / 2, screenHeight / 2),
  Rectangle.new( center.x + quad_center.x, center.y - quad_center.y, screenWidth / 2, screenHeight / 2),
  Rectangle.new( center.x - quad_center.x, center.y + quad_center.y, screenWidth / 2, screenHeight / 2),
  Rectangle.new( center.x - quad_center.x, center.y - quad_center.y, screenWidth / 2, screenHeight / 2)
]

# Expand the draw region (origin stays fixed at the center)
def expand_rec(rec, zoom)
  rec.x      -= zoom
  rec.y      -= zoom
  rec.width  += zoom * 2
  rec.height += zoom * 2
end
expand_rec(feedback_dstrec, screenWidth / 80)

# Misc. polygon drawing params
poly_line_width = 11.0
poly_edge_color = ColorAlpha(BLACK, 0.18)

poly_position_offset = Array.new(3) { Vector2.new }
poly_position        = Array.new(3) { Vector2.new }

target_mode_timer = -1
target_mode_current = 0
target_node_random_point = Vector2.new
target_mode_func = ->() { target_node_random_point }
target_modes = [
  [1.3, ->() { target_node_random_point }],
  [3.0, ->() { center }],
  [1.8, ->() { target_node_random_point }],
  [4.1, ->() { Vector2.new(Math.sin(GetTime()), Math.cos(GetTime())).scale(screenHeight * 0.275) + center }],
  [2.6, ->() { target_node_random_point }],
  [3.3, ->() { Vector2.new(Math.sin(-GetTime()), Math.cos(GetTime())).scale(screenHeight * 0.319) + center }],
]

mattract_center = center.dup
mattract_max_step = screenWidth / 20
mattract_center_flip_y = Vector2.new

show_help = true

until WindowShouldClose()
  time = GetTime()

  # vector math to rotate the polygons in fun, uncorrelated waves
  poly_step = poly_step_base + (((poly_step_freq * time).sin) * poly_step_mag)
  poly_rotate += poly_step

  # vary the feedback effect
  fbdata = feedback_rotation_data[feedback_effect_mode]
  feedback_rotation = fbdata[:mag] * ((Math.sin(fbdata[:freq] * time) + 1.0) * 0.5)
  feedback_rotation += fbdata[:base]

  case feedback_rotation_remap_mode
  when :sqrt
    feedback_rotation = Math.sqrt(feedback_rotation.abs)
  end

  inner_pulse = 0.0

  if do_position_lissajous
    # offset the position of each -olygon by a Lissajous curve
    3.times do |i|
      poly_position_offset[i].x = Math.sin(poly_pos_hfreq[i] * time) * poly_pos_hmag[i]
      poly_position_offset[i].y = Math.cos(poly_pos_vfreq[i] * time) * poly_pos_vmag[i]
    end

    inner_pulse = (Math.cos(poly_pos_vfreq[2] * poly_pos_hfreq[2] * time * 0.125) + 1.0) * move_unit * 0.5
  end

  # Toggle the feedback effect on/off
  if IsKeyPressed(KEY_SPACE)
    do_feedback_effect = !do_feedback_effect
  end

  # Toggle position movement
  if IsKeyPressed(KEY_P)
    do_position_lissajous = !do_position_lissajous
    unless do_position_lissajous
      3.times do |i|
        poly_position_offset[i].x = 0.0
        poly_position_offset[i].y = 0.0
      end
    end
  end

  if IsKeyPressed(KEY_M)
    feedback_effect_mode = case feedback_effect_mode
                           when :target then :quad
                           when :quad   then :spread
                           when :spread then :smooth
                           when :smooth then :target
                           end
  end

  if IsKeyPressed(KEY_R)
    feedback_rotation_remap_mode = case feedback_rotation_remap_mode
                                   when :none then :sqrt
                                   when :sqrt then :none
                                   end
  end

  if IsKeyPressed(KEY_PAGE_UP)
    feedback_shader_fade += 10
    if feedback_shader_fade > 100
      feedback_shader_fade = 100
    end
  end

  if IsKeyPressed(KEY_PAGE_DOWN)
    feedback_shader_fade -= 10
    if feedback_shader_fade < 0
      feedback_shader_fade = 0
    end
  end

  if IsKeyPressed(KEY_H)
    show_help = !show_help
  end

  mattract_target = if IsCursorOnScreen()
                      GetMousePosition()
                    elsif feedback_effect_mode == :target
                      if target_mode_timer < time
                        next_target_time, target_mode_func = target_modes[target_mode_current]
                        target_mode_timer = time + next_target_time * 0.3
                        target_mode_current += 1
                        if target_mode_current >= target_modes.length
                          target_mode_current = 0
                        end
                        target_node_random_point.set( rand(screenWidth-20)+10, rand(screenHeight-20)+19 )
                      end
                      target_mode_func.call
                    else
                      center
                    end


  mattract_fade = mattract_center.distance(mattract_target) / screenWidth

  mattract_center.move_towards!(mattract_target, mattract_max_step * mattract_fade)
  mattract_center_flip_y.set(
    mattract_center.x,
    screenHeight - mattract_center.y
  )

  3.times do |i|
    mattract_fract = (i+1).to_f / 3.0
    poly_position[i].copy(center.lerp(mattract_center_flip_y, mattract_fract))
    poly_position[i].add!(poly_position_offset[i])
  end
  mtarget_deviation = center.distance(mattract_target) / (screenWidth * 0.5)
  mattract_rot = ((TAU/18) * Math.sin(time * 1.37)) * mtarget_deviation
  poly_position[0].rotate_around!(-mattract_rot * 2, center)
  poly_position[1].rotate_around!( mattract_rot, center)

  # Draw the next frame onto the "current" texture, so it will be available
  # in the next frane as the "previous" texture
  BeginTextureMode(target_current) do
    ClearBackground(BLACK)

    if do_feedback_effect
      flip = if do_position_lissajous
               180.0
             else
               0.0
             end

      if feedback_shader
        feedback_shader.set_uniform(feedback_shader_time_loc, time, SHADER_UNIFORM_FLOAT)
        feedback_shader.set_uniform(feedback_shader_fade_loc, feedback_shader_fade * 0.01, SHADER_UNIFORM_FLOAT)
        BeginShaderMode(feedback_shader)
      end

      if feedback_effect_mode == :quad
        4.times do |i|
          DrawTexturePro(target_previous.texture,
                         feedback_srcrec,
                         feedback_quad_dstrec[i],
                         quad_center,
                         feedback_rotation,
                         feedback_fade_color)

          DrawTexturePro(target_previous.texture,
                         feedback_srcrec,
                         feedback_quad_dstrec[i],
                         quad_center,
                         flip - feedback_rotation,
                         feedback_fade_blend_color)
        end
      else
        # Draw the previous frame
        #   - zoomed in slightly
        #   - rotated by ~1 degree
        #   - tinted towards background black so it eventually fades out
        DrawTexturePro(target_previous.texture,
                       feedback_srcrec,
                       feedback_dstrec,
                       center,
                       feedback_rotation,
                       feedback_fade_color)

        # Draw the same texture __again__
        #   - with the same zoom
        #   - rotated in the oppossite direction
        #   - tinted to add an alpha value that blends this draw cakk
        #     with the previous texture
        DrawTexturePro(target_previous.texture,
                       feedback_srcrec,
                       feedback_dstrec,
                       center,
                       flip - feedback_rotation,
                       feedback_fade_blend_color)

      end

      EndShaderMode() if feedback_shader
    end

    # Draw the actual scene for this frame (just some spinning polygons)
    DrawPolyLinesEx(poly_position[0], 5, poly_radius.x, poly_rotate.x, poly_line_width, BLUE)
    DrawPolyLinesEx(poly_position[1], 4, poly_radius.y, poly_rotate.y, poly_line_width, GREEN)
    DrawPolyLinesEx(poly_position[2], 3, poly_radius.z, poly_rotate.z, poly_line_width + inner_pulse, RED)
  end

  # Draw the actual frame
  BeginDrawing() do
    # First copy the the texture that was just drawn onto the actual framebuffer
    DrawTexture(target_current.texture, 0, 0, WHITE)

    unless do_position_lissajous
      # add an edge highlight that is not be included in the feedback effect
      # NOTE: each texture draw flips the Y axis, so the rotation is negated to compensate
      DrawPolyLinesEx(poly_position[0], 5, poly_radius.x, -poly_rotate.x, 1, poly_edge_color)
      DrawPolyLinesEx(poly_position[1], 4, poly_radius.y, -poly_rotate.y, 1, poly_edge_color)
      DrawPolyLinesEx(poly_position[2], 3, poly_radius.z, -poly_rotate.z, 1, poly_edge_color)
    end

    # finally, draw ui text on top of the final result in the output framebuffer
    if show_help
      DrawText("Texture feedback is %s" % (do_feedback_effect ? "ON" : "OFF"), 20, 20, 10, WHITE)
      DrawText("<SPACE> to %s feedback" % (do_feedback_effect ? "disable" : "enable"), 20, 36, 10, WHITE)

      DrawText("Feedback effect mode is #{feedback_effect_mode.to_s.upcase}", 20, 60, 10, WHITE)
      DrawText("<M> to change effect mode", 20, 76, 10, WHITE)

      DrawText("Rotation remap mode is #{feedback_rotation_remap_mode.to_s.upcase}", 20, 100, 10, WHITE)
      DrawText("<R> to change remap mode", 20, 116, 10, WHITE)

      DrawText("Position Lissajous mode is %s" % (do_position_lissajous ? "ON" : "OFF"), 20, 140, 10, WHITE)
      DrawText("<P> to %s position Lissajous mode" % (do_position_lissajous ? "disable" : "enable"), 20, 156, 10, WHITE)

      DrawText("Shader effects at #{feedback_shader_fade}%", 20, 180, 10, WHITE)
      DrawText("<PAGE_UP>/<PAGE_DOWN> raise/lower", 20, 196, 10, WHITE)

      DrawText("<H> to show/hide this help text", 20, 220, 10, WHITE)
    end
  end

  # Swap the texture buffers
  target_current, target_previous = target_previous, target_current
end

feedback_shader.unload! if feedback_shader

target_current.unload!
target_previous.unload!
CloseWindow()
