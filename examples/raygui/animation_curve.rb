#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

unless Raylib::BUILD_RAYGUI
  raise "This demo requires the easy_raylib gem to be built with raygui support. (rebuild WITHOUT '--disable-raygui')"
end

include Raylib

require_relative '../lib/gui_curve_editor'

RAYGUI_DIR = if ENV.has_key?('RAYGUI_DIR')
               ENV['RAYGUI_DIR']
             else
               nil
               # Set this to '<local_raygui_repo>/examples/styles/'
               #"#{ENV['HOME']}/raygui/examples/styles"
             end

if RAYGUI_DIR.nil?
  $use_styles = false
  puts <<END_OF_MSG
RAYGUI_DIE not found!

#{$0} can use the style_*.rgs files in the raygui project.

To enable this feature, Unpack raygui somewhere on localhost,
and do one of the following:

1) Edit this file (#{__FILE__}) and set the constant
   RAYGUI_DIR at the top to the path where raygui was unpacked.

OR

2) Set the environment variable RAYGUI_DIR to the same directory.
     # example using bash
     export RAYGUI_DIR="${HOME}/path/to/raygui"
END_OF_MSG
else
  require 'easy_raylib/style_loader'

  $use_styles = true
  names = []
  puts "Loading raygui styles from: #{RAYGUI_DIR}/styles"
  Dir.glob("#{RAYGUI_DIR}/styles/**/style_*.rgs", sort: true) do |path|
    basename = File.basename(path)
    names << basename.delete_prefix("style_").delete_suffix(".rgs")
  end
  STYLE_NAMES = names.freeze

  STYLES = STYLE_NAMES.map do |name|
    if name == "default"
      EasyRaylib::StyleLoader.default_style
    else
      filename = "style_#{name.downcase}.rgs"
      path = File.join(RAYGUI_DIR, 'styles', name.downcase, filename)
      EasyRaylib::StyleLoader.load_rgs(path, name)
    end
  end

  STYLE_COMBO_BOX_OPTIONS = STYLES.map(&:name).join(';')
end

def load_curve_defaults(curves)
  # X pos
  curves[0].start_value = 28
  curves[0].end_value = 506
  curves[0].numPoints = 4
  curves[0].selectedIndex = 0
  curves[0].editLeftTangent = false
  curves[0].editRightTangent = false
  curves[0].points[0].position.set(0.000000, 0.000000) ; curves[0].points[0].tangents.set(0.000000, 1.515101) ; curves[0].points[0].leftLinear = true ; curves[0].points[0].rightLinear = true
  curves[0].points[1].position.set(0.422414, 0.640000) ; curves[0].points[1].tangents.set(-2.824348, -4.494999) ; curves[0].points[1].leftLinear = false ; curves[0].points[1].rightLinear = false
  curves[0].points[2].position.set(0.732759, 0.210000) ; curves[0].points[2].tangents.set(0.000000, 2.956133) ; curves[0].points[2].leftLinear = false ; curves[0].points[2].rightLinear = true
  curves[0].points[3].position.set(1.000000, 1.000000) ; curves[0].points[3].tangents.set(2.956133, 0.000000) ; curves[0].points[3].leftLinear = true ; curves[0].points[3].rightLinear = true

  # Y pos
  curves[1].start_value = 405
  curves[1].end_value = 135
  curves[1].numPoints = 7
  curves[1].selectedIndex = 0
  curves[1].editLeftTangent = false
  curves[1].editRightTangent = false
  curves[1].points[0].position.set(0.000000, 1.000000) ; curves[1].points[0].tangents.set( 0.000000  , 0.000000) ; curves[1].points[0].leftLinear = false ; curves[1].points[0].rightLinear = false
  curves[1].points[1].position.set(0.140000, 0.000000) ; curves[1].points[1].tangents.set(-10.000000 ,10.000000) ; curves[1].points[1].leftLinear = false ; curves[1].points[1].rightLinear = false
  curves[1].points[2].position.set(0.450000, 0.000000) ; curves[1].points[2].tangents.set(-10.000000 ,10.000000) ; curves[1].points[2].leftLinear = false ; curves[1].points[2].rightLinear = false
  curves[1].points[3].position.set(0.670000, 0.000000) ; curves[1].points[3].tangents.set(-10.000000 ,10.000000) ; curves[1].points[3].leftLinear = false ; curves[1].points[3].rightLinear = false
  curves[1].points[4].position.set(0.830000, 0.000000) ; curves[1].points[4].tangents.set(-10.000000 ,10.000000) ; curves[1].points[4].leftLinear = false ; curves[1].points[4].rightLinear = false
  curves[1].points[5].position.set(0.940000, 0.000000) ; curves[1].points[5].tangents.set(-10.000000 ,10.000000) ; curves[1].points[5].leftLinear = false ; curves[1].points[5].rightLinear = false
  curves[1].points[6].position.set(1.000000, 0.000000) ; curves[1].points[6].tangents.set(-10.000000 , 0.000000) ; curves[1].points[6].leftLinear = false ; curves[1].points[6].rightLinear = false

  # X size
  curves[2].start_value = 1
  curves[2].end_value = 64
  curves[2].numPoints = 16
  curves[2].selectedIndex = 0
  curves[2].editLeftTangent = false
  curves[2].editRightTangent = false
  curves[2].points[0].position.set(0.000000, 0.492063) ; curves[2].points[0].tangents.set(0,0) ; curves[2].points[0].leftLinear = false ; curves[2].points[0].rightLinear = false
  curves[2].points[1].position.set(0.130000, 0.492063) ; curves[2].points[1].tangents.set(0,0) ; curves[2].points[1].leftLinear = false ; curves[2].points[1].rightLinear = false
  curves[2].points[2].position.set(0.140000, 0.746032) ; curves[2].points[2].tangents.set(0,0) ; curves[2].points[2].leftLinear = false ; curves[2].points[2].rightLinear = false
  curves[2].points[3].position.set(0.150000, 0.492063) ; curves[2].points[3].tangents.set(0,0) ; curves[2].points[3].leftLinear = false ; curves[2].points[3].rightLinear = false
  curves[2].points[4].position.set(0.440000, 0.490000) ; curves[2].points[4].tangents.set(0,0) ; curves[2].points[4].leftLinear = false ; curves[2].points[4].rightLinear = false
  curves[2].points[5].position.set(0.450000, 0.682540) ; curves[2].points[5].tangents.set(0,0) ; curves[2].points[5].leftLinear = false ; curves[2].points[5].rightLinear = false
  curves[2].points[6].position.set(0.460000, 0.480000) ; curves[2].points[6].tangents.set(0,0) ; curves[2].points[6].leftLinear = false ; curves[2].points[6].rightLinear = false
  curves[2].points[7].position.set(0.660000, 0.492063) ; curves[2].points[7].tangents.set(0,0) ; curves[2].points[7].leftLinear = false ; curves[2].points[7].rightLinear = false
  curves[2].points[8].position.set(0.670000, 0.619048) ; curves[2].points[8].tangents.set(0,0) ; curves[2].points[8].leftLinear = false ; curves[2].points[8].rightLinear = false
  curves[2].points[9].position.set(0.680000, 0.492063) ; curves[2].points[9].tangents.set(0,0) ; curves[2].points[9].leftLinear = false ; curves[2].points[9].rightLinear = false
  curves[2].points[10].position.set(0.820000, 0.492063) ; curves[2].points[10].tangents.set(0,0) ; curves[2].points[10].leftLinear = false ; curves[2].points[10].rightLinear = false
  curves[2].points[11].position.set(0.830000, 0.619048) ; curves[2].points[11].tangents.set(0,0) ; curves[2].points[11].leftLinear = false ; curves[2].points[11].rightLinear = false
  curves[2].points[12].position.set(0.840000, 0.492063) ; curves[2].points[12].tangents.set(0,0) ; curves[2].points[12].leftLinear = false ; curves[2].points[12].rightLinear = false
  curves[2].points[13].position.set(0.930000, 0.492063) ; curves[2].points[13].tangents.set(0,0) ; curves[2].points[13].leftLinear = false ; curves[2].points[13].rightLinear = false
  curves[2].points[14].position.set(0.940000, 0.619048) ; curves[2].points[14].tangents.set(0,0) ; curves[2].points[14].leftLinear = false ; curves[2].points[14].rightLinear = false
  curves[2].points[15].position.set(0.950000, 0.492063) ; curves[2].points[15].tangents.set(0,0) ; curves[2].points[15].leftLinear = false ; curves[2].points[15].rightLinear = false

  # Y Size
  curves[3].start_value = 1
  curves[3].end_value = 64
  curves[3].numPoints = 16
  curves[3].selectedIndex = 0
  curves[3].editLeftTangent = false
  curves[3].editRightTangent = false
  curves[3].points[0].position.set(0.000000, 0.492063) ; curves[3].points[0].tangents.set(0,0) ; curves[3].points[0].leftLinear = false ; curves[3].points[0].rightLinear = false
  curves[3].points[1].position.set(0.130000, 0.492063) ; curves[3].points[1].tangents.set(0,0) ; curves[3].points[1].leftLinear = false ; curves[3].points[1].rightLinear = false
  curves[3].points[2].position.set(0.140000, 0.238095) ; curves[3].points[2].tangents.set(0,0) ; curves[3].points[2].leftLinear = false ; curves[3].points[2].rightLinear = false
  curves[3].points[3].position.set(0.150000, 0.492063) ; curves[3].points[3].tangents.set(0,0) ; curves[3].points[3].leftLinear = false ; curves[3].points[3].rightLinear = false
  curves[3].points[4].position.set(0.440000, 0.492063) ; curves[3].points[4].tangents.set(0,0) ; curves[3].points[4].leftLinear = false ; curves[3].points[4].rightLinear = false
  curves[3].points[5].position.set(0.450000, 0.301587) ; curves[3].points[5].tangents.set(0,0) ; curves[3].points[5].leftLinear = false ; curves[3].points[5].rightLinear = false
  curves[3].points[6].position.set(0.460000, 0.492063) ; curves[3].points[6].tangents.set(0,0) ; curves[3].points[6].leftLinear = false ; curves[3].points[6].rightLinear = false
  curves[3].points[7].position.set(0.660000, 0.492063) ; curves[3].points[7].tangents.set(0,0) ; curves[3].points[7].leftLinear = false ; curves[3].points[7].rightLinear = false
  curves[3].points[8].position.set(0.670000, 0.365079) ; curves[3].points[8].tangents.set(0,0) ; curves[3].points[8].leftLinear = false ; curves[3].points[8].rightLinear = false
  curves[3].points[9].position.set(0.680000, 0.492063) ; curves[3].points[9].tangents.set(0,0) ; curves[3].points[9].leftLinear = false ; curves[3].points[9].rightLinear = false
  curves[3].points[10].position.set(0.820000, 0.492063) ; curves[3].points[10].tangents.set(0,0) ; curves[3].points[10].leftLinear = false ; curves[3].points[10].rightLinear = false
  curves[3].points[11].position.set(0.830000, 0.365079) ; curves[3].points[11].tangents.set(0,0) ; curves[3].points[11].leftLinear = false ; curves[3].points[11].rightLinear = false
  curves[3].points[12].position.set(0.840000, 0.492063) ; curves[3].points[12].tangents.set(0,0) ; curves[3].points[12].leftLinear = false ; curves[3].points[12].rightLinear = false
  curves[3].points[13].position.set(0.930000, 0.492063) ; curves[3].points[13].tangents.set(0,0) ; curves[3].points[13].leftLinear = false ; curves[3].points[13].rightLinear = false
  curves[3].points[14].position.set(0.940000, 0.365079) ; curves[3].points[14].tangents.set(0,0) ; curves[3].points[14].leftLinear = false ; curves[3].points[14].rightLinear = false
  curves[3].points[15].position.set(0.950000, 0.507937) ; curves[3].points[15].tangents.set(0,0) ; curves[3].points[15].leftLinear = false ; curves[3].points[15].rightLinear = false

  # Rotation
  curves[4].start_value = -360
  curves[4].end_value = 360
  curves[4].numPoints = 9
  curves[4].selectedIndex = 0
  curves[4].editLeftTangent = false
  curves[4].editRightTangent = false
  curves[4].points[0].position.set(0.140000, 0.500000) ; curves[4].points[0].tangents.set(0,0) ; curves[4].points[0].leftLinear = false ; curves[4].points[0].rightLinear = false
  curves[4].points[1].position.set(0.450000, 0.500000) ; curves[4].points[1].tangents.set(0,0) ; curves[4].points[1].leftLinear = false ; curves[4].points[1].rightLinear = false
  curves[4].points[2].position.set(0.670000, 0.500000) ; curves[4].points[2].tangents.set(0,0) ; curves[4].points[2].leftLinear = false ; curves[4].points[2].rightLinear = false
  curves[4].points[3].position.set(0.830000, 0.500000) ; curves[4].points[3].tangents.set(0,0) ; curves[4].points[3].leftLinear = false ; curves[4].points[3].rightLinear = false
  curves[4].points[4].position.set(0.940000, 0.500000) ; curves[4].points[4].tangents.set(0,0) ; curves[4].points[4].leftLinear = false ; curves[4].points[4].rightLinear = false
  curves[4].points[5].position.set(1.000000, 0.500000) ; curves[4].points[5].tangents.set(0,0) ; curves[4].points[5].leftLinear = false ; curves[4].points[5].rightLinear = false
  curves[4].points[6].position.set(0.000000, 0.472222) ; curves[4].points[6].tangents.set(0,0) ; curves[4].points[6].leftLinear = false ; curves[4].points[6].rightLinear = false
  curves[4].points[7].position.set(0.302752, 0.527778) ; curves[4].points[7].tangents.set(0,0) ; curves[4].points[7].leftLinear = false ; curves[4].points[7].rightLinear = false
  curves[4].points[8].position.set(0.577982, 0.472222) ; curves[4].points[8].tangents.set(0,0) ; curves[4].points[8].leftLinear = false ; curves[4].points[8].rightLinear = false

end

# Initialization
#---------------------------------------------------------------------------------------
screenWidth = 800
screenHeight = 540

InitWindow(screenWidth, screenHeight, "raygui - animation curves")
SetTargetFPS(60)

# Gui style
GuiLoadStyleDefault()

visualStyleActive = 0.to_mut
prevVisualStyleActive = 0

if $use_styles
  puts "init loading style 0"
  STYLES[visualStyleActive].load!
end

fontSize = GuiGetStyle(DEFAULT, TEXT_SIZE)
margin = 8

# Gui states
scrollOffset = Vector2.new
contentRect = Rectangle.new
moveSlider = false
sectionActive = Array.new(5) { false }
sectionActive[0] = true
sectionNames = [ "X Position", "Y Position", "Width", "Height", "Rotation" ]
editValueBox = Array.new(5) { Array.new(4) { false } }
valTextBox = Array.new(5) { Array.new(4) { '' } }
playAnimation = true
showHelp = true

settingsRect = Rectangle.new(
  screenWidth - screenWidth / 3,
  0,
  screenWidth / 3,
  screenHeight
)

# Animation curves
# 0 -> Ball X position
# 1 -> Ball Y position
# 2 -> Ball Width
# 3 -> Ball Height
# 4 -> Ball rotation
curves = Array.new(5) { GuiCurveEditor::State.new }
load_curve_defaults(curves)

# Animation time
time = 0.0
animationTime = 4.0.to_mut

#SetTargetFPS(60)
#--------------------------------------------------------------------------------------

# Main game loop
until WindowShouldClose()    # Detect window close button or ESC key
  # Update
  #----------------------------------------------------------------------------------
  time += GetFrameTime() if playAnimation

  # Reset timer
  time = 0 if time > animationTime

  # Ball animation
  t = time / animationTime
  ballPos = Vector2.new( curves[0].eval_at(t), curves[1].eval_at(t) )
  ballSize = Vector2.new( curves[2].eval_at(t), curves[3].eval_at(t) )
  ballRotation = curves[4].eval_at(t)

  # Update style
  if visualStyleActive.to_i != prevVisualStyleActive
    p visualStyleActive
    STYLES[visualStyleActive].load!

    fontSize = GuiGetStyle(DEFAULT, TEXT_SIZE)
    prevVisualStyleActive = visualStyleActive.to_i
  end

  # Update settings panel rect
  sliderRect = Rectangle.new(
    settingsRect.x - 4,
    settingsRect.y,
    4,
    settingsRect.height
  )
  if CheckCollisionPointRec(GetMousePosition(), sliderRect) && IsMouseButtonPressed(MOUSE_BUTTON_LEFT)
    moveSlider = true
  end
  if IsMouseButtonUp(MOUSE_BUTTON_LEFT)
    moveSlider = false
  end

  if moveSlider
    settingsRect.x = GetMouseX()

    # Minimum-Maximum size
    if settingsRect.x > (screenWidth - 4)
      settingsRect.x = screenWidth - 4
    elsif settingsRect.x < 4
      settingsRect.x = 4
    end

    settingsRect.width = screenWidth - settingsRect.x
  end

  #----------------------------------------------------------------------------------

  # Draw
  #----------------------------------------------------------------------------------
  BeginDrawing() do
    ClearBackground(GetColor( GuiGetStyle(DEFAULT, BACKGROUND_COLOR)))

    # Scene
    #----------------------------------------------------------------------------------
    DrawRectangle(curves[0].start_value, curves[1].end_value, curves[0].end_value - curves[0].start_value, curves[1].start_value - curves[1].end_value, BLUE)  # Sky

    DrawRectangle(curves[0].start_value, curves[1].start_value, curves[0].end_value - curves[0].start_value, 32, DARKGREEN)  # Ground

    BeginScissorMode(curves[0].start_value, curves[1].end_value, curves[0].end_value - curves[0].start_value, curves[1].start_value - curves[1].end_value+32) do

      DrawRectanglePro(Rectangle.new(ballPos.x, ballPos.y, ballSize.x, ballSize.y), Vector2.new(ballSize.x * 0.5, ballSize.y * 0.5), ballRotation, PINK)  # Ball

      DrawLine(ballPos.x, ballPos.y, ballPos.x + Math.cos(ballRotation*DEG2RAD) * ballSize.x, ballPos.y + Math.sin(ballRotation * DEG2RAD) * ballSize.y, RED)
      DrawLine(ballPos.x, ballPos.y, ballPos.x + Math.cos((ballRotation + 90) * DEG2RAD) * ballSize.x, ballPos.y + Math.sin((ballRotation + 90) * DEG2RAD) * ballSize.y, GREEN)
    end

    # Bounds
    DrawRectangleLines(curves[0].start_value, curves[1].end_value, curves[0].end_value - curves[0].start_value, curves[1].start_value - curves[1].end_value + 32, GetColor(GuiGetStyle(DEFAULT, BORDER_COLOR_NORMAL)))
    #----------------------------------------------------------------------------------

    # GUI
    #----------------------------------------------------------------------------------
    if showHelp
      if GuiWindowBox(Rectangle.new(margin, margin, settingsRect.x - 2 * margin, curves[1].end_value - 2 * margin), "help")
        showHelp = false
      end
      helpTextRect = Rectangle.new( 2 * margin, 2 * margin + RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT, settingsRect.x - 4 - 4*margin, 0 )
      GuiLabel(Rectangle.new(helpTextRect.x, helpTextRect.y + helpTextRect.height, helpTextRect.width, fontSize), "Curve widget controls:")
      helpTextRect.height += fontSize + margin
      GuiLabel(Rectangle.new(helpTextRect.x, helpTextRect.y + helpTextRect.height, helpTextRect.width, fontSize), "- Left click to move/add point or move tangents")
      helpTextRect.height += fontSize+margin * 0.5
      GuiLabel(Rectangle.new(helpTextRect.x, helpTextRect.y + helpTextRect.height, helpTextRect.width, fontSize), "- While moving a tangent, hold SHIFT to disable tangent symetry")
      helpTextRect.height += fontSize+margin * 0.5
      GuiLabel(Rectangle.new(helpTextRect.x, helpTextRect.y + helpTextRect.height, helpTextRect.width, fontSize), "- Right click to remove a point")
      helpTextRect.height += fontSize+margin * 0.5
      DrawRectangleGradientV(margin, margin + curves[1].end_value - 2 * margin, settingsRect.x - 2 * margin, 12, Color.new( 0,0,0,100 ), BLANK)
    end

    # Settings panel
    GuiScrollPanel(settingsRect, "Settings", contentRect, scrollOffset, nil)

    BeginScissorMode(settingsRect.x, settingsRect.y + RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT, settingsRect.width, settingsRect.height)

    # Rebuild the content Rect
    contentRect.set(
      settingsRect.x + margin,
      RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT + margin,
      settingsRect.width - 2 * margin - GuiGetStyle(LISTVIEW, SCROLLBAR_WIDTH),
      0
    )

    # Help button
    if GuiButton(Rectangle.new( contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width, 1.5 * fontSize ), GuiIconText(showHelp ? ICON_EYE_ON : ICON_EYE_OFF, "Curve controls help"))
      showHelp = !showHelp
    end

    contentRect.height += 1.5 * fontSize + margin

    # Animation Time slider
    GuiSlider(Rectangle.new( contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width * 0.5, fontSize ), nil, "Animation Time: %.2fs" % animationTime, animationTime, 1, 8)
    contentRect.height += fontSize + margin

    # Load default curves
    if GuiButton(Rectangle.new( contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width, 1.5 * fontSize ), "Load Default Curves")
      load_curve_defaults(curves)
      animationTime = 4.0.to_mut
      time = 0.0
    end
    contentRect.height += 1.5 * fontSize + margin

    # Styles
    if $use_styles
      GuiLabel(Rectangle.new( contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width, fontSize ), "Style:")
      contentRect.height += fontSize
      GuiComboBox(Rectangle.new(contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width, 1.5 * fontSize ), STYLE_COMBO_BOX_OPTIONS, visualStyleActive)
      contentRect.height += 1.5 * fontSize + margin
    end

    # Draw curves with their controls
    #----------------------------------------------------------------------------------
    5.times do |i|
      # Collapsing section
      headerRect = Rectangle.new(
        contentRect.x,
        contentRect.y + contentRect.height + scrollOffset.y,
        contentRect.width, 1.5 * fontSize
      )
      GuiStatusBar(headerRect, nil)

      if GuiLabelButton(headerRect, GuiIconText(sectionActive[i] ? ICON_ARROW_DOWN_FILL : ICON_ARROW_RIGHT_FILL, sectionNames[i]))
        sectionActive[i] = !sectionActive[i]
      end

      contentRect.height += 1.5 * fontSize + margin

      # Skip this section
      next unless sectionActive[i]

      # Draw curve control
      curveRect = Rectangle.new(
        contentRect.x,
        contentRect.y + contentRect.height + scrollOffset.y,
        contentRect.width,
        fontSize * 12
      )
      EndScissorMode()  # Stop clipping from setting rect

      # Curves can leaks from control boundary... scissor it !
      BeginScissorMode(curveRect.x, curveRect.y, curveRect.width, curveRect.height) do
        curves[i].draw(curveRect)
      end

      # Resume clipping from setting rect
      BeginScissorMode(settingsRect.x, settingsRect.y + RAYGUI_WINDOWBOX_STATUSBAR_HEIGHT, settingsRect.width, settingsRect.height)
      contentRect.height += fontSize * 12 + margin

      # Draw selected point controls
      point = curves[i].points[curves[i].selectedIndex]

      tmpbool = MutableBool[point.leftLinear]
      GuiCheckBox(Rectangle.new( contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, 1.5 * fontSize, 1.5 * fontSize ), "Left Linear", tmpbool)
      point.leftLinear = tmpbool.to_bool

      tmpbool = MutableBool[point.rightLinear]
      GuiCheckBox(Rectangle.new( contentRect.x + contentRect.width * 0.5, contentRect.y + contentRect.height + scrollOffset.y, 1.5 * fontSize, 1.5 * fontSize ), "Right Linear", tmpbool)
      point.rightLinear = tmpbool.to_bool

      contentRect.height += 1.5 * fontSize + margin

      # Positions
      GuiLabel(Rectangle.new( contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width, fontSize ), "Position")
      contentRect.height += fontSize

      unless editValueBox[i][0]
        # Transform x position to string
        valTextBox[i][0] = "%.6g" % point.position.x
      end

      unless editValueBox[i][1]
        # Transform y position to string
        valTextBox[i][1] = "%.6g" % (curves[i].start_value + (curves[i].end_value - curves[i].start_value) * point.position.y)
      end

      # X pos
      if GuiTextBox(Rectangle.new( contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width * 0.5 - margin, 1.5 * fontSize ), valTextBox[i][0], 20, editValueBox[i][0])
        editValueBox[i][0] = !editValueBox[i][0]

        # Input ended
        unless editValueBox[i][0]
          # Try to convert text to float and assign it to the point
          value = valTextBox[i][0].to_f

          unless valTextBox[i][0].empty?
              point.position.x = (value < 0) ? 0 : ((value > 1) ? 1 : value)
          end
        end
      end

      # Y pos
      if GuiTextBox(Rectangle.new( contentRect.x + contentRect.width * 0.5, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width * 0.5, 1.5 * fontSize ), valTextBox[i][1], 20, editValueBox[i][1])
        editValueBox[i][1] = !editValueBox[i][1]

        # Input ended
        unless editValueBox[i][1]
          # Try to convert text to float and assign it to the point
          value = valTextBox[i][1].to_f

          unless valTextBox[i][1].empty?
            normalizedVal = (value - curves[i].start_value) / (curves[i].end_value - curves[i].start_value)
            point.position.y = (normalizedVal < 0) ? 0 : ((normalizedVal > 1) ? 1 : normalizedVal)
          end
        end
      end

      contentRect.height += 1.5 * fontSize + margin

      # Tangents
      GuiLabel(Rectangle.new( contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width, fontSize ), "Tangents")
      contentRect.height += fontSize

      unless editValueBox[i][2]
        # Transform left tangent to string
        valTextBox[i][2] = "%.6g" % point.tangents.x
      end
      unless editValueBox[i][3]
        # Transform right tangent to string
        valTextBox[i][3] = "%.6g" % point.tangents.y
      end

      # Left tan
      if GuiTextBox(Rectangle.new( contentRect.x, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width * 0.5 - margin, 1.5 * fontSize ), valTextBox[i][2], 20, editValueBox[i][2])
        editValueBox[i][2] = !editValueBox[i][2]

        # Input ended
        unless editValueBox[i][2]
          # Try to convert text to float and assign it to the point
          value = valTextBox[i][2].to_f
          unless valTextBox[i][2].empty?
            point.tangents.x = value
          end
        end
      end

      # Right tan
      if GuiTextBox(Rectangle.new( contentRect.x + contentRect.width * 0.5, contentRect.y + contentRect.height + scrollOffset.y, contentRect.width * 0.5, 1.5 * fontSize ), valTextBox[i][3], 20, editValueBox[i][3])
        editValueBox[i][3] = !editValueBox[i][3]

        # Input ended
        unless editValueBox[i][3]
          # Try to convert text to float and assign it to the point
          value = valTextBox[i][3].to_f
          unless valTextBox[i][3].empty?
            point.tangents.y = value
          end
        end
      end

      contentRect.height += 1.5 * fontSize + margin
    end

    contentRect.height += margin

    EndScissorMode()

    # Settings panel shadow
    DrawRectangleGradientH(settingsRect.x - 12, 0, 12, settingsRect.height, BLANK, Color.new( 0, 0, 0, 100 ))

    # Slider
    if moveSlider
      DrawRectangle(sliderRect.x, sliderRect.y, sliderRect.width, sliderRect.height, GetColor(GuiGetStyle(DEFAULT, BASE_COLOR_PRESSED)))
    elsif CheckCollisionPointRec(GetMousePosition(), sliderRect)
      DrawRectangle(sliderRect.x, sliderRect.y, sliderRect.width, sliderRect.height, GetColor(GuiGetStyle(DEFAULT, BASE_COLOR_FOCUSED)))
    end

    # Draw Time controls
    #----------------------------------------------------------------------------------
    timeLineRect = Rectangle.new(
      0,
      screenHeight - 4 * fontSize,
      settingsRect.x,
      4 * fontSize
    )

    GuiPanel(Rectangle.new( timeLineRect.x, timeLineRect.y, timeLineRect.width, 2 * fontSize ), nil)
    GuiLabel(Rectangle.new( timeLineRect.x, timeLineRect.y, timeLineRect.width, 2 * fontSize ), "Normalized Time: %.3f" % (time / animationTime))

    if GuiButton(Rectangle.new( timeLineRect.x + timeLineRect.width * 0.5 - 2 * fontSize - margin * 0.25, timeLineRect.y, 2 * fontSize, 2 * fontSize ), GuiIconText((playAnimation ? ICON_PLAYER_PAUSE : ICON_PLAYER_PLAY), ""))
      playAnimation = !playAnimation
    end

    if GuiButton(Rectangle.new( timeLineRect.x + timeLineRect.width * 0.5 + margin * 0.25, timeLineRect.y, 2 * fontSize, 2 * fontSize ), GuiIconText(ICON_PLAYER_STOP, ""))
      playAnimation = false
      time = 0
    end

    animTime = time / animationTime
    GuiSlider(Rectangle.new( timeLineRect.x, timeLineRect.y + 2 * fontSize, timeLineRect.width, timeLineRect.height - 2 * fontSize ), nil, nil, animTime, 0, 1)
    time = animationTime*animTime

    # Time panel shadow
    DrawRectangleGradientV(timeLineRect.x, timeLineRect.y - 12, timeLineRect.width, 12, BLANK, Color.new( 0, 0, 0, 100 ))
  end
end

CloseWindow()
