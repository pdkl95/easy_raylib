#version 330

// Input vertex attributes (from vertex shader)
in vec2 fragTexCoord;
in vec4 fragColor;

// Input uniform values
uniform sampler2D texture0;
uniform vec4 colDiffuse;
uniform float time;
uniform vec2 resolution;
uniform ivec4 island_sizes;
uniform vec4 island_data;

// Output fragment color
out vec4 finalColor;

/**********************************************************
 * from: https://iquilezles.org/articles/distfunctions2d/ *
 **********************************************************/

/* island size 1 */
float sdCircle(vec2 p, float r)
{
    return length(p) - r;
}

/* island size 2 */
float sdVesica(vec2 p, float r, float d)
{
    p = abs(p);
    p.x *= 1.2;

    float b = sqrt(r*r-d*d);  // can delay this sqrt by rewriting the comparison
    return ((p.y-b)*d > p.x*b) ? length(p-vec2(0.0,b))*sign(d)
                               : length(p-vec2(-d,0.0))-r;
}

/* island size 3 */
float sdEquilateralTriangle(in vec2 p, in float r)
{
    const float k = sqrt(3.0);
    p.x = abs(p.x) - r;
    p.y = p.y + r/k;
    if( p.x+k*p.y>0.0 ) p = vec2(p.x-k*p.y,-k*p.x-p.y)/2.0;
    p.x -= clamp( p.x, -2.0*r, 0.0 );
    return -length(p)*sign(p.y);
}

/* island size 4 */
float sdBox(in vec2 p, in vec2 b)
{
    vec2 d = abs(p)-b;
    return length(max(d,0.0)) + min(max(d.x,d.y),0.0);
}

/* island size 5 */
float sdPentagon(in vec2 p, in float r)
{
    const mat2 rotate_one_tenth_of_tau =
        mat2(0.8090169943749475, 0.5877852522924731,
             -0.5877852522924731, 0.8090169943749475);
    p = rotate_one_tenth_of_tau * p;
    const vec3 k = vec3(0.809016994,0.587785252,0.726542528);
    p.x = abs(p.x);
    p -= 2.0*min(dot(vec2(-k.x,k.y),p),0.0)*vec2(-k.x,k.y);
    p -= 2.0*min(dot(vec2( k.x,k.y),p),0.0)*vec2( k.x,k.y);
    p -= vec2(clamp(p.x,-r*k.z,r*k.z),r);    
    return length(p)*sign(p.y);
}

/* island size 6 */
float sdHexagon(in vec2 p, in float r)
{
    const vec3 k = vec3(-0.866025404,0.5,0.577350269);
    p = abs(p);
    p -= 2.0*min(dot(k.xy,p),0.0)*k.xy;
    p -= vec2(clamp(p.x, -k.z*r, k.z*r), r);
    return length(p)*sign(p.y);
}

/* island size 7 */
float sdStar(in vec2 p, in float r, in int n, in float m)
{
    // next 4 lines can be precomputed for a given shape
    float an = 3.141593/float(n);
    float en = 3.141593/m;  // m is between 2 and n
    vec2  acs = vec2(cos(an),sin(an));
    vec2  ecs = vec2(cos(en),sin(en)); // ecs=vec2(0,1) for regular polygon

    float bn = mod(atan(p.x,p.y),2.0*an) - an;
    p = length(p)*vec2(cos(bn),abs(sin(bn)));
    p -= r*acs;
    p += ecs*clamp( -dot(p,ecs), 0.0, r*acs.y/ecs.y);
    return length(p)*sign(p.x);
}

/* island size 8 */
float sdOctogon(in vec2 p, in float r)
{
    const vec3 k = vec3(-0.9238795325, 0.3826834323, 0.4142135623 );
    p = abs(p);
    p -= 2.0*min(dot(vec2( k.x,k.y),p),0.0)*vec2( k.x,k.y);
    p -= 2.0*min(dot(vec2(-k.x,k.y),p),0.0)*vec2(-k.x,k.y);
    p -= vec2(clamp(p.x, -k.z*r, k.z*r), r);
    return length(p)*sign(p.y);
}

/**********************************************************/

float get_sdf_for_size(int size, vec2 p, float size_mult)
{
    float r = 20.0;
    float mr = r * size_mult;
    switch (size) {
    case 1:  return sdCircle(p, mr);
    case 2:  return sdVesica(p, 0.9 * mr, -r * 0.5);
    case 3:  return sdEquilateralTriangle(p, mr * 1.15);
    case 4:  return sdBox(p, vec2(mr * 0.93));
    case 5:  return sdPentagon(p, mr);
    case 6:  return sdHexagon(p, mr);
    case 7:  return sdStar(p, mr * 1.15, 7, r * 0.0995);
    case 8:  return sdOctogon(p, mr * 1.08);
    case 9:  return sdCircle(p, 0.0);
    default: return sdCircle(p, mr);
    }
}

vec3 get_color(int color_id)
{
    switch (color_id) {
    case -1: return vec3(0.745, 0.129, 0.216);
    case 1:  return vec3(0.0, 0.89, 0.188);
    case 0:  /* fallthrough */
    default: return vec3(0.0, 0.5647, 0.37647);
    }
}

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
    vec2 center = island_data.xy;
    center.y = resolution.y - center.y;
    float island_fade = island_data.z;
    vec2 relpos = gl_FragCoord.xy - center;
    vec2 p = relpos;

    float dist0 = get_sdf_for_size(island_sizes[0], p, 1.0);
    float dist1 = get_sdf_for_size(island_sizes[1], p, 1.0);
    float dist = mix(dist0, dist1, island_fade);

#define target_thickness_base 1.0
#define target_thickness_aa ((target_thickness_base) + 0.3)
    float target_dist = get_sdf_for_size(island_sizes[3], p, 1.5);
    float abs_target_dist = abs(target_dist);
    float target_border = 1.0 - smoothstep(target_thickness_base,
                                           target_thickness_aa,
                                           abs_target_dist);
    float target_alpha = target_border;
    float target_hue = (0.1 * time) + ((0.33 * center.x) + (0.77 * center.y));
    vec3 target_color = hsv2rgb(vec3(target_hue, 0.0, 0.3));


    float border_width = 4.0;
    if (island_sizes[0] ==  9) {
        border_width *= (island_fade == 0.0) ? island_fade : pow(2.0, 10.0 * (island_fade - 1.0));
    }
    float thickness = 2.0;
    float border = smoothstep(0.0, thickness, -dist);
    float alpha = ((dist-border_width) < 0.0) ? 1.0 : border;
    vec3 border_color = get_color(island_sizes[2]);
    vec3 inner_color = vec3(0.95);
    vec3 color = mix(border_color, inner_color, border);

    color = (target_color * (1.0 - alpha)) + (color * alpha);

    alpha = max(alpha, target_alpha);

    finalColor = vec4(color, alpha);
}
