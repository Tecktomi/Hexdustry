function draw_sprite_ajustado(sprite, x, y, size){
	var izq = sprite_get_bbox_left(sprite), arriba = sprite_get_bbox_top(sprite), der = sprite_get_bbox_right(sprite) + 1, abajo = sprite_get_bbox_bottom(sprite) + 1
	var escala = size / max(der - izq, abajo - arriba)
	draw_sprite_ext(sprite, 0, x + escala * (sprite_get_xoffset(sprite) - (izq + der) / 2), y + escala * (sprite_get_yoffset(sprite) - (arriba + abajo) / 2), escala, escala, 0, c_white, draw_get_alpha())
}
