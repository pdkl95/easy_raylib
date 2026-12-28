class Light
  MAX_LIGHTS = 4

  # shortened variation because Light::LIGHT_ is redundant
  DIRECTIONAL = 0
  POINT = 1

  # also include the LIGHT_ version for backwards compatability
  LIGHT_DIRECTIONAL = 0
  LIGHT_POINT = 1

  @count = 0
  class << self
    attr_accessor :count
  end

  attr_accessor :type,
                :enabled,
                :position,
                :target,
                :color,
                :attenuation,
                :intensity

  attr_reader :enabledLoc,
              :typeLoc,
              :positionLoc,
              :targetLoc,
              :colorLoc,
              :attenuationLoc,
              :intensityLoc

  def initialize(type, position, target, color, shader, intensity = nil)
    @enabled = true
    @type = type
    @position = position
    @target = target
    @color = color
    @intensity = intensity

    @enabledLoc = GetShaderLocation(shader, "lights[%i].enabled" % Light.count)
    @typeLoc = GetShaderLocation(shader, "lights[%i].type" % Light.count)
    @positionLoc = GetShaderLocation(shader, "lights[%i].position" % Light.count)
    @targetLoc = GetShaderLocation(shader, "lights[%i].target" % Light.count)
    @colorLoc = GetShaderLocation(shader, "lights[%i].color" % Light.count)

    @intensityLoc = GetShaderLocation(shader, "lights[%i].intensity" % Light.count) unless intensity.nil?
    
    update! shader

    Light.count += 1
  end

  def enabled_int
    enabled ? 1 : 0
  end

  def color_normalized
    @color_normalized ||= color.normalize
  end

  def update!(shader)
    SetShaderValue(shader, enabledLoc, enabled_int, SHADER_UNIFORM_INT)
    SetShaderValue(shader, typeLoc, type, SHADER_UNIFORM_INT)

    SetShaderValue(shader, positionLoc, position, SHADER_UNIFORM_VEC3)
    SetShaderValue(shader, targetLoc, target, SHADER_UNIFORM_VEC3)
    SetShaderValue(shader, colorLoc, color_normalized, SHADER_UNIFORM_VEC4)

    SetShaderValue(shader, intensityLoc, intensity, SHADER_UNIFORM_FLOAT) unless intensity.nil?
  end
end
