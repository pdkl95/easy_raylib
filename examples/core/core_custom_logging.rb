#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

# RUBY NOTE: The va_list type from stdarg.h is problem.
#
# The "va_list args" parameter normally received by this
# callback function is opaque; it cannot be easily parsed
# into e.g. a ruby Array. It can only be passed to another
# variable argument function (such as vprintf) or the each
# individual parameter must be extracted with va_arg(),
# which requires knowing the type of each param (probably
# by parsing the type from ther format string.
#
# Even worse, when calling TraceLog() from ruby, there isn't
# a good way to map arbitrary given arguments into a variable
# length (ellipsis) C call,
#
# Therefor, access to individual arguments both when calling
# TraceLog() and when receiving a TraceLogCallback is not
# supported. In both cases, the variable arguments are first
# converted into a single string with vsprintf/rb_vsprintf,
# which is what you receive in the "text" parameter below.

# Custom logging function
def CustomTraceLog(msgType, text)
  timeStr = Time.now.localtime.strftime("%Y-%m-%d %H:%M:%S")
  printf "[%s] ", timeStr
  
  case msgType
  when LOG_INFO    then printf "[INFO] : "
  when LOG_ERROR   then printf "[ERROR]: "
  when LOG_WARNING then printf "[WARN] : "
  when LOG_DEBUG   then printf "[DEBUG]: "
  end

  puts text
end

screenWidth  = 800
screenHeight = 450

# Set custom logger
SetTraceLogCallback(method(:CustomTraceLog))

InitWindow(screenWidth, screenHeight, "raylib [core] example - custom logging")

# RUBY NOTE: added some test messages

TraceLog(LOG_INFO,    "Should not see the next LOG_DEBUG message (default TraceLogLevel does not include LOG_DEFAULT) -->")
TraceLog(LOG_DEBUG,   "Test message at level LOG_DEBUG")
TraceLog(LOG_INFO,    "<-- (after LOG_DEBUG message)")

TraceLog(LOG_WARNING, "Test message at level LOG_WARNING")
TraceLog(LOG_ERROR,   "Test message at level LOG_ERROR")
TraceLog(LOG_INFO,    "Test message at level LOG_INFO")

SetTraceLogLevel(LOG_DEBUG)
TraceLog(LOG_INFO,    "The following LOG_DEBUG message SHOULD appear (after SetTraceLogLevel(LOG_DEBUG) was called) -->")
TraceLog(LOG_DEBUG,   "Test message at level LOG_DEBUG")
TraceLog(LOG_INFO,    "<-- (after LOG_DEBUG message)")


SetTargetFPS(60)

until WindowShouldClose()


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    DrawText("Check out the console output to see the custom logger in action!", 60, 200, 20, LIGHTGRAY)
  end
end

CloseWindow()
