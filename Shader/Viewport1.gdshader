shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;
uniform float darkness_radius : hint_range(0.0, 1.0) = 0.3;
uniform float falloff_smoothness : hint_range(0.01, 5.0) = 1.5;
uniform float contrast : hint_range(0.0, 3.0) = 1.5;
uniform float grayscale_amount : hint_range(0.0, 1.0) = 1.0;
uniform float brightness : hint_range(0.0, 1.0) = 0.1;

void fragment() {
    vec2 uv = SCREEN_UV;
    vec2 center = vec2(0.5, 0.7);
    float dist = distance(uv, center);
    float factor = clamp(1.0 - pow(dist / darkness_radius, falloff_smoothness), 0.0, 1.0);

    vec4 color = texture(screen_texture, uv);

    vec3 brightened = color.rgb + vec3(brightness);

    float gray = dot(brightened, vec3(0.299, 0.587, 0.114));
    vec3 grayscale = vec3(gray);
    vec3 mixed = mix(brightened, grayscale, grayscale_amount);
    vec3 contrasted = (mixed - 0.5) * contrast + 0.5;

    vec3 final_color = contrasted * factor;

    COLOR = vec4(final_color, 1.0);
}
