shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;
uniform float light_threshold : hint_range(0.0, 1.0) = 0.7;

void fragment() {
    vec4 tex_color = texture(screen_texture, SCREEN_UV);
    float brightness = dot(tex_color.rgb, vec3(0.299, 0.587, 0.114));

    if (brightness > light_threshold) {
        COLOR = tex_color;
    } else {
        COLOR = vec4(0.0);
    }
}
