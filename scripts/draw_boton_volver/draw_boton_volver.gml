function draw_boton_volver(x, y, texto, _input_layer = 0, tecla = vk_escape){
	with control{
		if draw_boton(x, y, texto, ui_rojo,,,, _input_layer) or (tecla >= 0 and keyboard_check_pressed(tecla)) or (not DEVISE and keyboard_check_pressed(vk_backspace)){
			if tecla >= 0
				keyboard_clear(tecla)
			if not DEVISE
				keyboard_clear(vk_backspace)
			return true
		}
		return false
	}
}