#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
	#define MY_HIGHP_OR_MEDIUMP highp
#else
	#define MY_HIGHP_OR_MEDIUMP mediump
#endif
extern MY_HIGHP_OR_MEDIUMP vec2 glitch;
extern MY_HIGHP_OR_MEDIUMP number dissolve;
extern MY_HIGHP_OR_MEDIUMP number time;
extern MY_HIGHP_OR_MEDIUMP vec4 texture_details;
extern MY_HIGHP_OR_MEDIUMP vec2 image_details;
extern bool shadow;
extern MY_HIGHP_OR_MEDIUMP vec4 burn_colour_1;
extern MY_HIGHP_OR_MEDIUMP vec4 burn_colour_2;

MY_HIGHP_OR_MEDIUMP float hash12(MY_HIGHP_OR_MEDIUMP vec2 p)
{
    MY_HIGHP_OR_MEDIUMP vec3 p3= fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

MY_HIGHP_OR_MEDIUMP vec4 dissolve_mask(MY_HIGHP_OR_MEDIUMP vec4 tex, MY_HIGHP_OR_MEDIUMP vec2 texture_coords, MY_HIGHP_OR_MEDIUMP vec2 uv)
{
    if (dissolve < 0.001) {
        return vec4(shadow ? vec3(0.,0.,0.) : tex.xyz, shadow ? tex.a*0.3: tex.a);
    }

    MY_HIGHP_OR_MEDIUMP float adjusted_dissolve= (dissolve*dissolve*(3.-2.*dissolve))*1.02 - 0.01;

	MY_HIGHP_OR_MEDIUMP float t= time * 10.0 + 2003.;
	MY_HIGHP_OR_MEDIUMP vec2 floored_uv= (floor((uv*texture_details.ba)))/max(texture_details.b, texture_details.a);
    MY_HIGHP_OR_MEDIUMP vec2 uv_scaled_centered= (floored_uv - 0.5) * 2.3 * max(texture_details.b, texture_details.a);
	
	MY_HIGHP_OR_MEDIUMP vec2 field_part1= uv_scaled_centered + 50.*vec2(sin(-t / 143.6340), cos(-t / 99.4324));
	MY_HIGHP_OR_MEDIUMP vec2 field_part2= uv_scaled_centered + 50.*vec2(cos( t / 53.1532),  cos( t / 61.4532));
	MY_HIGHP_OR_MEDIUMP vec2 field_part3= uv_scaled_centered + 50.*vec2(sin(-t / 87.53218), sin(-t / 49.0000));

    MY_HIGHP_OR_MEDIUMP float field= (1.+ (
        cos(length(field_part1) / 19.483) + sin(length(field_part2) / 33.155) * cos(field_part2.y / 15.73) +
        cos(length(field_part3) / 27.193) * sin(field_part3.x / 21.92) ))/2.;
    MY_HIGHP_OR_MEDIUMP vec2 borders= vec2(0.2, 0.8);

    MY_HIGHP_OR_MEDIUMP float res= (.5 + .5* cos( (adjusted_dissolve) / 82.612 + ( field + -.5 ) *3.14))
    - (floored_uv.x > borders.y ? (floored_uv.x - borders.y)*(5. + 5.*dissolve) : 0.)*(dissolve)
    - (floored_uv.y > borders.y ? (floored_uv.y - borders.y)*(5. + 5.*dissolve) : 0.)*(dissolve)
    - (floored_uv.x < borders.x ? (borders.x - floored_uv.x)*(5. + 5.*dissolve) : 0.)*(dissolve)
    - (floored_uv.y < borders.x ? (borders.x - floored_uv.y)*(5. + 5.*dissolve) : 0.)*(dissolve);

    if (tex.a > 0.01 && burn_colour_1.a > 0.01 && !shadow && res < adjusted_dissolve + 0.8*(0.5-abs(adjusted_dissolve-0.5)) && res > adjusted_dissolve) {
        if (!shadow && res < adjusted_dissolve + 0.5*(0.5-abs(adjusted_dissolve-0.5)) && res > adjusted_dissolve) {
            tex.rgba = burn_colour_1.rgba;
        } else if (burn_colour_2.a > 0.01) {
            tex.rgba = burn_colour_2.rgba;
        }
    }

    return vec4(shadow ? vec3(0.,0.,0.) : tex.xyz, res > adjusted_dissolve ? (shadow ? tex.a*0.3: tex.a) : .0);
}

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords )
{
    MY_HIGHP_OR_MEDIUMP vec2 uv= (((texture_coords)*(image_details)) - texture_details.xy*texture_details.ba)/texture_details.ba;

    if (shadow) {
        MY_HIGHP_OR_MEDIUMP vec4 stex= Texel(texture, texture_coords);
        return dissolve_mask(stex * colour, texture_coords, uv);
    }

    // Live wall-clock time from glitch.y with per-card phase offset from time
    MY_HIGHP_OR_MEDIUMP float t= glitch.y + fract(time * 0.0137) * 7.0;

    // Intermittent glitch burst schedule:
    //  - Major pixel-glitch burst (~0.36s every 2.5s)
    //  - Quick micro-glitch twitch (~0.11s mid-cycle)
    MY_HIGHP_OR_MEDIUMP float cycle= mod(t, 2.5);
    MY_HIGHP_OR_MEDIUMP float major_burst= step(2.14, cycle);
    MY_HIGHP_OR_MEDIUMP float micro_burst= step(1.02, cycle) * (1.0 - step(1.13, cycle));
    MY_HIGHP_OR_MEDIUMP float burst= max(major_burst, micro_burst * 0.72);

    // Quantized glitch clock (~18 fps steps so pixel corruption snaps crisply)
    MY_HIGHP_OR_MEDIUMP float qt= floor(t * 18.0);
    MY_HIGHP_OR_MEDIUMP float slow_qt= floor(t * 6.0);

    // Atlas bounds of this single sprite cell (prevent bleeding into neighboring Joker sprites!)
    MY_HIGHP_OR_MEDIUMP vec2 cell_min= (texture_details.xy * texture_details.ba + vec2(0.5)) / image_details;
    MY_HIGHP_OR_MEDIUMP vec2 cell_max= ((texture_details.xy + vec2(1.0)) * texture_details.ba - vec2(0.5)) / image_details;
    MY_HIGHP_OR_MEDIUMP vec2 px_step= 1.0 / image_details;

    // 1. Horizontal scanline slice tearing (aligned to 71x95 pixel art rows)
    MY_HIGHP_OR_MEDIUMP float band= floor(uv.y * 19.0);
    MY_HIGHP_OR_MEDIUMP float band_rnd= hash12(vec2(band, qt));
    MY_HIGHP_OR_MEDIUMP float slice_shift_px= 0.0;
    if (burst > 0.01 && band_rnd > 0.56) {
        MY_HIGHP_OR_MEDIUMP float dir= (hash12(vec2(band + 17.0, qt)) - 0.5) * 2.0;
        slice_shift_px = floor(dir * (2.5 + 4.5 * burst));
    }

    // 2. Small pixel-block scatter displacement ("pts pixels")
    MY_HIGHP_OR_MEDIUMP vec2 pblock= floor(uv * vec2(18.0, 24.0));
    MY_HIGHP_OR_MEDIUMP float block_rnd= hash12(pblock + vec2(qt * 0.37, qt * 1.13));
    MY_HIGHP_OR_MEDIUMP float block_shift_px= 0.0;
    if (burst > 0.01 && block_rnd > 0.87) {
        block_shift_px = floor((hash12(pblock + vec2(9.1, qt)) - 0.5) * 8.0);
    }

    MY_HIGHP_OR_MEDIUMP float total_shift_x= (slice_shift_px + block_shift_px) * (texture_details.b / 71.0) * px_step.x;
    MY_HIGHP_OR_MEDIUMP vec2 shifted_tc= clamp(texture_coords + vec2(total_shift_x, 0.0), cell_min, cell_max);

    MY_HIGHP_OR_MEDIUMP vec4 base_tex= Texel(texture, shifted_tc);

    // 3. Chromatic RGB split during bursts (plus subtle tilt-driven aberration)
    MY_HIGHP_OR_MEDIUMP float chroma_px= (burst > 0.01 ? (1.2 + 2.2 * burst) : (0.35 * abs(sin(glitch.x * 2.0))));
    MY_HIGHP_OR_MEDIUMP float chroma_dx= chroma_px * (texture_details.b / 71.0) * px_step.x;
    MY_HIGHP_OR_MEDIUMP vec4 r_sample= Texel(texture, clamp(shifted_tc + vec2(chroma_dx, 0.0), cell_min, cell_max));
    MY_HIGHP_OR_MEDIUMP vec4 b_sample= Texel(texture, clamp(shifted_tc - vec2(chroma_dx, 0.0), cell_min, cell_max));

    MY_HIGHP_OR_MEDIUMP vec4 tex= base_tex;
    if (base_tex.a > 0.05) {
        tex.r = mix(base_tex.r, r_sample.r, burst > 0.01 ? 0.85 : 0.28);
        tex.b = mix(base_tex.b, b_sample.b, burst > 0.01 ? 0.85 : 0.28);
    } else if (burst > 0.01 && (r_sample.a > 0.4 || b_sample.a > 0.4)) {
        // Ghost RGB fringe outside card silhouette during heavy glitch bursts
        tex = vec4(r_sample.a * 1.0, 0.05, b_sample.a * 1.0, max(r_sample.a, b_sample.a) * 0.55);
    }

    // 4. Corrupted dead/neon pixel blocks ("pts pixels" glitching intermittently!)
    if (tex.a > 0.1) {
        // Coarse 3x3 pixel glitch patches during bursts
        MY_HIGHP_OR_MEDIUMP vec2 coarse_cell= floor(uv * vec2(23.0, 31.0));
        MY_HIGHP_OR_MEDIUMP float c_rnd= hash12(coarse_cell + vec2(qt * 1.7, qt * 0.41));

        // Fine 2x2 occasional lonely glitched pixels even between bursts!
        MY_HIGHP_OR_MEDIUMP vec2 fine_cell= floor(uv * vec2(35.0, 47.0));
        MY_HIGHP_OR_MEDIUMP float f_rnd= hash12(fine_cell + vec2(slow_qt * 2.3, slow_qt * 0.77));

        if (burst > 0.01 && c_rnd > 0.90) {
            MY_HIGHP_OR_MEDIUMP float pick= hash12(coarse_cell + vec2(qt, 42.0));
            if (pick < 0.34) {
                tex.rgb = vec3(1.0, 0.08, 0.42); // Neon Glitch Magenta
            } else if (pick < 0.68) {
                tex.rgb = vec3(0.0, 0.95, 1.0);  // Electric Cyan
            } else if (pick < 0.86) {
                tex.rgb = vec3(1.0) - tex.rgb;   // Inverted VRAM block
            } else {
                tex.rgb = vec3(0.05, 0.02, 0.09); // Dead void pixel
            }
        } else if (f_rnd > 0.992) {
            // Subtle intermittent stray glitch pixels when idle
            MY_HIGHP_OR_MEDIUMP float fpick= hash12(fine_cell + vec2(slow_qt, 11.0));
            tex.rgb = fpick > 0.5 ? vec3(0.0, 0.88, 1.0) : vec3(1.0, 0.08, 0.42);
        }

        // Crisp subtle digital scanline sheen on colored areas while keeping white card base clean
        MY_HIGHP_OR_MEDIUMP float is_white= step(0.92, min(tex.r, min(tex.g, tex.b)));
        MY_HIGHP_OR_MEDIUMP float scan= mix(0.96 + 0.04 * sin(uv.y * 95.0 * 3.14159), 1.0, is_white);
        MY_HIGHP_OR_MEDIUMP float sheen= pow(max(0.0001, sin((uv.x * 2.4 + uv.y * 1.6) + glitch.x * 3.2)), 6.0);
        tex.rgb = tex.rgb * scan + vec3(0.14, 0.02, 0.18) * sheen * (0.35 * (1.0 - is_white * 0.7));
    }

    return dissolve_mask(tex * colour, texture_coords, uv);
}

extern MY_HIGHP_OR_MEDIUMP vec2 mouse_screen_pos;
extern MY_HIGHP_OR_MEDIUMP float hovering;
extern MY_HIGHP_OR_MEDIUMP float screen_scale;

#ifdef VERTEX
vec4 position( mat4 transform_projection, vec4 vertex_position )
{
    if (hovering <= 0.){
        return transform_projection * vertex_position;
    }
    MY_HIGHP_OR_MEDIUMP float mid_dist= length(vertex_position.xy - 0.5*love_ScreenSize.xy)/length(love_ScreenSize.xy);
    MY_HIGHP_OR_MEDIUMP vec2 mouse_offset= (vertex_position.xy - mouse_screen_pos.xy)/screen_scale;
    MY_HIGHP_OR_MEDIUMP float scale= 0.2*(-0.03 - 0.3*max(0., 0.3-mid_dist))
                *hovering*(length(mouse_offset)*length(mouse_offset))/(2. -mid_dist);

    return transform_projection * vertex_position + vec4(0.0, 0.0, 0.0, scale);
}
#endif
