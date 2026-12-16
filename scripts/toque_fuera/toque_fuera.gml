function toque_fuera(x1, y1, x2, y2){
	with control{
		if DEVISE
			return mouse_check_button_pressed(mb_left) and (mouse_x < x1 or mouse_y < y1 or mouse_x > x2 or mouse_y > y2)
		if toque_soltado and not toque_movido and not toque_ui and (mouse_x < x1 or mouse_y < y1 or mouse_x > x2 or mouse_y > y2){
			toque_soltado = false
			return true
		}
	}
	return false
}