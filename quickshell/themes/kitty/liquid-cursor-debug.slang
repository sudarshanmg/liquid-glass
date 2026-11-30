#language slang 2026
// Liquid cursor trail. Three stages per frame:
//   0  update the tail's state and write it into the bottom rows of `a`
//   1  copy `a` into `persist`, so the next frame can read it
//   2  draw the stretched cursor: a bridge from the tail to the cursor that
//      pinches thinner in the middle the further it stretches
// The tail holds still while keys keep arriving (key repeat or continuous
// typing) and springs toward the cursor once they stop.
//
// State is stored as bits, one per texel and channel, each exactly 0 or 1:
// kitty's intermediate textures may be colour-converted, which scrambles
// fractional values but leaves 0 and 1 alone.
//   row 0: r = tail left, g = tail bottom, b = tail velocity   (16 bits each)
//   row 1: r = cursor left, g = cursor bottom, b = cursor width
//   row 2: r = cursor height, g = "state written" flag (bit 0)
// The cursor's own geometry is kept because kitty zeroes it once its built-in
// trail stops, which happens right as you let go.

import kitty_custom_shader_types;

static const int STAGE = 0; // set per group by the pipeline

static const float HOLD_GAP = 0.13;  // seconds without a cursor move that count as "let go"
static const float SPRING_K = 520.0; // pull of the tail toward the cursor after release
static const float SPRING_C = 32.0;  // damping; below 2*sqrt(K) leaves a little overshoot
static const float PINCH = 0.45;     // how thin the middle of a long stretch gets
static const float OPACITY = 0.9;
static const int BITS = 16;
static const float MAXV = 65535.0;

float4 texel(KittyTextures t, float2 vp, int x, int y) {
    return t.persist.Sample((float2(x, y) + 0.5) / vp);
}
// Read a 16-bit value from channel `c` of row `y`, scaled back to 0..1.
float readValue(KittyTextures t, float2 vp, int y, int c) {
    float v = 0.0;
    for (int i = 0; i < BITS; i++) {
        float4 s = texel(t, vp, i, y);
        float b = c == 0 ? s.r : (c == 1 ? s.g : s.b);
        if (b > 0.5) v += exp2(float(i));
    }
    return v / MAXV;
}
float bitOf(float x, int i) {
    float q = floor(saturate(x) * MAXV + 0.5);
    return fmod(floor(q / exp2(float(i))), 2.0);
}

struct State { float tailL, tailB, vel, curL, curB, curW, curH; bool valid; };

State readState(KittyTextures t, float2 vp) {
    State s;
    s.tailL = readValue(t, vp, 0, 0);
    s.tailB = readValue(t, vp, 0, 1);
    s.vel = (readValue(t, vp, 0, 2) - 0.5) * 16.0;
    s.curL = readValue(t, vp, 1, 0);
    s.curB = readValue(t, vp, 1, 1);
    s.curW = readValue(t, vp, 1, 2);
    s.curH = readValue(t, vp, 2, 0);
    s.valid = texel(t, vp, 0, 2).g > 0.5;
    return s;
}

public float4
fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    if (STAGE == 1) return t.a.Sample(t.pos);

    float2 vp = float2(d.viewport_size_pixels);
    int2 px = int2(floor(t.pos * vp));
    // cursor_trail_edge: x = left, y = right, z = top, w = bottom (UV, y up).
    // Zero once kitty's own trail stops; then the stored geometry is used.
    float4 e = d.cursor_trail_edge;
    bool live = (e.y - e.x) > 0.0;

    if (STAGE == 0) {
        if (px.y > 2 || px.x >= BITS) return color;   // only the state rows
        State s = readState(t, vp);
        if (live) { s.curL = e.x; s.curB = e.w; s.curW = e.y - e.x; s.curH = e.z - e.w; }
        float dt = clamp(d.timestamp - d.last_rendered_at, 0.0, 0.05);
        bool held = (d.timestamp - d.cursor_trail_change_time) < HOLD_GAP;
        bool newRow = abs(s.tailB - s.curB) > s.curH * 0.5;
        if (!s.valid || newRow || s.curW <= 0.0) {
            s.tailL = s.curL; s.tailB = s.curB; s.vel = 0.0;
        } else if (held) {
            s.vel = 0.0;
        } else {
            float acc = SPRING_K * (s.curL - s.tailL) - SPRING_C * s.vel;
            s.vel = clamp(s.vel + acc * dt, -7.9, 7.9);
            s.tailL += s.vel * dt;
            if (abs(s.curL - s.tailL) * vp.x < 0.3 && abs(s.vel) * vp.x < 2.0) { s.tailL = s.curL; s.vel = 0.0; }
        }
        int i = px.x;
        if (px.y == 0) return float4(bitOf(s.tailL, i), bitOf(s.tailB, i), bitOf(s.vel / 16.0 + 0.5, i), 1.0);
        if (px.y == 1) return float4(bitOf(s.curL, i), bitOf(s.curB, i), bitOf(s.curW, i), 1.0);
        return float4(bitOf(s.curH, i), i == 0 ? 1.0 : 0.0, 0.0, 1.0);
    }

    // STAGE 2: draw the bridge. Cheap early out: while kitty reports the
    // cursor, pixels away from its row can't be part of the bridge.
    float2 uv = t.pos;
    // Debug squares, top-left: 1 state valid (green/red), 2 key held (blue),
    // 3 kitty trail animating (grey..white), 4 cursor reported live (yellow).
    {
        float2 p2 = uv * vp;
        if (vp.y - p2.y < 22.0 && p2.x < 96.0) {
            int cell = int(p2.x / 24.0);
            if (cell == 0) return readState(t, vp).valid ? float4(0.1, 0.8, 0.3, 1.0) : float4(0.9, 0.15, 0.1, 1.0);
            if (cell == 1) return ((d.timestamp - d.cursor_trail_change_time) < HOLD_GAP) ? float4(0.2, 0.4, 1.0, 1.0) : float4(0.1, 0.1, 0.15, 1.0);
            if (cell == 2) return float4(float3(0.2 + 0.8 * d.cursor_trail_state), 1.0);
            return live ? float4(0.95, 0.85, 0.2, 1.0) : float4(0.1, 0.1, 0.1, 1.0);
        }
    }
    if (live && abs(uv.y - (e.w + e.z) * 0.5) > (e.z - e.w)) return color;
    State s = readState(t, vp);
    if (live) { s.curL = e.x; s.curB = e.w; s.curW = e.y - e.x; s.curH = e.z - e.w; }
    float w = s.curW, h = s.curH;
    if (!s.valid || w <= 0.0 || abs(s.tailB - s.curB) > h * 0.5) return color;
    float L = min(s.tailL, s.curL), R = max(s.tailL + w, s.curL + w);
    float span = R - L;
    if (span <= w * 1.02 || uv.x < L || uv.x > R) return color;
    // The real cursor draws itself; leave its cell alone.
    if (uv.x >= s.curL && uv.x <= s.curL + w && uv.y >= s.curB && uv.y <= s.curB + h) return color;

    float along = (uv.x - L) / span;
    float stretch = saturate((span - w) / (w * 8.0));
    float thick = 1.0 - PINCH * stretch * 4.0 * along * (1.0 - along);
    float halfH = h * 0.5 * thick;
    float edge = saturate((halfH - abs(uv.y - (s.curB + h * 0.5))) * vp.y + 0.5);
    if (edge <= 0.0) return color;
    // Fade toward the tail so the stretch reads as liquid pulling away.
    float nearCursor = s.tailL < s.curL ? along : 1.0 - along;
    float op = OPACITY * edge * lerp(0.55, 1.0, nearCursor);
    return float4(lerp(color.rgb, d.cursor_color.rgb, op), color.a);
}
