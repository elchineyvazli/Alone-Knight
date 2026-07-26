shader_type canvas_item;

uniform float sweep = -0.30;
uniform float intensity : hint_range(0.0, 1.0) = 0.0;

uniform vec4 base_color : source_color =
	vec4(0.58, 0.66, 0.70, 1.0);

uniform vec4 upper_color : source_color =
	vec4(0.82, 0.86, 0.88, 1.0);

uniform vec4 shine_color : source_color =
	vec4(1.0, 0.84, 0.46, 1.0);


void fragment() {
	vec4 source = texture(TEXTURE, UV);
	float mask = source.a;

	float vertical_mix = smoothstep(
		0.08,
		0.92,
		1.0 - UV.y
	);

	vec3 metal = mix(
		base_color.rgb,
		upper_color.rgb,
		vertical_mix
	);

	float distance_to_sweep = abs(UV.x - sweep);

	float narrow_band = 1.0 - smoothstep(
		0.0,
		0.055,
		distance_to_sweep
	);

	float wide_band = 1.0 - smoothstep(
		0.02,
		0.15,
		distance_to_sweep
	);

	float brightness = (
		narrow_band * 0.90
		+ wide_band * 0.22
	) * intensity;

	vec3 final_color = mix(
		metal,
		shine_color.rgb,
		clamp(brightness, 0.0, 1.0)
	);

	float micro_flicker = (
		0.985
		+ 0.015
		* sin(TIME * 18.0 + UV.x * 42.0)
	);

	COLOR = vec4(
		final_color * micro_flicker,
		mask
	);
}