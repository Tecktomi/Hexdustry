function draw_boton_tip(_x, _y){
	with control{
		var _cerrar = false
		draw_set_halign(fa_right)
		_cerrar = draw_boton(_x - tip_boton, _y, DEVISE ? $"X ({CONTROL_TAB = vk_tab ? "TAB" : chr(CONTROL_TAB)})" : "X", ui_rojo)
		draw_set_halign(fa_left)
		if not _cerrar and (chat_input or not keyboard_check_pressed(CONTROL_TAB))
			return false
		keyboard_clear(CONTROL_TAB)
		return true
	}
}
