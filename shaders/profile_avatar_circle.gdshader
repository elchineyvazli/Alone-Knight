shader_type canvas_item;

void fragment() {
	vec2 centered = UV - vec2(0.5);
	float distance_value = length(centered);
	float edge_width = max(fwidth(distance_value), 0.001);
	float mask = 1.0 - smoothstep(
		0.47 - edge_width,
		0.47 + edge_width,
		distance_value
	);
	vec4 image = texture(TEXTURE, UV);
	COLOR = vec4(image.rgb, image.a * mask);
}
