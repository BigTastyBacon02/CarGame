shader_type spatial;
uniform float pixel_snap = 2.0;
void vertex(){ VERTEX = floor(VERTEX * pixel_snap)/pixel_snap; }
void fragment(){ ALBEDO = vec3(0.85,0.8,0.1); }
