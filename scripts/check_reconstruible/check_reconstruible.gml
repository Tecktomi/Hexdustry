function check_reconstruible(mx, my, index = 0, _dibujo = true, _jugador = jugador){
	with control{
		var _comprable = true, temp_text = "", a, flag_3, dron, output
		var len_edificio_precio_id = array_length(edificio_precio_id[index])
		for(a = 0; a < len_edificio_precio_id; a++)
			if jugador_recursos[_jugador, edificio_precio_id[index, a]] < edificio_precio_num[index, a]{
				_comprable = false
				if _dibujo
					temp_text += $"  {texto_recurso(edificio_precio_id[index, a])} {jugador_recursos[_jugador, edificio_precio_id[index, a]]}/{edificio_precio_num[index, a]}\n"
			}
		if _dibujo and not _comprable
			temp_text = $"{texto_colorear(L.construir_recursos_insuficientes, "red")}\n" + temp_text
		draw_set_color(ui_boton_rojo)
		flag_3 = false
		for(a = array_length(drones) - 1; a >= 0; a--){
			dron = drones[a]
			if not aliados[# _jugador, dron.jugador]
				continue
			if _dibujo
				draw_circle_off(dron.x, dron.y, 100, true)
			var temp_complex = abtoxy(mx, my)
			if not flag_3 and point_distance(temp_complex[0], temp_complex[1], dron.x, dron.y) < ENEMIGO_CERCA{
				if _dibujo
					temp_text += $"{L.construir_enemigos_cerca}\n"
				_comprable = false
				flag_3 = true
			}
		}
		draw_set_color(c_white)
		output = {_comprable : _comprable, motivo : temp_text}
		return output
	}
}