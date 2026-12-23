#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
    #define MY_HIGHP_OR_MEDIUMP highp
#else
    #define MY_HIGHP_OR_MEDIUMP mediump
#endif

extern MY_HIGHP_OR_MEDIUMP number time;
extern MY_HIGHP_OR_MEDIUMP number mid_flash;

#define PIXEL_SIZE_FAC 700.0

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords )
{
    MY_HIGHP_OR_MEDIUMP float diag = max(1.0, length(love_ScreenSize.xy));
    MY_HIGHP_OR_MEDIUMP float pixel_size = diag / PIXEL_SIZE_FAC;
    MY_HIGHP_OR_MEDIUMP vec2 uv = (floor(screen_coords.xy * (1.0 / pixel_size)) * pixel_size - 0.5 * love_ScreenSize.xy) / diag;
    MY_HIGHP_OR_MEDIUMP float ulen = length(uv);

    MY_HIGHP_OR_MEDIUMP float mid_white = min(1.0,
        (time > 2.5 ? max(0.0, sqrt(max(0.0, time - 2.5)) - 60.0 * ulen) : 0.0)
        + (time > 11.0 ? max(0.0, (time - 11.0) * (time - 11.0) - 5.0 * ulen) : 0.0));

    return vec4(1.0, 1.0, 1.0, mid_flash * mid_white);
}
