function check_reconstruible(mx, my, index = 0, _dibujo = true, _jugador = jugador){
	with control{
		var _comprable = true, temp_text = "", a = 0, flag_3 = false, dron = null_dron, output = {_comprable : false, motivo : ""}
		var len = array_length(edificio_precio_id[index])
		var temp_complex = array_create(0, 0)
		for(a = 0; a < len; a++)
			if jugador_recursos[_jugador, edificio_precio_id[index, a]] < equipo_precio_num[_jugador][index, a]{
				_comprable = false
				if _dibujo
					temp_text += $"  {texto_recurso(edificio_precio_id[index, a])} {jugador_recursos[_jugador, edificio_precio_id[index, a]]}/{equipo_precio_num[_jugador][index, a]}\n"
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
			temp_complex = abtoxy(mx, my)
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