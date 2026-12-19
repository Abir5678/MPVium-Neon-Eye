//!HOOK MAIN
//!BIND HOOKED
//!DESC Neon Eye passthrough

vec4 hook() {
    return HOOKED_tex(HOOKED_pos);
}
