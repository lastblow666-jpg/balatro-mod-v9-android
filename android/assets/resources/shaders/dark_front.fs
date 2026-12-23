#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
    #define MY_HIGHP_OR_MEDIUMP highp
#else
    #define MY_HIGHP_OR_MEDIUMP mediump
#endif
// Balatro Expansion v7 — High-Contrast Front Suit/Rank Shader for Dark/Black Enhancements (dark_front.fs)
// Keeps dark/black Enhancement backgrounds (Obsidian, Ember, Aether, Volcanic, Shadow) rich & dark
// while turning dark Spades/Clubs/ranks gleaming Silver-White (preserving interior face-card line art!)
// and boosting Hearts/Diamonds luminance for effortless readability!

extern MY_HIGHP_OR_MEDIUMP number dissolve;
extern MY_HIGHP_OR_MEDIUMP number time;
extern MY_HIGHP_OR_MEDIUMP vec4 texture_details;
extern MY_HIGHP_OR_MEDIUMP vec2 image_details;
extern bool shadow;
extern MY_HIGHP_OR_MEDIUMP vec4 burn_colour_1;
extern MY_HIGHP_OR_MEDIUMP vec4 burn_colour_2;

MY_HIGHP_OR_MEDIUMP vec4 dissolve_mask(MY_HIGHP_OR_MEDIUMP vec4 tex, MY_HIGHP_OR_MEDIUMP vec2 texture_coords, MY_HIGHP_OR_MEDIUMP vec2 uv)
{
    if (dissolve < 0.001) {
        return vec4(shadow ? vec3(0.,0.,0.) : tex.xyz, shadow ? tex.a*0.3 : tex.a);
    }

    MY_HIGHP_OR_MEDIUMP float adjusted_dissolve = (dissolve*dissolve*(3.-2.*dissolve))*1.02 - 0.01;
    MY_HIGHP_OR_MEDIUMP float t = time * 10.0 + 2003.;
    MY_HIGHP_OR_MEDIUMP vec2 floored_uv = (floor((uv*texture_details.ba)))/max(texture_details.b, texture_details.a);
    MY_HIGHP_OR_MEDIUMP vec2 uv_scaled_centered = (floored_uv - 0.5) * 2.3 * max(texture_details.b, texture_details.a);

    MY_HIGHP_OR_MEDIUMP vec2 field_part1 = uv_scaled_centered + 50.*vec2(sin(-t / 143.6340), cos(-t / 99.4324));
    MY_HIGHP_OR_MEDIUMP vec2 field_part2 = uv_scaled_centered + 50.*vec2(cos( t / 53.1532),  cos( t / 61.4532));
    MY_HIGHP_OR_MEDIUMP vec2 field_part3 = uv_scaled_centered + 50.*vec2(sin(-t / 87.53218), sin(-t / 49.0000));

    MY_HIGHP_OR_MEDIUMP float field = (1.+ (
        cos(length(field_part1) / 19.483) + sin(length(field_part2) / 33.155) * cos(field_part2.y / 15.73) +
        cos(length(field_part3) / 27.193) * sin(field_part3.x / 21.92) ))/2.;
    MY_HIGHP_OR_MEDIUMP vec2 borders = vec2(0.2, 0.8);

    MY_HIGHP_OR_MEDIUMP float res = (.5 + .5* cos( (adjusted_dissolve) / 82.612 + ( field + -.5 ) *3.14))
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

    return vec4(shadow ? vec3(0.,0.,0.) : tex.xyz, res > adjusted_dissolve ? (shadow ? tex.a*0.3 : tex.a) : .0);
}

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords )
{
    MY_HIGHP_OR_MEDIUMP vec4 tex = Texel(texture, texture_coords);
    MY_HIGHP_OR_MEDIUMP vec2 uv = (((texture_coords)*(image_details)) - texture_details.xy*texture_details.ba)/texture_details.ba;

    if (!shadow && tex.a > 0.05) {
        MY_HIGHP_OR_MEDIUMP float cmax = max(tex.r, max(tex.g, tex.b));
        MY_HIGHP_OR_MEDIUMP float cmin = min(tex.r, min(tex.g, tex.b));
        MY_HIGHP_OR_MEDIUMP float sat  = cmax - cmin;
        MY_HIGHP_OR_MEDIUMP float lum  = dot(tex.rgb, vec3(0.299, 0.587, 0.114));

        // Sample 4 immediate 71x95 neighbor pixels inside this atlas cell
        MY_HIGHP_OR_MEDIUMP vec2 cell_min = (texture_details.xy * texture_details.ba + vec2(0.5)) / image_details;
        MY_HIGHP_OR_MEDIUMP vec2 cell_max = ((texture_details.xy + vec2(1.0)) * texture_details.ba - vec2(0.5)) / image_details;
        MY_HIGHP_OR_MEDIUMP vec2 step_uv  = (texture_details.ba / vec2(71.0, 95.0)) / image_details;

        MY_HIGHP_OR_MEDIUMP vec4 nL = Texel(texture, clamp(texture_coords - vec2(step_uv.x, 0.0), cell_min, cell_max));
        MY_HIGHP_OR_MEDIUMP vec4 nR = Texel(texture, clamp(texture_coords + vec2(step_uv.x, 0.0), cell_min, cell_max));
        MY_HIGHP_OR_MEDIUMP vec4 nU = Texel(texture, clamp(texture_coords - vec2(0.0, step_uv.y), cell_min, cell_max));
        MY_HIGHP_OR_MEDIUMP vec4 nD = Texel(texture, clamp(texture_coords + vec2(0.0, step_uv.y), cell_min, cell_max));

        MY_HIGHP_OR_MEDIUMP float min_na = min(min(nL.a, nR.a), min(nU.a, nD.a));
        MY_HIGHP_OR_MEDIUMP float max_nlum = 0.0;
        if (nL.a > 0.5) max_nlum = max(max_nlum, dot(nL.rgb, vec3(0.299, 0.587, 0.114)));
        if (nR.a > 0.5) max_nlum = max(max_nlum, dot(nR.rgb, vec3(0.299, 0.587, 0.114)));
        if (nU.a > 0.5) max_nlum = max(max_nlum, dot(nU.rgb, vec3(0.299, 0.587, 0.114)));
        if (nD.a > 0.5) max_nlum = max(max_nlum, dot(nD.rgb, vec3(0.299, 0.587, 0.114)));

        bool in_index_col = (uv.x < 0.24 || uv.x > 0.76);

        if (cmax < 0.46 && sat < 0.22) {
            // Dark ink (Spades, Clubs, dark ranks, outer portrait frame) -> gleaming Silver-White!
            // Interior face-card details surrounded by white portrait fill stay sharp dark charcoal!
            if (in_index_col || min_na < 0.5 || max_nlum < 0.72) {
                MY_HIGHP_OR_MEDIUMP float v = 0.96 - lum * 0.18;
                tex.rgb = vec3(v * 0.97, v * 0.99, min(1.0, v * 1.03));
            }
        } else if (sat >= 0.22) {
            // Colored ink (Hearts, Diamonds, HC Clubs, Fool accents): vivid luminance lift + crisp edge pop
            tex.rgb = min(vec3(1.0), tex.rgb * 1.16 + vec3(0.07, 0.05, 0.05));
            if (min_na < 0.5 && lum < 0.55) {
                tex.rgb = min(vec3(1.0), tex.rgb + vec3(0.18, 0.14, 0.14));
            }
        }
    }

    if (!shadow && dissolve > 0.01) {
        if (burn_colour_2.a > 0.01) {
            tex.rgb = tex.rgb*(1.-0.6*dissolve) + 0.6*burn_colour_2.rgb*dissolve;
        } else if (burn_colour_1.a > 0.01) {
            tex.rgb = tex.rgb*(1.-0.6*dissolve) + 0.6*burn_colour_1.rgb*dissolve;
        }
    }

    return dissolve_mask(tex * colour, texture_coords, uv);
}

extern MY_HIGHP_OR_MEDIUMP vec2 mouse_screen_pos;
extern MY_HIGHP_OR_MEDIUMP float hovering;
extern MY_HIGHP_OR_MEDIUMP float screen_scale;

#ifdef VERTEX
vec4 position( mat4 transform_projection, vec4 vertex_position )
{
    if (hovering <= 0.) {
        return transform_projection * vertex_position;
    }
    MY_HIGHP_OR_MEDIUMP float mid_dist = length(vertex_position.xy - 0.5*love_ScreenSize.xy)/length(love_ScreenSize.xy);
    MY_HIGHP_OR_MEDIUMP vec2 mouse_offset = (vertex_position.xy - mouse_screen_pos.xy)/screen_scale;
    MY_HIGHP_OR_MEDIUMP float scale = 0.2*(-0.03 - 0.3*max(0., 0.3-mid_dist))
                *hovering*(length(mouse_offset)*length(mouse_offset))/(2. -mid_dist);

    return transform_projection * vertex_position + vec4(0.0, 0.0, 0.0, scale);
}
#endif
