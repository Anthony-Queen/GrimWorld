shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear_mipmap;

uniform float blur_lod : hint_range(0.0, 5.0) = 3.5;

uniform float bluish = 1;
uniform float greenish = 0.7;
uniform float reddish = 0.5;

float parabola(float y, float k) {
	
	  return pow(5.0 * y * (1.0 - y), k);
}

void fragment() {
	
	float y = 2.0 - parabola(UV.x, 0.3);
	float x = 2.0 - parabola(UV.y, 0.3);
	
	COLOR = vec4(0.0, 0.0, 0.0, y - 0.5);
	COLOR.b = bluish;
	COLOR.g = greenish;
	COLOR.r = reddish;
	
	COLOR *= vec4(1.0, 1.0, 1.0, x - 0.5);
	
	vec3 bg = textureLod(screen_texture, SCREEN_UV, blur_lod).rgb;
	vec4 src = COLOR;
	
	COLOR.rgb = mix(bg, src.rgb, src.a);
	COLOR.a = 1.0;
}
