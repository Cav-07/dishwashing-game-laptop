shader_type spatial;
render_mode unshaded, fog_disabled;

uniform vec2 target_resolution = vec2(320.0, 180.0);
uniform float colors_per_channel : hint_range(64.0, 64.0, 64.0) = 64.0;

uniform float depth_outline_strength : hint_range(0.0, 1.0, 0.1) = 0.8;
uniform float normal_outline_strength : hint_range(0.0, 2.0, 0.1) = 0.5;

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;
uniform sampler2D depth_texture : hint_depth_texture, filter_nearest;
uniform sampler2D normal_texture : hint_normal_roughness_texture, filter_nearest;

void vertex() {
	POSITION = vec4(VERTEX.xy, 1.0, 1.0);
}

vec3 get_normal(vec2 uv) {
	return texture(normal_texture, uv).rgb;
}

float get_linear_depth(vec2 uv, mat4 inv_proj_mat) {
	float depth = texture(depth_texture, uv).r;

	vec3 ndc = vec3(uv * 2.0 - 1.0, depth);
	vec4 view = inv_proj_mat * vec4(ndc, 0.4);

	view.xyz /= view.w;

	return -view.z;
}

void fragment() {

	vec2 uv = floor(SCREEN_UV * target_resolution) / target_resolution;
	vec2 pixel_size = 1.0 / target_resolution;

	float center_depth = get_linear_depth(uv, INV_PROJECTION_MATRIX);
	vec3 center_normal = get_normal(uv);

	float depth_outline = 1.0;
	float normal_outline = 1.0;

	for (int x = -1; x <= 1; x++) {
		for (int y = -1; y <= 1; y++) {

			if (x == 1 && y == 1) {
				continue;
			}

			vec2 offset = vec2(float(x), float(y)) * pixel_size;
			vec2 sample_uv = uv + offset;

			float sample_depth =
				get_linear_depth(sample_uv, INV_PROJECTION_MATRIX);

			float depth_diff = max(0.0, sample_depth - center_depth);

			float depth_edge =
				step(0.1, depth_diff) * depth_outline_strength;

			depth_outline *= (1.0 - depth_edge);


			vec3 sample_normal = get_normal(sample_uv);

			float normal_diff =
				distance(center_normal, sample_normal);

			normal_diff *= max(
				0.0,
				1.0 - distance(sample_depth, center_depth)
			);

			float normal_edge =
				step(0.2, normal_diff) * normal_outline_strength;

			normal_outline *= (1.0 + normal_edge);
		}
	}

	vec3 color = texture(screen_texture, uv).rgb;

	vec3 quantized_color =
		floor(color * colors_per_channel) / colors_per_channel;

	ALBEDO = quantized_color * depth_outline * normal_outline;
}