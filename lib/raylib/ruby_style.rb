# frozen_string_literal: true

module Raylib
  alias_method :orig_BeginDrawing, :BeginDrawing
  def BeginDrawing()
    orig_BeginDrawing()
    if block_given?
      yield
      EndDrawing()
    end
  end

  alias_method :orig_BeginMode2D, :BeginMode2D
  def BeginMode2D(...)
    orig_BeginMode2D(...)
    if block_given?
      yield
      EndMode2D()
    end
  end

  alias_method :orig_BeginMode3D, :BeginMode3D
  def BeginMode3D(...)
    orig_BeginMode3D(...)
    if block_given?
      yield
      EndMode3D()
    end
  end

  alias_method :orig_BeginTextureMode, :BeginTextureMode
  def BeginTextureMode(...)
    orig_BeginTextureMode(...)
    if block_given?
      yield
      EndTextureMode()
    end
  end

  alias_method :orig_BeginShaderMode, :BeginShaderMode
  def BeginShaderMode(...)
    orig_BeginShaderMode(...)
    if block_given?
      yield
      EndShaderMode()
    end
  end

  alias_method :orig_BeginBlendMode, :BeginBlendMode
  def BeginBlendMode(...)
    orig_BeginBlendMode(...)
    if block_given?
      yield
      EndBlendMode()
    end
  end

  alias_method :orig_BeginScissorMode, :BeginScissorMode
  def BeginScissorMode(...)
    orig_BeginScissorMode(...)
    if block_given?
      yield
      EndScissorMode()
    end
  end

  alias_method :orig_BeginVrStereoMode, :BeginVrStereoMode
  def BeginVrStereoMode(...)
    orig_BeginVrStereoMode(...)
    if block_given?
      yield
      EndVrStereoMode()
    end
  end

  alias_method :orig_rlPushMatrix, :rlPushMatrix
  def rlPushMatrix()
    orig_rlPushMatrix()
    if block_given?
      yield
      rlPopMatrix()
    end
  end

  alias_method :orig_rlBegin, :rlBegin
  def rlBegin(...)
    orig_rlBegin(...)
    if block_given?
      yield
      rlEnd()
    end
  end
end
