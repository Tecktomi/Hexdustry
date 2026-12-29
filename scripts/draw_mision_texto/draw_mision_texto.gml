function draw_mision_texto(minx = 0){
	with control{
		var _derecha = 0, _sprite = 0, _ancho = 0
		if array_length(mision.texto) > 0{
			mision_text = min(mision_text, array_length(mision.texto) - 1)
			_derecha = (not DEVISE and (herramienta != HERRAMIENTA_CERRADA or build_index >= 0 or build_menu > 0)) ? room_width - 500 : room_width - 80
			if mision_text_hide{
				if draw_sprite_boton(spr_arriba, 0, minx + 85, room_height - 50, 40, 40)
					mision_text_hide = false
			}
			else{
				draw_set_color(ui_fondo)
				draw_set_alpha(0.5)
				draw_rectangle(minx + 80, room_height - 100, _derecha, room_height - 10, false)
				draw_set_color(ui_texto)
				draw_set_alpha(1)
				draw_rectangle(minx + 80, room_height - 100, _derecha, room_height - 10, true)
				_sprite = mision_sprite()
				_ancho = _derecha - minx - 145
				if _sprite != -1{
					draw_sprite_ajustado(_sprite, _derecha - 45, room_height - 55, 60)
					_ancho -= 80
				}
				draw_texto(minx + 135, room_height - 90, _ancho, mision.texto[mision_text, idioma])
				if draw_sprite_boton(spr_abajo, 0, minx + 85, room_height - 95, 40, 40)
					mision_text_hide = true
				if mouse_x > minx + 80 and mouse_y > room_height - 100 and mouse_x < _derecha and mouse_y < room_height - 10{
					if (DEVISE ? mouse_check_button_pressed(mb_left) : toque_click(minx + 80, room_height - 100, _derecha, room_height - 10)){
						mouse_clear(mb_left)
						if mision_text < array_length(mision.texto) - 1
							mision_text++
					}
					if mouse_check_button_pressed(mb_right){
						mouse_clear(mb_right)
						if mision_text > 0
							mision_text--
					}
				}
			}
		}
	}
}