shader_type canvas_item;

render_mode blend_add;
uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;
uniform float max_blur_amount : hint_range(0.0, 10.0) = 10.0;
uniform float blur_range : hint_range(0.0, 0.5) = 0.25;

void fragment() {
    vec2 uv = SCREEN_UV;
    vec2 resolution = vec2(textureSize(screen_texture, 0));

	//blur mid
    float dist = abs(uv.x - 0.5);
    float blur_strength = 0.0;

    if (dist < blur_range) {
        float normalized = 1.0 - (dist / blur_range);
        blur_strength = max_blur_amount * normalized;
    }

    vec4 finalColor = texture(screen_texture, uv);

    if (blur_strength > 0.0) {
        int samples = 8;
        vec4 blur_col = vec4(0.0);
        
        for (int i = -samples; i <= samples; i++) {
            vec2 offset = vec2(float(i) / resolution.x * blur_strength, 0.0);
            blur_col += texture(screen_texture, uv + offset);
        }

        blur_col /= float(2 * samples + 1);
        finalColor = blur_col;
    }
	//brightness reduce
    finalColor.rgb *= 0.5;

    COLOR = finalColor;
}
