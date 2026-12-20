shader_type spatial;
render_mode unshaded, cull_front;

uniform float width = 0.03;
uniform vec3 color : source_color = vec3(0.0);
uniform bool use_vertex_color_normals = false;

void vertex() {
	vec3 dir = NORMAL;

	if (use_vertex_color_normals) {
		vec3 decoded = COLOR.rgb * 2.0 - 1.0;
		float len = length(decoded);
		if (len > 0.001) {
			dir = decoded / len;
		}
	}

	VERTEX += normalize(dir) * max(width, 0.0);
}

void fragment() {
	ALBEDO = color;
}
