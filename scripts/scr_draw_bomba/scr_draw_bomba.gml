function scr_draw_bomba(edificio = control.null_edificio, offset_x = 0, offset_y = 0){
	with control{
		var _x = edificio.center_x + offset_x, _y = edificio.center_y + offset_y
		draw_sprite_off(edificio_sprite[edificio.index], 0, edificio.x + offset_x, edificio.y + offset_y, edificio.xscale)
		if edificio.flujo.liquido = -1
			draw_sprite_off(spr_bomba_color, 0, _x, _y)
		else
			draw_sprite_off(spr_bomba_color, 0, _x, _y,,,, liquido_color[edificio.flujo.liquido], edificio.flujo.almacen / edificio.flujo.almacen_max)
		draw_sprite_off(spr_bomba_rotor, 1, _x, _y,,, edificio.draw_rot)
		draw_sprite_off(spr_bomba_cupula, 1, _x, _y)
	}
}
