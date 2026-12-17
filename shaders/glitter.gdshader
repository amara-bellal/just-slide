shader_type canvas_item;

uniform float size:hint_range(0.001, 0.2, 0.001);
uniform float speed:hint_range(0.01, 20.0, 0.001);
uniform float delay:hint_range(4.0, 100.0, 0.001);

bool in_range(vec2 uv){
	float time = TIME / (speed * delay) ;
	float b = delay * ( time - floor(time) - 0.5 );
	
	float b1 = b + uv.x - size/2.0;
	float b2 = b + uv.x + size/2.0;
	
	return ((uv.y > b1) && (uv.y < b2)) ;
	
}


void fragment() {
	COLOR = texture(TEXTURE , UV);
	if( COLOR.w != 0.0 ){
		if( in_range( UV )){
			COLOR = mix(COLOR,vec4(vec3(1.0),1.0) , 0.75);
		}
	}
}
