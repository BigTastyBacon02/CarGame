shader_type canvas_item;
uniform float pixel_scale = 3.0;
void fragment(){ COLOR = texture(SCREEN_TEXTURE, SCREEN_UV); }
