//!HOOK MAIN
//!BIND HOOKED
//!DESC Neon Eye - vivid colour

vec4 hook() {
    vec4 c = HOOKED_tex(HOOKED_pos);
    float luma = dot(c.rgb, vec3(0.2126, 0.7152, 0.0722));
    vec3 col = mix(vec3(luma), c.rgb, 1.25);
    col = (col - 0.5) * 1.08 + 0.5;
    return vec4(clamp(col, 0.0, 1.0), c.a);
}
