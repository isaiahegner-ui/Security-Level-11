shader_type canvas_item;
render_mode blend_add, unshaded;

uniform sampler2D screen_texture: hint_screen_texture, filter_linear_mipmap;

uniform float threshold = 0.4;
uniform float intensity = 1.0;
uniform float spread = 6.0;

void fragment(){
	vec3 glow = vec3(0.0);
	for (int i = 0; i < 8; i++){
		float angle = (float(i)/8.0) * TAU;
		vec2 offset = vec2(cos(angle),sin(angle)) * SCREEN_PIXEL_SIZE * spread;
		vec3 col = textureLod(screen_texture,SCREEN_UV + offset,2.0).rgb;
		float brightness = max(col.r,max(col.g,col.b));
		if(brightness > threshold){
			glow += col * (brightness - threshold);
		}
	}
	glow /= 8.0;
	COLOR = vec4(glow * intensity, 1.0);
}
