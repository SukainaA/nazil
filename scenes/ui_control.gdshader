shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

uniform float desaturation : hint_range(0.0, 1.0) = 0.3;
uniform vec4 tint_color : source_color = vec4(1.0, 0.7, 0.4, 1.0);
uniform float tint_strength : hint_range(0.0, 1.0) = 0.2;

void fragment() {
    vec4 screen_color = texture(SCREEN_TEXTURE, SCREEN_UV);

    float gray = dot(screen_color.rgb, vec3(0.299, 0.587, 0.114));
    vec3 desat = mix(screen_color.rgb, vec3(gray), desaturation);

    vec3 final_color = mix(desat, desat * tint_color.rgb, tint_strength);

    COLOR = vec4(final_color, screen_color.a);
}