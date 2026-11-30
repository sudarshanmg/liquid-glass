#version 440
// Refraction through a rounded glass drop. Near the rim the image is bent:
// sampled from just outside the edge and squeezed in, with a little colour
// dispersion; the centre is slightly magnified. Strongest at the rim and
// faint in the middle, so the frosted glass still reads underneath.
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec2 itemSize;     // the drop, in px
    vec2 itemPos;      // its top-left on the screen, in px
    vec2 screenSize;   // px
    float radius;
    float rim;         // depth of the bending band, px
    float strength;    // 0..1
};
layout(binding = 1) uniform sampler2D wall;

float sdRound(vec2 p, vec2 b, float r) {
    vec2 q = abs(p) - b + r;
    return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
}

void main() {
    vec2 px = qt_TexCoord0 * itemSize;
    vec2 c = itemSize * 0.5;
    vec2 p = px - c;
    float r = min(radius, min(c.x, c.y));
    float d = sdRound(p, c, r);                  // < 0 inside
    if (d > 0.5) { fragColor = vec4(0.0); return; }

    vec2 n = normalize(vec2(sdRound(p + vec2(1, 0), c, r) - sdRound(p - vec2(1, 0), c, r),
                            sdRound(p + vec2(0, 1), c, r) - sdRound(p - vec2(0, 1), c, r)) + 1e-6);
    float t = clamp(1.0 + d / rim, 0.0, 1.0);    // 1 at the edge, 0 deeper than `rim`
    float bend = t * t * t;

    vec2 src = c + p * (1.0 - 0.05 * strength)   // gentle magnification
             + n * bend * rim * 1.4 * strength;  // edge pulls from outside
    vec2 ca = n * bend * 3.0 * strength;         // dispersion
    vec2 base = itemPos + src;
    vec3 col = vec3(texture(wall, (base + ca) / screenSize).r,
                    texture(wall, base / screenSize).g,
                    texture(wall, (base - ca) / screenSize).b);

    float a = (0.12 + 0.78 * bend) * strength * clamp(0.5 - d, 0.0, 1.0);
    fragColor = vec4(col * a, a) * qt_Opacity;
}
