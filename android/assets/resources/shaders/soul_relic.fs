#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
    #define MY_HIGHP_OR_MEDIUMP highp
#else
    #define MY_HIGHP_OR_MEDIUMP mediump
#endif
// Balatro Expansion v6 — Sixth Grasp Soul Relic Shader (soul_relic.fs)
// Features:
//   * Pixel-snapped idle spectral shimmer & 1px orbiting arcane rim spark
//   * Distinct mystical hover resonance (arcane facet sweep + glowing border runes)
//   * Multi-band pixel-art spectral soul-burn destruction mask when redeemed!

extern MY_HIGHP_OR_MEDIUMP vec2 soul_relic; // x = real time, y = smooth hover intensity [0..1]
extern MY_HIGHP_OR_MEDIUMP number dissolve;
extern MY_HIGHP_OR_MEDIUMP number time;
extern MY_HIGHP_OR_MEDIUMP vec4 texture_details;
extern MY_HIGHP_OR_MEDIUMP vec2 image_details;
extern bool shadow;
extern MY_HIGHP_OR_MEDIUMP vec4 burn_colour_1;
extern MY_HIGHP_OR_MEDIUMP vec4 burn_colour_2;

MY_HIGHP_OR_MEDIUMP float sr_hash(MY_HIGHP_OR_MEDIUMP vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

MY_HIGHP_OR_MEDIUMP vec4 soul_burn_mask(MY_HIGHP_OR_MEDIUMP vec4 tex, MY_HIGHP_OR_MEDIUMP vec2 uv) {
    if (dissolve < 0.001) {
        return vec4(shadow ? vec3(0., 0., 0.) : tex.xyz, shadow ? tex.a * 0.3 : tex.a);
    }

    MY_HIGHP_OR_MEDIUMP float d = (dissolve * dissolve * (3.0 - 2.0 * dissolve)) * 1.08 - 0.04;
    MY_HIGHP_OR_MEDIUMP vec2 cell = floor(uv * texture_details.ba);
    MY_HIGHP_OR_MEDIUMP vec2 puv = cell / texture_details.ba;
    MY_HIGHP_OR_MEDIUMP float rt = soul_relic.x + fract(time * 0.0013) * 0.05;

    // Pixel-snapped upward-licking flame tongues + crisp pixel cellular noise
    MY_HIGHP_OR_MEDIUMP float col_wave = sin(cell.x * 0.42 + rt * 7.5) * 0.09
                                       + cos(cell.x * 0.85 - rt * 5.2) * 0.06;
    MY_HIGHP_OR_MEDIUMP float px_noise = sr_hash(cell + vec2(0.0, floor(rt * 14.0))) * 0.14;
    MY_HIGHP_OR_MEDIUMP float edge_dist = min(min(puv.x, 1.0 - puv.x), min(puv.y, 1.0 - puv.y));

    // Burn rises smoothly from bottom & edges inward in crisp pixel tongues
    MY_HIGHP_OR_MEDIUMP float burn_field = (1.0 - puv.y) * 0.62 + edge_dist * 0.72 + col_wave + px_noise;

    if (burn_field < d) {
        // Already turned to ash -> vanished!
        return vec4(0.0, 0.0, 0.0, 0.0);
    }

    if (!shadow && tex.a > 0.01) {
        MY_HIGHP_OR_MEDIUMP float band = burn_field - d;
        MY_HIGHP_OR_MEDIUMP vec3 c_fire= (burn_colour_1.a > 0.01) ? burn_colour_1.rgb : vec3(0.24, 0.92, 1.0);
        MY_HIGHP_OR_MEDIUMP vec3 c_ember= (burn_colour_2.a > 0.01) ? burn_colour_2.rgb : vec3(0.68, 0.30, 1.0);
        // 4 crisp pixel-art spectral fire bands along the burn edge!
        if (band < 0.045) {
            // Blinding white-cyan soul fire core
            tex.rgb = vec3(0.88, 1.0, 1.0);
        } else if (band < 0.11) {
            // Vivid spectral cyan fire
            tex.rgb = mix(tex.rgb, c_fire, 0.92);
        } else if (band < 0.18) {
            // Arcane violet-gold ember halo
            MY_HIGHP_OR_MEDIUMP float pick = step(0.5, sr_hash(cell));
            MY_HIGHP_OR_MEDIUMP vec3 ember= mix(c_ember, vec3(1.0, 0.76, 0.22), pick);
            tex.rgb = mix(tex.rgb, ember, 0.82);
        } else if (band < 0.24) {
            // Slight heat char darkening just ahead of the flame
            tex.rgb *= 0.65;
        }
    }

    return vec4(shadow ? vec3(0., 0., 0.) : tex.xyz, shadow ? tex.a * 0.3 : tex.a);
}

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
    MY_HIGHP_OR_MEDIUMP vec4 tex = Texel(texture, texture_coords);
    MY_HIGHP_OR_MEDIUMP vec2 uv = (((texture_coords) * (image_details)) - texture_details.xy * texture_details.ba) / texture_details.ba;

    if (!shadow && tex.a > 0.05) {
        MY_HIGHP_OR_MEDIUMP vec2 cell = floor(uv * texture_details.ba);
        MY_HIGHP_OR_MEDIUMP vec2 puv = cell / texture_details.ba;
        MY_HIGHP_OR_MEDIUMP float rt = soul_relic.x + fract(time * 0.0013) * 0.05;
        MY_HIGHP_OR_MEDIUMP float hov = clamp(soul_relic.y, 0.0, 1.0);

        // 1. Pixel-crisp orbiting rim sparks using each Relic's own dual-tone palette!
        MY_HIGHP_OR_MEDIUMP vec3 c1= (burn_colour_1.a > 0.01) ? burn_colour_1.rgb : vec3(0.32, 0.94, 1.0);
        MY_HIGHP_OR_MEDIUMP vec3 c2= (burn_colour_2.a > 0.01) ? burn_colour_2.rgb : vec3(1.0, 0.84, 0.32);
        MY_HIGHP_OR_MEDIUMP float on_rim = step(puv.x, 0.085) + step(0.915, puv.x) + step(puv.y, 0.065) + step(0.935, puv.y);
        if (on_rim > 0.5) {
            MY_HIGHP_OR_MEDIUMP float perim = atan(puv.y - 0.5, puv.x - 0.5);
            MY_HIGHP_OR_MEDIUMP float orb1 = pow(max(0.0001, 0.5 + 0.5 * cos(perim - rt * (1.8 + hov * 2.2))), 14.0);
            MY_HIGHP_OR_MEDIUMP float orb2 = pow(max(0.0001, 0.5 + 0.5 * cos(perim + 3.14159 - rt * (1.8 + hov * 2.2))), 14.0);
            tex.rgb += c1 * (orb1 * (0.28 + 0.45 * hov));
            tex.rgb += c2 * (orb2 * (0.22 + 0.35 * hov));
        }

        // 2. Subtle idle diagonal specular sheen across 3D beveled chamber facets
        MY_HIGHP_OR_MEDIUMP float sweep = fract(rt * 0.24);
        MY_HIGHP_OR_MEDIUMP float diag = abs((puv.x + puv.y * 0.65) - (sweep * 2.1 - 0.35));
        MY_HIGHP_OR_MEDIUMP float glint = (1.0 - smoothstep(0.0, 0.06, diag)) * (0.10 + 0.14 * hov);
        tex.rgb += mix(c1, vec3(1.0), 0.35) * glint;

        // 3. Unique Hover State: arcane concentric 3D pulse + twinkling 1px pixel stars!
        if (hov > 0.02) {
            MY_HIGHP_OR_MEDIUMP float r_dist = length((puv - vec2(0.5, 0.5)) * vec2(0.75, 1.0));
            MY_HIGHP_OR_MEDIUMP float pulse = 1.0 - smoothstep(0.0, 0.05, abs(fract(r_dist * 3.0 - rt * 1.15) - 0.5));
            tex.rgb += c1 * pulse * 0.22 * hov;

            MY_HIGHP_OR_MEDIUMP float sh = sr_hash(cell);
            if (sh > 0.985) {
                MY_HIGHP_OR_MEDIUMP float tw = pow(max(0.0001, 0.5 + 0.5 * sin(rt * 6.5 + sh * 60.0)), 6.0);
                tex.rgb += mix(c2, vec3(1.0), 0.55) * tw * 0.65 * hov;
            }
        }
    }

    return soul_burn_mask(tex, uv);
}

extern MY_HIGHP_OR_MEDIUMP vec2 mouse_screen_pos;
extern MY_HIGHP_OR_MEDIUMP float hovering;
extern MY_HIGHP_OR_MEDIUMP float screen_scale;

#ifdef VERTEX
vec4 position( mat4 transform_projection, vec4 vertex_position ) {
    if (hovering <= 0.) {
        return transform_projection * vertex_position;
    }
    MY_HIGHP_OR_MEDIUMP float mid_dist = length(vertex_position.xy - 0.5 * love_ScreenSize.xy) / length(love_ScreenSize.xy);
    MY_HIGHP_OR_MEDIUMP vec2 mouse_offset = (vertex_position.xy - mouse_screen_pos.xy) / screen_scale;
    MY_HIGHP_OR_MEDIUMP float scale = 0.22 * (-0.03 - 0.32 * max(0., 0.3 - mid_dist))
                * hovering * (length(mouse_offset) * length(mouse_offset)) / (2. - mid_dist);
    return transform_projection * vertex_position + vec4(0.0, 0.0, 0.0, scale);
}
#endif
