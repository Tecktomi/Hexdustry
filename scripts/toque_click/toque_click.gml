function toque_click(x1, y1, x2, y2){
	with control{
		if mouse_check_button_pressed(mb_left){
			mouse_clear(mb_left)
			toque_ui = true
		}
		if toque_soltado and toque_x > x1 and toque_y > y1 and toque_x < x2 and toque_y < y2 and (not toque_movido or (toque_min_x > x1 and toque_min_y > y1 and toque_max_x < x2 and toque_max_y < y2)){
			toque_soltado = false
			mouse_clear(mb_left)
			return true
		}
	}
	return false
}