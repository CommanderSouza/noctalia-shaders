// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Barrulus
// Shake detection adapted from Shake Locator; ring geometry from Cursor Ring.
// Distances are logical pixels, durations are seconds.
const float kMinStep = 3.0;
const float kMinSpeed = 180.0;
const float kMinLeg = 24.0;
const float kMaxTurnGap = 0.32;
const float kTurnDot = -0.4;
const float kFade = 0.60;

float shakeEnvelope() {
    vec4 previous = vec4(0.0);
    vec2 direction = vec2(0.0);
    float leg = 0.0;
    float lastTurnAge = 10.0;
    float strength = 0.0;
    // Two substantial, fast reversals close together are a shake. A single
    // fast sweep, small jitter, and smooth circular travel do not qualify.
    for (int i = 0; i < 64; ++i) {
        if (i < umbriel_pointer_count) {
            vec4 point = umbriel_pointer_path[i];
            if (i > 0) {
                vec2 delta = (point.xy - previous.xy) * umbriel_size;
                float distance = length(delta);
                float dt = max(previous.z - point.z, 0.001);
                if (dt > 0.12) {
                    direction = vec2(0.0);
                    leg = 0.0;
                    lastTurnAge = 10.0;
                }
                if (distance >= kMinStep && distance / dt >= kMinSpeed) {
                    vec2 nextDirection = delta / distance;
                    if (dot(direction, nextDirection) < kTurnDot) {
                        if (leg >= kMinLeg) {
                            if (lastTurnAge - point.z < kMaxTurnGap) {
                                float attack = smoothstep(0.0, 0.045, point.z);
                                float decay = 1.0 - smoothstep(0.10, kFade, point.z);
                                strength = max(strength, attack * decay);
                            }
                            lastTurnAge = point.z;
                        } else {
                            lastTurnAge = 10.0;
                        }
                        leg = 0.0;
                    }
                    leg += distance;
                    direction = nextDirection;
                }
            }
            previous = point;
        }
    }
    return strength;
}

vec4 cursor(vec2 uv) {
    vec4 source = umbriel_sample(uv);
    float distance = length((uv - umbriel_pointer) * umbriel_size);
    float pulse = sin(umbriel_time * 3.0);
    float radius = 42.0 + 8.0 * pulse;
    float aa = 1.0 / max(umbriel_scale, 0.01);
    float offset = abs(distance - radius);
    if (offset >= 0.75 + aa) return source;

    float strength = shakeEnvelope();
    if (strength <= 0.0) return source;

    vec3 accent = umbriel_palette_count > 0
        ? umbriel_palette_at(0.0).rgb : vec3(0.48, 0.64, 1.0);
    float alpha = (1.0 - smoothstep(0.75, 0.75 + aa, offset))
        * (0.7 + 0.3 * pulse) * strength;
    return vec4(accent * alpha, alpha) + source * (1.0 - alpha);
}
