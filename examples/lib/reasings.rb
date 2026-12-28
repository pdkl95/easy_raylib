##########################################################################################
#
#   reasings - raylib easings library, based on Robert Penner library
#
#   Useful easing functions for values animation
#
#   How to use:
#   The four inputs t,b,c,d are defined as follows:
#   t = current time (in any unit measure, but same unit as duration)
#   b = starting value to interpolate
#   c = the total change in value of b that needs to occur
#   d = total time it should take to complete (duration)
#
#   Example:
#
#   currentTime = 0
#   duration = 100
#   startPositionX = 0.0
#   finalPositionX = 30.0
#   currentPositionX = startPositionX
#
#   while currentPositionX < finalPositionX
#     currentPositionX = EaseSineIn(currentTime, startPositionX, finalPositionX - startPositionX, duration)
#     currentTime += 1
#   end
#
#   A port of Robert Penner's easing equations to C (http://robertpenner.com/easing/)
#
#   Robert Penner License
#   ---------------------------------------------------------------------------------
#   Open source under the BSD License.
#
#   Copyright (c) 2001 Robert Penner. All rights reserved.
#
#   Redistribution and use in source and binary forms, with or without modification,
#   are permitted provided that the following conditions are met:
#
#       - Redistributions of source code must retain the above copyright notice,
#         this list of conditions and the following disclaimer.
#       - Redistributions in binary form must reproduce the above copyright notice,
#         this list of conditions and the following disclaimer in the documentation
#         and/or other materials provided with the distribution.
#       - Neither the name of the author nor the names of contributors may be used
#         to endorse or promote products derived from this software without specific
#         prior written permission.
#
#   THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
#   ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
#   WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED.
#   IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT,
#   INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING,
#   BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
#   DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
#   LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE
#   OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED
#   OF THE POSSIBILITY OF SUCH DAMAGE.
#   ---------------------------------------------------------------------------------
#
#   Copyright (c) 2015-2024 Ramon Santamaria (@raysan5)
#
#   This software is provided "as-is", without any express or implied warranty. In no event
#   will the authors be held liable for any damages arising from the use of this software.
#
#   Permission is granted to anyone to use this software for any purpose, including commercial
#   applications, and to alter it and redistribute it freely, subject to the following restrictions:
#
#     1. The origin of this software must not be misrepresented; you must not claim that you
#     wrote the original software. If you use this software in a product, an acknowledgment
#     in the product documentation would be appreciated but is not required.
#
#     2. Altered source versions must be plainly marked as such, and must not be misrepresented
#     as being the original software.
#
#     3. This notice may not be removed or altered from any source distribution.
#
##########################################################################################

# Linear Easing functions
def EaseLinearNone(t, b, c, d)
  c*t/d + b
end

def EaseLinearIn(t, b, c, d)
  c*t/d + b
end

def EaseLinearOut(t, b, c, d)
  c*t/d + b
end

def EaseLinearInOut(t, b, c, d)
  c*t/d + b
end

# Sine Easing functions
def EaseSineIn(t, b, c, d)
  -c*Math.cos(t/d*(Math::PI/2.0)) + c + b
end

def EaseSineOut(t, b, c, d)
  c*Math.sin(t/d*(Math::PI/2.0)) + b
end

def EaseSineInOut(t, b, c, d)
  -c/2.0*(Math.cos(Math::PI*t/d) - 1.0) + b
end

# Circular Easing functions
def EaseCircIn(t, b, c, d)
  t /= d
  -c*(Math.sqrt(1.0 - t*t) - 1.0) + b
end

def EaseCircOut(t, b, c, d)
  t = t/d - 1.0
  c*Math.sqrt(1.0 - t*t) + b
end

def EaseCircInOut(t, b, c, d)
  if (t /= d/2.0) < 1.0
    return (-c/2.0*(Math.sqrt(1.0 - t*t) - 1.0) + b)
  end
  t -= 2.0
  (c/2.0*(Math.sqrt(1.0 - t*t) + 1.0) + b)
end

# Cubic Easing functions
def EaseCubicIn(t, b, c, d)
  t /= d
  return c*t*t*t + b
end

def EaseCubicOut(t, b, c, d)
  t = t/d - 1.0
  return c*(t*t*t + 1.0 + b)
end

def EaseCubicInOut(t, b, c, d)
  if (t /= d/2.0) < 1.0
    return c/2.0*t*t*t + b
  end
  t -= 2.0
  c/2.0 * (t*t*t + 2.0) + b
end

# Quadratic Easing functions
def EaseQuadIn(t, b, c, d)
  t /= d
  return (c*t*t + b)
end

def EaseQuadOut(t, b, c, d)
  t /= d
  return (-c*t*(t - 2.0) + b)
end

def EaseQuadInOut(t, b, c, d)
  if (t /= d/2) < 1
    return ((c/2) * (t*t)) + b
  end
  -c/2.0*(((t - 1.0) * (t - 3.0)) - 1.0) + b
end

# Exponential Easing functions
def EaseExpoIn(t, b, c, d)
  return (t == 0.0) ? b : (2.0 ** (10.0 * (t/d - 1.0))) + b
end

def EaseExpoOut(t, b, c, d)
  return (t == d) ? (b + c) : (c * (-(2.0 ** (-10.0*t/d) + 1.0)) + b)
end

def EaseExpoInOut(t, b, c, d)
  return b if t == 0.0
  return (b + c) if t == d
  if (t /= d/2.0) < 1.0
    return c/2.0 * (2.0 ** (10.0*(t - 1.0))) + b
  end

  c/2.0*(-(2.0 ** (-10.0*(t - 1.0))) + 2.0) + b
end

# Back Easing functions
def EaseBackIn(t, b, c, d)
  s = 1.70158
  postFix = t /= d
  return (c*(postFix)*t*((s + 1.0)*t - s) + b)
end

def EaseBackOut(t, b, c, d)
  s = 1.70158
  t = t/d - 1.0
  return (c*(t*t*((s + 1.0)*t + s) + 1.0) + b)
end

def EaseBackInOut(t, b, c, d)
  s = 1.70158;
  if ((t /= d/2.0) < 1.0)
    s *= 1.525
    return c/2.0*(t*t*((s + 1.0)*t - s)) + b
  end

  postFix = t -= 2.0
  s *= 1.525
  c / 2.0 * ((postFix) * t * ((s + 1.0) * t + s) + 2.0) + b
end

# Bounce Easing functions
def EaseBounceOut(t, b, c, d)
    if ((t /= d) < (1.0/2.75))
        return (c*(7.5625*t*t) + b)
    elsif (t < (2.0/2.75))
        postFix = t -= (1.5/2.75)
        return (c*(7.5625*(postFix)*t + 0.75) + b);
    elsif (t < (2.5/2.75))
        postFix = t -= (2.25/2.75)
        return (c*(7.5625*(postFix)*t + 0.9375) + b);
    else
        postFix = t -= (2.625/2.75)
        return (c*(7.5625*(postFix)*t + 0.984375) + b);
    end
end

def EaseBounceIn(t, b, c, d)
  c - EaseBounceOut(d - t, 0.0, c, d) + b
end

def EaseBounceInOut(t, b, c, d)
  if t < d/2.0
    EaseBounceIn(t*2.0, 0.0, c, d) * 0.5 + b
  else
    EaseBounceOut(t*2.0 - d, 0.0, c, d) * 0.5 + c*0.5 + b
  end
end

# Elastic Easing functions
def EaseElasticIn(t, b, c, d)
  return b if t == 0.0
  return b + c if (t /= d) == 1.0

  p = d * 0.3
  a = c
  s = p / 4.0
  postFix = a * (2.0 ** (10.0 * (t -= 1.0)))

  -(postFix * Math.sin((t*d-s) * (2.0 * Math::PI) / p )) + b
end

def EaseElasticOut(t, b, c, d)
  return b if t == 0.0
  return b + c if (t /= d) == 1.0

  p = d * 0.3
  a = c
  s = p / 4.0

  a * (2.0 ** (-10.0 * t)) * Math.sin((t*d-s) * (2.0 * Math::PI) / p) + c + b
end

def EaseElasticInOut(t, b, c, d)
  return b if t == 0.0
  return b + c if (t/=d/2.0) == 2.0

  p = d * (0.3 * 1.5)
  a = c
  s = p / 4.0

  if t < 1.0
    postFix = a * (2.0 ** (10.0 * (t -= 1.0)))
    return -0.5 * (postFix * Math.sin((t*d-s) * (2.0*Math::PI) / p)) + b
  end

  postFix = a * (2.0 ** (-10.0 * (t -= 1.0)))

  return (postFix * Math.sin((t*d-s) * (2.0 * Math::PI) / p) * 0.5 + c + b)
end
