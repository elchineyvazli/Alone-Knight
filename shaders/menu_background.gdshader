shader_type canvas_item;

uniform vec4 tint : source_color =
	vec4(0.88, 0.91, 0.94, 1.0);
uniform float vignette = 0.72;

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	float distance_from_center = distance(
		UV,
		vec2(0.5)
	);
	float edge = smoothstep(
		0.30,
		0.78,
		distance_from_center
	);
	color.rgb *= tint.rgb;
	color.rgb *= mix(
		1.0,
		0.38,
		edge * vignette
	);
	COLOR = color;
}