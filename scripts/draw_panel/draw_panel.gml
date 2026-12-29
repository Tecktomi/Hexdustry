function draw_panel(x, y, w, h, deslizante_x = 0, deslizante_y = 0, this_input_data = 0, funcion = null_function_panel, param = {}){
	with control{
		var ancho = 0, alto = 0, temp_complex = array_create(0, 0)
		gpu_set_scissor(x + 1, y + 1, w - 2, h - 2)
		temp_complex = funcion(x - deslizante[deslizante_x], y - deslizante[deslizante_y], param)
		ancho = temp_complex[0] - (x - deslizante[deslizante_x])
		alto = temp_complex[1] - (y - deslizante[deslizante_y])
		gpu_set_scissor(0, 0, room_width, room_height)
		if ancho > w{
			draw_rectangle(x, y, x + w, y + h, true)
			deslizante[deslizante_x] = draw_deslizante(x, x + w, y + h + 5, deslizante[deslizante_x], 0, ancho - w, deslizante_x, this_input_data)
			if mouse_x > x and mouse_y > y and mouse_x < x + w and mouse_y < y + h{
				if mouse_wheel_up()
					deslizante[deslizante_x] = max(0, deslizante[deslizante_x] - 20)
				if mouse_wheel_down()
					deslizante[deslizante_x] = min(ancho - w, deslizante[deslizante_x] + 20)
			}
			if not DEVISE and toque_activo and toque_x > x and toque_y > y and toque_x < x + w and toque_y < y + h{
				if toque_presionado
					panel_inicio_x = real(deslizante[deslizante_x])
				if toque_movido
					deslizante[deslizante_x] = clamp(panel_inicio_x + toque_x - mouse_x, 0, ancho - w)
			}
		}
		if alto > h{
			draw_rectangle(x, y, x + w, y + h, true)
			deslizante[deslizante_y] = draw_deslizante_vertical(x - 5, y, y + h, deslizante[deslizante_y], 0, alto - h, deslizante_y, this_input_data)
			if mouse_x > x and mouse_y > y and mouse_x < x + w and mouse_y < y + h{
				if mouse_wheel_up()
					deslizante[deslizante_y] = max(0, deslizante[deslizante_y] - 20)
				if mouse_wheel_down()
					deslizante[deslizante_y] = min(alto - h, deslizante[deslizante_y] + 20)
			}
			if not DEVISE and toque_activo and toque_x > x and toque_y > y and toque_x < x + w and toque_y < y + h{
				if toque_presionado
					panel_inicio_y = real(deslizante[deslizante_y])
				if toque_movido
					deslizante[deslizante_y] = clamp(panel_inicio_y + toque_y - mouse_y, 0, alto - h)
			}
		}
	}
}