function scroll(xpos, ypos, variable, cantidad_elementos, altura, funcion = null_function_scroll, param = {}, _deslizante = 0, _input_layer = 0){
	with control{
		var out = -1, a = 0, len = 0
		deslizante[_deslizante] = clamp(deslizante[_deslizante], 0, max(0, variable - cantidad_elementos))
		if DEVISE{
			if variable > cantidad_elementos
				deslizante[_deslizante] = floor(draw_deslizante_vertical(xpos, ypos, ypos + cantidad_elementos * altura, deslizante[_deslizante], 0, variable - cantidad_elementos, _deslizante, _input_layer))
			if deslizante[_deslizante] + cantidad_elementos < variable and mouse_wheel_down()
				deslizante[_deslizante]++
			if deslizante[_deslizante] > 0 and mouse_wheel_up()
				deslizante[_deslizante]--
		}
		len = min(deslizante[_deslizante] + cantidad_elementos, variable)
		for(a = deslizante[_deslizante]; a < len; a++){
			out = max(out, funcion(a, param))
			if out = infinity
				break
		}
		//Android
		if not DEVISE and toque_activo and toque_x > xpos and toque_y > ypos and toque_y < ypos + cantidad_elementos * altura and variable > cantidad_elementos{
			if toque_presionado
				scroll_inicio = real(deslizante[_deslizante])
			if toque_movido
				deslizante[_deslizante] = clamp(floor(scroll_inicio + (toque_y - mouse_y) / altura), 0, variable - cantidad_elementos)
		}
		if out != -1
			return out
	}
}