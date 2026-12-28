#version 330

// Input vertex attributes (from vertex shader)
in vec2 fragTexCoord;
in vec4 fragColor;

// Input uniform values
uniform sampler2D texture0;
uniform vec4 colDiffuse;
uniform float time;
uniform vec2 resolution;
uniform vec4 highlight_ring;

// Output fragment color
out vec4 finalColor;

#define TAU 6.283185307179586
#define atan2(y,x) ((abs(x) > abs(y)) ? (TAU/4.0 - atan(x,y)) : atan(y,x))

#define nsin(x) ((sin(x) + 1.0) / 2.0)
#define ncos(x) ((cos(x) + 1.0) / 2.0)

void main()
{
    vec2 uv = gl_FragCoord.xy / resolution.xy;
    vec2 position = highlight_ring.xy;
    position.y = resolution.y - position.y;
    float ring_radius = highlight_ring.z;
    float bridge_count = highlight_ring.w;

    vec2 relpos = gl_FragCoord.xy - position;
    float theta = atan(relpos.y, relpos.x);
    theta += TAU/2.0;

    float spin = time * 11.3;
    //float spin = TAU * nsin(3.5 * time);
    //float spin = 0.0;

    vec3 color = vec3(0.0);
    float alpha = 0.0;

    theta *= 4.0;
    theta += spin;
    //theta = mod(theta + (TAU/2), TAU) - (TAU/2);
    theta = mod(theta, TAU);

    theta -= TAU/2.0;
    theta = abs(theta);
    theta *= 2.0;
    float thetamask = theta * (1.0/TAU);
    float thetamaskpow = pow(thetamask, 2);

    float d = distance(gl_FragCoord.xy, position);
    float dring = abs(ring_radius - d);
    float thickness = 2.0 + (3.0 * thetamask);
    float invline = smoothstep(0.0, thickness, dring);
    float line = 1.0 - invline;
    alpha = line;
    color = mix(vec3(0.8549019607843137, 0.8470588235294118, 0.25098039215686274),
                vec3(0.0784313725490196, 0.6705882352941176, 0.7607843137254902),
                invline * theta);
    alpha = clamp(min(alpha, 1.15 * (thetamask - 0.2)), 0.0, 1.0);
    //alpha = 1.0;
    finalColor = vec4(color, alpha);
}
