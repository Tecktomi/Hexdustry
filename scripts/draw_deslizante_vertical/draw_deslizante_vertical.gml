function draw_deslizante_vertical(x, y1, y2, val, val_min, val_max, id, _input_layer = 0){
	with control{
		if val_max = val_min or y1 = y2
			show_error($"{val_max} = {val_min} or {y1} = {y2}", true)
		draw_line(x, y1, x, y2)
		draw_circle(x, y1 + (y2 - y1) * (val - val_min) / (val_max - val_min), 4, false)
		if input_layer = _input_layer and mouse_x > x - 3 and mouse_y > y1 - 5 and mouse_x <  x + 3 and mouse_y < y2 + 5{
			cursor = cr_handpoint
			if mouse_check_button_pressed(mb_left)
				deslizante_id = id
		}
		if deslizante_id = id{
			cursor = cr_handpoint
			if mouse_check_button_released(mb_left)
				deslizante_id = -1
			return clamp((mouse_y - y1) / (y2 - y1) * (val_max - val_min) + val_min, val_min, val_max)
		}
		return real(val)
	}
}