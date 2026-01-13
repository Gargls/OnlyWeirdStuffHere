shader_type canvas_item;

uniform bool is_flickering = false;
uniform float flicker_speed = 20.0; // how fast it flickers

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);

	if (is_flickering) {
		// Flicker using sine wave, result oscillates between 0.0 and 1.0
		float alpha = step(0.5, sin(TIME * flicker_speed));
		tex_color.a *= alpha;
	}

	COLOR = tex_color;
}
