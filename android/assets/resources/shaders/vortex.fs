#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
    #define MY_HIGHP_OR_MEDIUMP highp
#else
    #define MY_HIGHP_OR_MEDIUMP mediump
#endif

extern MY_HIGHP_OR_MEDIUMP float vortex_amt;

#ifdef VERTEX
vec4 position( mat4 transform_projection, vec4 vertex_position )
{
    MY_HIGHP_OR_MEDIUMP float diag = max(1.0, length(love_ScreenSize.xy));
    MY_HIGHP_OR_MEDIUMP vec2 uv = (vertex_position.xy - 0.5 * love_ScreenSize.xy) / diag;

    MY_HIGHP_OR_MEDIUMP float effectRadius = max(0.01, 1.6 - 0.05 * vortex_amt);
    MY_HIGHP_OR_MEDIUMP float effectAngle = 0.5 + 0.15 * vortex_amt;

    MY_HIGHP_OR_MEDIUMP float aspect = love_ScreenSize.x / max(1.0, love_ScreenSize.y);
    MY_HIGHP_OR_MEDIUMP float len = length(uv * vec2(aspect, 1.0));
    MY_HIGHP_OR_MEDIUMP float radius = length(uv);
    MY_HIGHP_OR_MEDIUMP float base_ang = (radius > 0.0001) ? atan(uv.y, uv.x) : 0.0;
    MY_HIGHP_OR_MEDIUMP float falloff = 1.0 - smoothstep(0.0, effectRadius, len);
    MY_HIGHP_OR_MEDIUMP float angle = base_ang + effectAngle * falloff;

    MY_HIGHP_OR_MEDIUMP vec2 center = 0.5 * love_ScreenSize.xy / diag;

    vertex_position.x = (radius * cos(angle) + center.x) * diag;
    vertex_position.y = (radius * sin(angle) + center.y) * diag;
    return transform_projection * vertex_position;
}
#endif
