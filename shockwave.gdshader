shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture;

uniform vec2 center = vec2(0.5, 0.5); // nyní v lokálních UV (0–1)
uniform float force = 0.03;
uniform float size = 0.2;
uniform float thickness = 0.05;

void fragment() {
    // Lokální UV (jen oblast ColorRect)
    vec2 uv = UV;

    float ratio = SCREEN_PIXEL_SIZE.x / SCREEN_PIXEL_SIZE.y;
    vec2 scaledUV = (uv - vec2(0.5, 0.0)) / vec2(ratio, 1.0) + vec2(0.5, 0.0);

    float dist = length(scaledUV - center);

    float mask =
        (1.0 - smoothstep(size - 0.1, size, dist)) *
        smoothstep(size - thickness - 0.1, size - thickness, dist);

    vec2 disp = normalize(scaledUV - center) * force * mask;

    // Převedeme lokální UV na screen UV
    vec2 screen_uv = SCREEN_UV - disp;

    COLOR = texture(SCREEN_TEXTURE, screen_uv);
}
//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
