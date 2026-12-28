#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [textures] example - portal window")

# Camera to navigate the "real world" (Dimension A)
camera = Camera3D.new
camera.position = Vector3.new( 0.0, 2.5, 7.0 )
camera.target   = Vector3.new( 0.0, 1.8, 0.0 )
camera.up       = Vector3.new( 0.0, 1.0, 0.0 )
camera.fovy = 45.0
camera.projection = CAMERA_PERSPECTIVE

class Portal
  attr_reader :width, :height, :portalView
  attr_accessor :camera

  FIXED_ATTR = [
    :bottomLeft, :bottomRight, :topLeft,
    :nearPlane, :farPlane,
    :portalA, :portalB
  ]
  attr_accessor *FIXED_ATTR

  def initialize(_width, _height, **opt)
    @width  = _width
    @height = _height

    FIXED_ATTR.each do |name|
      if opt.has_key? name
        instance_variable_set "@#{name}", opt[name]
      else
        raise "missing required kwarg \"#{name}\""
      end
    end

    @portalView = LoadRenderTexture(width, height)
  end

  def offset
    @offset ||= portalB - portalA
  end

  def blInB
    @blInB ||= bottomLeft + offset
  end

  def brInB
    @brInB ||= bottomRight + offset
  end

  def tlInB
    @tlInB ||= topLeft + offset
  end

  def beginPortalMode3D(...)
    _beginPortalMode3D(...)
    if block_given?
      yield
      endPortalMode3D
    end
  end

  # Starts a 3D mode using an off-axis ("oblique frustum") projection, built directly from
  # an eye point and 3 corners of a rectangular window, instead of a fovy centered straight
  # ahead of the camera. This is the standard technique for rendering a scene as seen through
  # a window that isn't necessarily faced head-on (also used for multi-monitor and VR
  # rendering) - the key difference from a normal Camera3D is that the frustum is allowed
  # to be asymmetric, so perspective lines through the window line up correctly from any
  # eye position, instead of behaving like a flat image pasted onto the window
  def _beginPortalMode3D(camera)
    eye = camera.position + offset

    right = Vector3Normalize(Vector3Subtract(brInB, blInB))
    up = Vector3Normalize(Vector3Subtract(tlInB, blInB))
    normal = Vector3Normalize(Vector3CrossProduct(right, up))

    # Vectors from the eye to 3 corners of the window, used to project the window onto
    # the near plane and read off how far it extends left/right/bottom/top of the eye
    toBL = Vector3Subtract(blInB, eye)
    toBR = Vector3Subtract(brInB, eye)
    toTL = Vector3Subtract(tlInB, eye)

    dist = -Vector3DotProduct(toBL, normal)
    if dist < 0.01
      # Keep the eye from crossing the window plane
      dist = 0.01
    end

    scale = nearPlane / dist

    rlDrawRenderBatchActive()

    rlMatrixMode(RL_PROJECTION)
    rlPushMatrix()
    rlSetMatrixProjection(MatrixFrustum(
                            Vector3DotProduct(right, toBL) * scale,
                            Vector3DotProduct(right, toBR) * scale,
                            Vector3DotProduct(   up, toBL) * scale,
                            Vector3DotProduct(   up, toTL) * scale,
                            nearPlane,
                            farPlane))

    # View orientation is fixed to the window's own plane (looking straight through it
    # along its normal), NOT aimed at any target - that's what the asymmetric frustum
    # above is for, and is what lets the eye move off to one side without distorting
    rlMatrixMode(RL_MODELVIEW)
    rlLoadIdentity()
    rlMultMatrixf(MatrixToFloat(MatrixLookAt(eye, Vector3Subtract(eye, normal), up)))

    rlEnableDepthTest()
  end

  # End portal 3D mode and returns to default 2D orthographic mode
  # NOTE: Similar implementation to EndMode3D()
  def endPortalMode3D
    rlDrawRenderBatchActive()      # Update and draw internal render batch

    rlMatrixMode(RL_PROJECTION)    # Switch to projection matrix
    rlPopMatrix()                  # Restore previous matrix (projection) from matrix stack

    rlMatrixMode(RL_MODELVIEW)     # Switch back to modelview matrix
    rlLoadIdentity()               # Reset current matrix (modelview)

    rlDisableDepthTest()           # Disable DEPTH_TEST for 2D
  end
end

portal = Portal.new(
  480, 640,

  # The archway opening, in Dimension A world space (used both to draw the frame and
  # as the window rectangle the oblique projection is built from)
  bottomLeft:  Vector3.new( -1.5, 0.0, 0.0 ),
  bottomRight: Vector3.new(  1.5, 0.0, 0.0 ),
  topLeft:     Vector3.new( -1.5, 4.0, 0.0 ),

  nearPlane: 0.05,
  farPlane:  100.0,

  # The archway sits at portalA and looks out onto portalB, far away in world space.
  # Every frame, Dimension B gets rendered to a texture using the same relative eye
  # and window position, shifted by the offset between the two portals
  portalA: Vector3.new( 0.0, 0.0, 0.0 ),
  portalB: Vector3.new( 0.0, 0.0, -60.0 )
)

DisableCursor()        # Lock cursor for first-person free camera controls
SetTargetFPS(60)

portal_background_color = Color.new( 10, 5, 20, 255 )
until WindowShouldClose()
  UpdateCamera(camera, CAMERA_FREE)
  time = GetTime()

  # Render Dimension B into an offscreen texture, using an oblique projection so
  # its perspective lines up with the archway exactly as the real camera sees it
  BeginTextureMode(portal.portalView) do
    ClearBackground(portal_background_color)

    portal.beginPortalMode3D(camera) do
      DrawGrid(30, 0.8)

      # Floating pulsing core sphere
      corePos = Vector3Add(portal.portalB, Vector3.new( 0.0, 2.0 + Math.sin(time * 2.5) * 0.4, -4.0 ))
      DrawSphere(corePos, 1.2, PURPLE)
      DrawSphereWires(corePos, 1.25, 16, 16, MAGENTA)

      # Orbiting cubes
      4.times do |i|
        angle = time * 1.5 + i * (Math::PI / 2.0)
        pos = portal.portalB + Vector3.new(
                Math.sin(angle) * 2.5,
                2.0 + Math.cos(time * 3.0 + i) * 0.5,
                -4.0 + Math.cos(angle) * 2.5
              )

        DrawCube(pos, 0.5, 0.5, 0.5, LIME)
        DrawCubeWires(pos, 0.52, 0.52, 0.52, DARKGREEN)
      end
    end
  end

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawGrid(20, 1.0)

      # Side pillars
      DrawCube(Vector3.new( -3.5, 2.0, 0.0 ), 0.8, 4.0, 0.8, DARKGRAY)
      DrawCubeWires(Vector3.new( -3.5, 2.0, 0.0 ), 0.8, 4.0, 0.8, ORANGE)
      DrawCube(Vector3.new( 3.5, 2.0, 0.0 ), 0.8, 4.0, 0.8, DARKGRAY)
      DrawCubeWires(Vector3.new( 3.5, 2.0, 0.0 ), 0.8, 4.0, 0.8, ORANGE)

      # Golden archway frame and solid base
      DrawCubeWires(Vector3.new( 0.0, 2.0, 0.0 ), 3.2, 4.2, 0.2, GOLD)
      DrawCube(Vector3.new( 0.0, 0.05, 0.0 ), 3.4, 0.1, 0.6, MAROON)

      # Solid backing wall, only ever seen if looking at the archway from behind
      DrawCube(Vector3.new( 0.0, 2.0, -0.05 ), 3.1, 4.1, 0.05, MAROON)

      # The portal opening itself: a plain quad textured with the Dimension B
      # render, filling the archway exactly, so nothing "leaks" outside its shape
      rlSetTexture(portal.portalView.texture.id)
      rlBegin(RL_QUADS) do
        rlColor4ub(255, 255, 255, 255)
        rlNormal3f(0.0, 0.0, 1.0)
        rlTexCoord2f(0.0, 0.0); rlVertex3f(portal.bottomLeft.x, portal.bottomLeft.y, portal.bottomLeft.z)
        rlTexCoord2f(1.0, 0.0); rlVertex3f(portal.bottomRight.x, portal.bottomRight.y, portal.bottomRight.z)
        rlTexCoord2f(1.0, 1.0); rlVertex3f(portal.bottomRight.x, 4.0, portal.bottomRight.z)
        rlTexCoord2f(0.0, 1.0); rlVertex3f(portal.topLeft.x, portal.topLeft.y, portal.topLeft.z)
      end
      rlSetTexture(0)
    end

    # HUD overlay
    DrawRectangle(15, 15, 520, 100, Fade(BLACK, 0.75))
    DrawRectangleLines(15, 15, 520, 100, GOLD)
    DrawText("PORTAL WINDOW", 28, 25, 20, GOLD)
    DrawText("Look through the golden arch into Dimension B", 28, 52, 20, RAYWHITE)
    DrawText("Controls: Mouse to look | WASD to move", 28, 80, 20, GRAY)
  end
end

portal.portalView.unload!

CloseWindow()
