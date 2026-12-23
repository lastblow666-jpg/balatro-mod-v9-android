#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
	#define MY_HIGHP_OR_MEDIUMP highp
#else
	#define MY_HIGHP_OR_MEDIUMP mediump
#endif
extern MY_HIGHP_OR_MEDIUMP vec2 enh_anim;
extern MY_HIGHP_OR_MEDIUMP number dissolve;
extern MY_HIGHP_OR_MEDIUMP number time;
extern MY_HIGHP_OR_MEDIUMP vec4 texture_details;
extern MY_HIGHP_OR_MEDIUMP vec2 image_details;
extern bool shadow;
extern MY_HIGHP_OR_MEDIUMP vec4 burn_colour_1;
extern MY_HIGHP_OR_MEDIUMP vec4 burn_colour_2;

MY_HIGHP_OR_MEDIUMP float hash21(MY_HIGHP_OR_MEDIUMP vec2 p)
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
    MY_HIGHP_OR_MEDIUMP vec4 tex= Texel(texture, texture_coords);
    MY_HIGHP_OR_MEDIUMP vec2 uv= (((texture_coords)*(image_details)) - texture_details.xy*texture_details.ba)/texture_details.ba;

    if (shadow || tex.a < 0.05) {
        return dissolve_mask(tex * colour, texture_coords, uv);
    }

    // 12 COMPLETELY SEPARATE, SUBTLE, BALATRO PIXEL-ART ANIMATION MODES (0..11)!
    MY_HIGHP_OR_MEDIUMP float style= floor(enh_anim.x + 0.2);
    MY_HIGHP_OR_MEDIUMP float tilt= fract(enh_anim.x + 0.2) - 0.2;
    MY_HIGHP_OR_MEDIUMP float t= enh_anim.y + fract(time * 0.0073) * 6.2831;

    // Native 71x95 pixel-grid coordinates
    MY_HIGHP_OR_MEDIUMP vec2 px= floor(uv * vec2(71.0, 95.0));
    MY_HIGHP_OR_MEDIUMP vec2 puv= px / vec2(71.0, 95.0);
    MY_HIGHP_OR_MEDIUMP float edge_d= min(min(uv.x, 1.0 - uv.x), min(uv.y, 1.0 - uv.y));
    MY_HIGHP_OR_MEDIUMP float on_rim= 1.0 - smoothstep(0.03, 0.14, edge_d);

    if (style < 0.5) {
        // 0: Crisp thin diagonal metallic glint (subtle classic Gold/Diamond sweep every ~2.8s)
        MY_HIGHP_OR_MEDIUMP float diag= puv.x * 0.85 + puv.y * 0.65 - mod(t * 0.65, 2.2) + 0.4 + tilt * 0.4;
        MY_HIGHP_OR_MEDIUMP float line= (1.0 - smoothstep(0.0, 0.055, abs(diag))) + 0.5 * (1.0 - smoothstep(0.0, 0.025, abs(diag - 0.10)));
        tex.rgb += vec3(0.24, 0.25, 0.26) * line;

    } else if (style < 1.5) {
        // 1: Warm slow ember breathing on glowing orange/red cracks + sparse rising 1px sparks
        MY_HIGHP_OR_MEDIUMP float hot= smoothstep(0.18, 0.65, tex.r - tex.b);
        MY_HIGHP_OR_MEDIUMP float glow= 0.5 + 0.5 * sin(t * 2.2 + puv.y * 4.0);
        MY_HIGHP_OR_MEDIUMP vec2 spark_g= vec2(px.x, floor(px.y + t * 14.0));
        MY_HIGHP_OR_MEDIUMP float sp= step(0.992, hash21(spark_g)) * step(0.35, puv.y);
        tex.rgb += vec3(0.26, 0.10, 0.02) * hot * glow + vec3(0.55, 0.30, 0.06) * sp;

    } else if (style < 2.5) {
        // 2: Sparse pinpoint 1px twinkling stars (crisp nocturnal twinkle, zero washout)
        MY_HIGHP_OR_MEDIUMP vec2 sc= floor(px * 0.5);
        MY_HIGHP_OR_MEDIUMP float s= hash21(sc + vec2(5.1, 2.7));
        MY_HIGHP_OR_MEDIUMP float tw= pow(max(0.0001, sin(t * (2.0 + s * 3.0) + s * 31.0)), 18.0);
        MY_HIGHP_OR_MEDIUMP float star= step(0.94, s) * tw;
        tex.rgb += vec3(0.45, 0.52, 0.68) * star;

    } else if (style < 3.5) {
        // 3: Delicate iridescent pearl sheen ONLY along the outer beveled border
        MY_HIGHP_OR_MEDIUMP float ph= (puv.x * 4.5 + puv.y * 3.5) - t * 1.4 + tilt * 3.0;
        MY_HIGHP_OR_MEDIUMP vec3 irid= vec3(0.5 + 0.5 * sin(ph), 0.5 + 0.5 * sin(ph + 2.09), 0.5 + 0.5 * sin(ph + 4.18));
        tex.rgb = mix(tex.rgb, tex.rgb * 0.72 + irid * 0.45, on_rim * 0.55);

    } else if (style < 4.5) {
        // 4: Crisp arcade pixel runner chasing cleanly around the card frame!
        MY_HIGHP_OR_MEDIUMP float perim= (puv.y < 0.12) ? puv.x :
                      (puv.x > 0.88) ? (1.0 + puv.y) :
                      (puv.y > 0.88) ? (3.0 - puv.x) : (4.0 - puv.y);
        MY_HIGHP_OR_MEDIUMP float head= mod(t * 1.5, 4.0);
        MY_HIGHP_OR_MEDIUMP float d= min(abs(perim - head), 4.0 - abs(perim - head));
        MY_HIGHP_OR_MEDIUMP float runner= (1.0 - smoothstep(0.0, 0.32, d)) * step(edge_d, 0.09);
        tex.rgb += vec3(0.35, 0.65, 0.80) * runner;

    } else if (style < 5.5) {
        // 5: Subtle vertical falling pixel droplets (Chrono/Sapphire sand-rain)
        MY_HIGHP_OR_MEDIUMP float col_s= hash21(vec2(floor(px.x / 3.0), 1.3));
        MY_HIGHP_OR_MEDIUMP float drop_y= mod(puv.y - t * (0.28 + col_s * 0.22) + col_s, 1.0);
        MY_HIGHP_OR_MEDIUMP float drop= (1.0 - smoothstep(0.0, 0.06, drop_y)) * step(0.75, col_s) * step(0.4, on_rim + 0.45);
        tex.rgb += vec3(0.20, 0.34, 0.38) * drop;

    } else if (style < 6.5) {
        // 6: Crystalline frost corner sparkle (glints gently in the 4 frosty corners only)
        MY_HIGHP_OR_MEDIUMP vec2 cdist= min(puv, 1.0 - puv);
        MY_HIGHP_OR_MEDIUMP float corner= 1.0 - smoothstep(0.08, 0.28, length(cdist));
        MY_HIGHP_OR_MEDIUMP float glint= pow(max(0.0001, sin(t * 2.8 + px.x * 0.45 + px.y * 0.35)), 12.0);
        tex.rgb += vec3(0.32, 0.48, 0.58) * corner * glint;

    } else if (style < 7.5) {
        // 7: Crisp horizontal arcade scanline bar sweeping slowly downward
        MY_HIGHP_OR_MEDIUMP float bar_y= mod(t * 0.38, 1.4) - 0.2;
        MY_HIGHP_OR_MEDIUMP float bar= 1.0 - smoothstep(0.0, 0.045, abs(puv.y - bar_y));
        MY_HIGHP_OR_MEDIUMP float scan= 0.96 + 0.04 * mod(px.y, 2.0);
        tex.rgb = tex.rgb * scan + vec3(0.18, 0.28, 0.38) * bar;

    } else if (style < 8.5) {
        // 8: Slow expanding circular arcane ripple radiating softly from card center
        MY_HIGHP_OR_MEDIUMP float r= length((puv - vec2(0.5)) * vec2(0.75, 1.0));
        MY_HIGHP_OR_MEDIUMP float ring= 1.0 - smoothstep(0.0, 0.04, abs(r - mod(t * 0.28, 0.72)));
        tex.rgb += vec3(0.24, 0.16, 0.36) * ring * 0.8;

    } else if (style < 9.5) {
        // 9: Subtle alternating pixel-diamond twinkle along borders (Emerald/Jade)
        MY_HIGHP_OR_MEDIUMP float chk= mod(floor(px.x / 3.0) + floor(px.y / 3.0), 2.0);
        MY_HIGHP_OR_MEDIUMP float pulse= 0.5 + 0.5 * sin(t * 2.4 + chk * 3.14159);
        tex.rgb += vec3(0.10, 0.22, 0.14) * on_rim * pulse;

    } else if (style < 10.5) {
        // 10: Slow warm golden sunbeam sweeping smoothly across card
        MY_HIGHP_OR_MEDIUMP float beam= sin((puv.x * 2.4 - puv.y * 1.4) - t * 1.1 + tilt * 2.0);
        MY_HIGHP_OR_MEDIUMP float warm= pow(max(0.0001, beam), 6.0);
        tex.rgb += vec3(0.24, 0.18, 0.05) * warm;

    } else {
        // 11: Crisp subtle 1px dual-tone chromatic edge aura (Crimson/Shadow vibe)
        MY_HIGHP_OR_MEDIUMP float wave= sin(puv.y * 12.0 - t * 3.0);
        MY_HIGHP_OR_MEDIUMP vec3 rim_c= wave > 0.0 ? vec3(0.32, 0.06, 0.14) : vec3(0.14, 0.08, 0.32);
        tex.rgb += rim_c * on_rim * 0.75;
    }

    tex.rgb = clamp(tex.rgb, 0.0, 1.0);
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

    return transform_projection * vertex_position + vec4(0.0,0.0,0.0,scale);
}
#endif
