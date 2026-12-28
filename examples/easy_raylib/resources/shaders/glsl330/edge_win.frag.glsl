#version 330

// Input vertex attributes (from vertex shader)
in vec2 fragTexCoord;
in vec4 fragColor;

// Input uniform values
uniform sampler2D texture0;
uniform vec4 colDiffuse;
uniform float time;
uniform vec2 resolution;

// Output fragment color
out vec4 finalColor;

#define TAU 6.283185307179586
#define atan2(y,x) ((abs(x) > abs(y)) ? (TAU/4.0 - atan(x,y)) : atan(y,x))

#define nsin(x) ((sin(x) + 1.0) / 2.0)
#define ncos(x) ((cos(x) + 1.0) / 2.0)

vec3 hsv2rgb(vec3 c)
{
    vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
    vec3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
    return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}

void main()
{
    float t = time * 0.333;
    vec2 uv = gl_FragCoord.xy / resolution.xy;
    float uvsum = uv.x + uv.y;
    float anim1 = uvsum + t;
    float anim2 = uvsum - t;
    vec3 hsv1 = vec3(mod(anim1, 360.0), 0.85, 0.7);
    vec3 hsv2 = vec3(mod(anim2, 360.0), 1.0, 1.0);
    vec3 c1 = hsv2rgb(hsv1);
    vec3 c2 = hsv2rgb(hsv2);

    //fragColor.xy has bridge,border amount
    float total = fragColor.x + fragColor.y;
    float fragMix = fragColor.y / total;
    vec3 color = mix(c1, c2, fragMix);
    finalColor = vec4(color, 1.0);
}
