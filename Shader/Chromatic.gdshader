shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear;
uniform float aberration_intensity : hint_range(0.0, 5.0) = 1.0;
uniform float aberration_offset : hint_range(0.0, 0.01) = 0.002;
uniform float noise_intensity : hint_range(0.0, 1.0) = 0.1;
uniform float scanline_intensity : hint_range(0.0, 1.0) = 0.01;

void fragment() {
    vec2 uv = SCREEN_UV;
    
	//chromatic
    float r = texture(screen_texture, uv + vec2(aberration_offset, 0.0) * aberration_intensity).r;
    float g = texture(screen_texture, uv).g;
    float b = texture(screen_texture, uv - vec2(aberration_offset, 0.0) * aberration_intensity).b;
    vec3 color = vec3(r, g, b);

	//noise
    float noise = fract(sin(dot(uv * TIME * 1000.0, vec2(12.9898, 78.233))) * 43758.5453);
    color += (noise - 0.5) * noise_intensity;
	
	//scanline
    float scanline = sin(uv.y * 800.0) * scanline_intensity;
    color -= scanline;

    vec4 finalColor = vec4(color, 1.0);

    COLOR = finalColor;
}
