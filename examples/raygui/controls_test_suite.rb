#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

unless Raylib::BUILD_RAYGUI
  raise "This demo requires the easy_raylib gem to be built with raygui support. (rebuild WITHOUT '--disable-raygui')"
end

include Raylib

require 'easy_raylib/style_loader'

RAYGUI_DIR = if ENV.has_key?('RAYGUI_DIR')
               ENV['RAYGUI_DIR']
             else
               nil
               # Set this to '<local_raygui_repo>/examples/styles/'
               #"#{ENV['HOME']}/raygui/examples/styles"
             end

if RAYGUI_DIR.nil?
  puts <<END_OF_MSG
#{$0} requires the style_*.rgs files in the raygui project.

Unpack raygui somewhere on localhost, and do one of the following:

1) Edit this file (#{__FILE__}) and set the constant
   RAYGUI_DIR at the top to the path where raygui was unpacked.

OR

2) Set the environment variable RAYGUI_DIR to the same directory.
     # example using bash
     export RAYGUI_DIR="${HOME}/path/to/raygui"
END_OF_MSG
  exit 1
end

STYLE_NAMES = [
  "default",
  "Jungle",
  "Lavanda",
  "Dark",
  "Bluish",
  "Cyber",
  "Terminal",
  "Candy",
  "Cherry",
  "Ashes",
  "Enefete",
  "Sunny",
  "Amber",
  "Genesis"
]

STYLE_OPTIONS = STYLE_NAMES.join(';')

STYLES = STYLE_NAMES.map do |name|
  if name == "default"
    EasyRaylib::StyleLoader.default_style
  else
    filename = "style_#{name.downcase}.rgs"
    path = File.join(RAYGUI_DIR, 'styles', name.downcase, filename)
    EasyRaylib::StyleLoader.load_rgs(path, name)
  end
end

screenWidth = 960
screenHeight = 560

# Initialization
#---------------------------------------------------------------------------------------

InitWindow(screenWidth, screenHeight, "raygui - controls test suite")
SetExitKey(0)

# GUI controls initialization
#----------------------------------------------------------------------------------
dropdownBox000Active = 0.to_mut
dropDown000EditMode = false

dropdownBox001Active = 0.to_mut
dropDown001EditMode = false

spinner001Value = 0.to_mut
spinnerEditMode = false

valueBox002Value = 0.to_mut
valueBoxEditMode = false

textBoxText = "Text box"
textBoxEditMode = false

textBoxMultiText = "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.\n\nDuis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.\n\nThisisastringlongerthanexpectedwithoutspacestotestcharbreaksforthosecases,checkingifworkingasexpected.\n\nExcepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
textBoxMultiEditMode = false

listViewScrollIndex = 0.to_mut
listViewActive = -1.to_mut

listViewExScrollIndex = 0.to_mut
listViewExActive = 2.to_mut
listViewExFocus = -1.to_mut
listViewExList = [ "This", "is", "a", "list view", "with", "disable", "elements", "amazing!" ]

colorPickerValue = RED.dup

sliderValue = 50.0.to_mut
sliderBarValue = 60.to_mut
progressValue = 0.1.to_mut

forceSquaredChecked = false.to_mut

alphaValue = 0.5.to_mut

#comboBoxActive = 1
visualStyleActive = 0.to_mut
prevVisualStyleActive = 0.to_mut

toggleGroupActive = 0.to_mut
toggleSliderActive = 0.to_mut

viewScroll = Vector2.zero
#----------------------------------------------------------------------------------

# Custom GUI font loading
#font = LoadFontEx("fonts/rainyhearts16.ttf", 12, 0, 0)
#GuiSetFont(font)

exitWindow = false
showMessageBox = false

textInput = ""
textInputFileName = ""
showTextInputBox = false

alpha = 1.0

# DEBUG: Testing how those two properties affect all controls!
#GuiSetStyle(DEFAULT, TEXT_PADDING, 0)
#GuiSetStyle(DEFAULT, TEXT_ALIGNMENT, TEXT_ALIGN_CENTER)

SetTargetFPS(60)
#--------------------------------------------------------------------------------------

# RUBY NOTE: moved constant recs creation outside the loop
#            to prevent re-allocating the objects each frame
check_box_rec = Rectangle.new( 25, 108, 15, 15 )
spinner_rec = Rectangle.new( 25, 135, 125, 30 )
value_box_rec = Rectangle.new( 25, 175, 125, 30 )
save_file_button_rec = Rectangle.new( 25, 255, 125, 30 )
group_box_rec = Rectangle.new( 25, 310, 125, 150 )
state_normal_button_rec = Rectangle.new( 30, 320, 115, 30 )
state_focused_button_rec = Rectangle.new( 30, 355, 115, 30 )
state_pressed_button_rec = Rectangle.new( 30, 390, 115, 30 )
state_disabled_button_rec = Rectangle.new( 30, 425, 115, 30 )
visual_style_combo_box_rec = Rectangle.new( 25, 480, 125, 30 )
text_box_rec = Rectangle.new( 25, 215, 125, 30 )
dropDown001_rec = Rectangle.new( 25, 65, 125, 30 )
dropDown000_rec = Rectangle.new( 25, 25, 125, 30 )
list_view_rec = Rectangle.new( 165, 25, 140, 124 )
list_view_ex_rec = Rectangle.new( 165, 162, 140, 184 )
toggle_group_rec = Rectangle.new( 165, 360, 140, 24 )
toggle_slider_rec = Rectangle.new( 165, 480, 140, 30 )
panel_rec = Rectangle.new( 320, 25, 225, 140 )
color_picker_rec = Rectangle.new( 320, 185, 196, 192 )
slider_rec = Rectangle.new( 355, 400, 165, 20 )
slider_bar_rec = Rectangle.new( 320, 430, 200, 20 )
progress_bar_rec = Rectangle.new( 320, 460, 200, 20 )
scroll_panel_bounds_rec = Rectangle.new( 560, 25, 102, 354 )
scroll_panel_content_rec = Rectangle.new( 560, 25, 300, 1200 )
grid_rec = Rectangle.new( 560, 25 + 180 + 195, 100, 120 )
color_bar_alpha_rec = Rectangle.new( 320, 490, 200, 30 )
multi_text_box_rec = Rectangle.new( 678, 25, 258, 492 )

# Main game loop
while !exitWindow   # Detect window close button or ESC key
  # Update
  #----------------------------------------------------------------------------------
  exitWindow = WindowShouldClose()

  showMessageBox = !showMessageBox if IsKeyPressed(KEY_ESCAPE)

  if IsKeyDown(KEY_LEFT_CONTROL) && IsKeyPressed(KEY_S)
    showTextInputBox = true
  end

  if IsFileDropped()
    droppedFiles = LoadDroppedFiles()

    if (droppedFiles.count > 0) && IsFileExtension(droppedFiles.paths[0], ".rgs")
      GuiLoadStyle(droppedFiles.paths[0])
    end

    UnloadDroppedFiles(droppedFiles)   # Clear internal buffers
  end

  #alpha -= 0.002
  alpha = 0.0 if alpha < 0.0
  alpha = 1.0 if IsKeyPressed(KEY_SPACE)

  GuiSetAlpha(alpha)

  #progressValue += 0.002
  if IsKeyPressed(KEY_LEFT)
    progressValue -= 0.1
  elsif IsKeyPressed(KEY_RIGHT)
    progressValue += 0.1
  end
  if progressValue > 1.0
    progressValue = 1.0.to_mut
  elsif progressValue < 0.0
    progressValue = 0.0.to_mut
  end

  if visualStyleActive != prevVisualStyleActive
    STYLES[prevVisualStyleActive].unload!
    STYLES[visualStyleActive].load!
    prevVisualStyleActive = visualStyleActive.dup
  end

  #----------------------------------------------------------------------------------

  # Draw
  #----------------------------------------------------------------------------------
  BeginDrawing() do
    ClearBackground(GetColor(GuiGetStyle(DEFAULT, BACKGROUND_COLOR)))

    # raygui: controls drawing
    #----------------------------------------------------------------------------------
    # Check all possible events that require GuiLock
    GuiLock() if dropDown000EditMode || dropDown001EditMode
    GuiLock() if showTextInputBox

    # First GUI column
    #GuiSetStyle(CHECKBOX, TEXT_ALIGNMENT, TEXT_ALIGN_LEFT)
    GuiCheckBox(check_box_rec, "FORCE CHECK!", forceSquaredChecked)

    GuiSetStyle(TEXTBOX, TEXT_ALIGNMENT, TEXT_ALIGN_CENTER)
    #GuiSetStyle(VALUEBOX, TEXT_ALIGNMENT, TEXT_ALIGN_LEFT)
    if GuiSpinner(spinner_rec, nil, spinner001Value, 0, 100, spinnerEditMode)
      spinnerEditMode = !spinnerEditMode
    end
    if GuiValueBox(value_box_rec, nil, valueBox002Value, 0, 100, valueBoxEditMode)
      valueBoxEditMode = !valueBoxEditMode
    end
    GuiSetStyle(TEXTBOX, TEXT_ALIGNMENT, TEXT_ALIGN_LEFT)
    if GuiTextBox(text_box_rec, textBoxText, 64, textBoxEditMode)
      textBoxEditMode = !textBoxEditMode
    end

    GuiSetStyle(BUTTON, TEXT_ALIGNMENT, TEXT_ALIGN_CENTER)

    if GuiButton(save_file_button_rec, GuiIconText(ICON_FILE_SAVE, "Save File"))
      showTextInputBox = true
    end

    GuiGroupBox(group_box_rec, "STATES")
    #GuiLock()
    GuiSetState(STATE_NORMAL)
    if GuiButton(state_normal_button_rec, "NORMAL")
      # ...
    end
    GuiSetState(STATE_FOCUSED)
    if GuiButton(state_focused_button_rec, "FOCUSED")
      # ...
    end
    GuiSetState(STATE_PRESSED)
    if GuiButton(state_pressed_button_rec, "#15#PRESSED")
      # ...
    end
    GuiSetState(STATE_DISABLED)
    if GuiButton(state_disabled_button_rec, "DISABLED")
      # ...
    end
    GuiSetState(STATE_NORMAL)
    #GuiUnlock()

    GuiComboBox(visual_style_combo_box_rec, STYLE_OPTIONS, visualStyleActive)

    # NOTE: GuiDropdownBox must draw after any other control that can be covered on unfolding
    GuiUnlock() if dropDown000EditMode || dropDown001EditMode
    GuiLock() if showTextInputBox  # Stay locked

    GuiSetStyle(DROPDOWNBOX, TEXT_PADDING, 4)
    GuiSetStyle(DROPDOWNBOX, TEXT_ALIGNMENT, TEXT_ALIGN_LEFT)
    if GuiDropdownBox(dropDown001_rec, "#01#ONE;#02#TWO;#03#THREE;#04#FOUR", dropdownBox001Active, dropDown001EditMode)
      dropDown001EditMode = !dropDown001EditMode
    end
    GuiSetStyle(DROPDOWNBOX, TEXT_ALIGNMENT, TEXT_ALIGN_CENTER)
    GuiSetStyle(DROPDOWNBOX, TEXT_PADDING, 0)

    if GuiDropdownBox(dropDown000_rec, "ONE;TWO;THREE", dropdownBox000Active, dropDown000EditMode)
      dropDown000EditMode = !dropDown000EditMode
    end

    # Second GUI column
    #GuiSetStyle(LISTVIEW, LIST_ITEMS_BORDER_NORMAL, 1)
    GuiListView(list_view_rec, "Charmander;Bulbasaur;#18#Squirtel;Pikachu;Eevee;Pidgey", listViewScrollIndex, listViewActive)
    GuiListViewEx(list_view_ex_rec, listViewExList, 8, listViewExScrollIndex, listViewExActive, listViewExFocus)
    GuiSetStyle(LISTVIEW, LIST_ITEMS_BORDER_NORMAL, 0)

    #GuiToggle(Rectangle.new( 165, 400, 140, 25 ), "#1#ONE", toggleGroupActive)
    GuiToggleGroup(toggle_group_rec, "#1#ONE\n#3#TWO\n#8#THREE\n#23#", toggleGroupActive)
    #GuiDisable()
    GuiSetStyle(SLIDER, SLIDER_PADDING, 2)
    GuiToggleSlider(toggle_slider_rec, "ON;OFF", toggleSliderActive)
    GuiSetStyle(SLIDER, SLIDER_PADDING, 0)

    # Third GUI column
    GuiPanel(panel_rec, "Panel Info")
    GuiColorPicker(color_picker_rec, nil, colorPickerValue)

    #GuiDisable()
    GuiSlider(slider_rec, "TEST", "%2.2f" % sliderValue, sliderValue, -50, 100)
    GuiSliderBar(slider_bar_rec, nil, "%i" % sliderBarValue.to_i, sliderBarValue, 0, 100)

    GuiProgressBar(progress_bar_rec, nil, "%i%%" % (progressValue*100).to_i, progressValue, 0.0, 1.0)
    GuiEnable()

    # NOTE: View rectangle could be used to perform some scissor test
    view = Rectangle.new
    GuiScrollPanel(scroll_panel_bounds_rec, nil, scroll_panel_content_rec, viewScroll, view)

    mouseCell = Vector2.new
    GuiGrid(grid_rec, nil, 20, 3, mouseCell)

    GuiColorBarAlpha(color_bar_alpha_rec, nil, alphaValue)

    GuiSetStyle(DEFAULT, TEXT_ALIGNMENT_VERTICAL, TEXT_ALIGN_TOP)   # WARNING: Word-wrap does not work as expected in case of no-top alignment
    GuiSetStyle(DEFAULT, TEXT_WRAP_MODE, TEXT_WRAP_WORD)            # WARNING: If wrap mode enabled, text editing is not supported
    if GuiTextBox(multi_text_box_rec, textBoxMultiText, 1024, textBoxMultiEditMode)
      textBoxMultiEditMode = !textBoxMultiEditMode
    end
    GuiSetStyle(DEFAULT, TEXT_WRAP_MODE, TEXT_WRAP_NONE)
    GuiSetStyle(DEFAULT, TEXT_ALIGNMENT_VERTICAL, TEXT_ALIGN_MIDDLE)

    GuiSetStyle(DEFAULT, TEXT_ALIGNMENT, TEXT_ALIGN_LEFT)
    GuiStatusBar(Rectangle.new( 0, GetScreenHeight().to_f - 20.0, GetScreenWidth().to_f, 20 ), "This is a status bar")
    GuiSetStyle(DEFAULT, TEXT_ALIGNMENT, TEXT_ALIGN_CENTER)
    #GuiSetStyle(STATUSBAR, TEXT_INDENTATION, 20)

    if showMessageBox
      DrawRectangle(0, 0, GetScreenWidth(), GetScreenHeight(), Fade(RAYWHITE, 0.8))
      btnActive = -1.to_mut
      GuiMessageBox(Rectangle.new( GetScreenWidth().to_f*0.5 - 125.0, GetScreenHeight().to_f*0.5 - 50, 250, 100 ), GuiIconText(ICON_EXIT, "Close Window"), "Do you really want to exit?", "Yes;No", btnActive)

      if (btnActive == 0) || (btnActive == 2)
        showMessageBox = false
      elsif btnActive == 1
        exitWindow = true
      end
    end

    if showTextInputBox
      GuiUnlock()

      DrawRectangle(0, 0, GetScreenWidth(), GetScreenHeight(), Fade(RAYWHITE, 0.8))
      btnActive = -1.to_mut
      result = GuiTextInputBox(Rectangle.new( GetScreenWidth().to_f*0.5 - 120.0, GetScreenHeight().to_f*0.5 - 60.0, 240, 140 ), GuiIconText(ICON_FILE_SAVE, "Save file as..."), "Introduce output file name:", textInput, 255, "Ok;Cancel", btnActive, nil)

      if btnActive == 1
        # TODO: Validate textInput value and save

        TextCopy(textInputFileName, textInput)
      end

      if (btnActive == 0) || (btnActive == 1) || (btnActive == 2)
        showTextInputBox = false
        textInput = ''
      end
    end
    #----------------------------------------------------------------------------------

  end
  #----------------------------------------------------------------------------------
end

# De-Initialization
#--------------------------------------------------------------------------------------
CloseWindow()        # Close window and OpenGL context
#--------------------------------------------------------------------------------------
