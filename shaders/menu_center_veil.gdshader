shader_type canvas_item;

uniform vec2 center = vec2(0.56, 0.54);
uniform float inner_radius = 0.10;
uniform float outer_radius = 0.36;
uniform float opacity = 0.84;


void fragment() {
	vec2 corrected = UV - center;
	corrected.x *= 1.7777778;

	float distance_value = length(
		corrected
	);

	float mask = 1.0 - smoothstep(
		inner_radius,
		outer_radius,
		distance_value
	);

	float lower_fade = smoothstep(
		0.08,
		0.84,
		UV.y
	);

	COLOR = vec4(
		0.006,
		0.010,
		0.014,
		mask * opacity * lower_fade
	);
}