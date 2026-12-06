function scr_draw_horno_electrico(edificio = control.null_edificio, offset_x = 0, offset_y = 0){
	with control
		draw_sprite_off(edificio.start ? edificio_sprite_2[id_horno_electrico] : edificio_sprite[id_horno_electrico], 0, edificio.x + offset_x, edificio.y + offset_y)
}