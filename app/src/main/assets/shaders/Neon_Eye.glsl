//!HOOK MAIN
//!BIND HOOKED
//!DESC Neon Eye - vivid colour and soft neon bloom

#define GLOW_STRENGTH 0.42
#define GLOW_THRESHOLD 0.62
#define SATURATION 1.28
#define CONTRAST 1.10

vec3 sample_rgb(vec2 p) {
    return texture(HOOKED, p).rgb;
}

vec4 hook() {
    vec2 uv = HOOKED_pos;
    vec3 base = sample_rgb(uv);

    // Soft bloom from nearby bright pixels.
    vec2 px = HOOKED_pt;
    vec3 glow = vec3(0.0);
    float weights = 0.0;
    for (int y = -2; y <= 2; y++) {
        for (int x = -2; x <= 2; x++) {
            vec2 offset = vec2(float(x), float(y)) * px * 2.0;
            vec3 s = sample_rgb(uv + offset);
            float luma = dot(s, vec3(0.2126, 0.7152, 0.0722));
            float bright = max(luma - GLOW_THRESHOLD, 0.0);
            float w = (x == 0 && y == 0) ? 1.6 : 1.0;
            glow += s * bright * w;
            weights += w;
        }
    }
    glow /= max(weights, 0.001);

    // Boost saturation while keeping skin and neutral areas relatively natural.
    float luma = dot(base, vec3(0.2126, 0.7152, 0.0722));
    vec3 colour = mix(vec3(luma), base, SATURATION);
    colour = (colour - 0.5) * CONTRAST + 0.5;

    // Slight cool neon tint in the bloom; original bright colours remain visible.
    vec3 neonGlow = glow * vec3(0.88, 0.96, 1.22) * GLOW_STRENGTH;
    colour += neonGlow;
    colour = max(colour, vec3(0.0));
    colour = colour / (vec3(1.0) + colour * 0.08);

    return vec4(colour, 1.0);
}
