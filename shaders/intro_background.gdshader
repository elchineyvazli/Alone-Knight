shader_type canvas_item;

uniform float grain_strength : hint_range(0.0, 0.05) = 0.012;


float random_value(vec2 position) {
	return fract(
		sin(
			dot(
				position,
				vec2(127.1, 311.7)
			)
		)
		* 43758.5453123
	);
}


void fragment() {
	vec2 centered = UV - vec2(0.5);
	centered.x *= 1.7777778;

	float distance_from_center = length(centered);

	float center_glow = 1.0 - smoothstep(
		0.05,
		0.66,
		distance_from_center
	);

	vec2 pixel_position = floor(
		UV * vec2(640.0, 360.0)
	);

	vec2 animated_offset = vec2(
		TIME * 5.0,
		TIME * 2.8
	);

	float grain = random_value(
		pixel_position + animated_offset
	);

	float scan_line = (
		sin(UV.y * 720.0)
		* 0.5
		+ 0.5
	);

	vec3 final_color = vec3(
		0.003,
		0.005,
		0.008
	);

	final_color += (
		center_glow
		* vec3(0.012, 0.018, 0.023)
	);

	final_color += (
		grain - 0.5
	) * grain_strength;

	final_color -= scan_line * 0.0035;

	COLOR = vec4(
		max(final_color, vec3(0.0)),
		1.0
	);
}