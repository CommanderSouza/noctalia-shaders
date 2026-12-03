// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Barrulus
// Adapted from the community Accent Runner and Accent Pulse presets.
vec3 border_accent(vec4 native) {
    return umbriel_palette_count > 0
        ? umbriel_palette_at(0.0).rgb : native.rgb / native.a;
}

vec4 border(vec2 uv) {
    vec4 native = umbriel_sample(uv);
    if (native.a <= 0.0) return native;
    vec3 accent = border_accent(native);
    vec2 centered = uv - 0.5;
    float angle = atan(centered.y, centered.x);
    float phase = angle - umbriel_time * 1.8;
    float head = pow(max(cos(phase), 0.0), 110.0);
    float tail = pow(max(cos(phase + 0.18), 0.0), 26.0);
    float flicker = 0.82 + 0.18 * sin(umbriel_time * 27.0 + angle * 11.0);
    float flash = max(head, tail * 0.46 * flicker);
    vec3 spark = mix(accent, vec3(1.0), 0.72);
    return vec4(mix(native.rgb, spark * native.a, flash), native.a);
}
