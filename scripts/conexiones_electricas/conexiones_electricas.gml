function conexiones_electricas(index, dir, a, b, _jugador = control.jugador){
	with control{
		var output = array_create(0, null_edificio), c = 0, d = 0, i = 0, len = 0, aa = 0, bb = 0, temp_edificio = null_edificio, temp_list = array_create(0, 0)
		var center_x = 0, center_y = 0, chunk_w = 0, chunk_h = 0, margen = 0, mina = 0, maxa = 0, minb = 0, maxb = 0, centro = array_create(0, 0)
		var _edificios = array_create(0, null_edificio)
		if not edificio_energia[index]
			return output
		centro = edificio_centro(index, dir, a, b)
		center_x = centro[0]
		center_y = centro[1]
		temp_list = get_arround(a, b, dir, edificio_size[index])
		len = array_length(temp_list)
		for(c = 0; c < len;){
			aa = temp_list[c++]
			bb = temp_list[c++]
			if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or not edificio_bool[# aa, bb]
				continue
			temp_edificio = edificio_id[# aa, bb]
			if temp_edificio.jugador = _jugador and edificio_energia[temp_edificio.index] and (tag_edificio_generador[index] or tag_edificio_generador[temp_edificio.index]) and not array_contains(output, temp_edificio)
				array_push(output, temp_edificio)
		}
		chunk_w = CHUNK_WIDTH * 48
		chunk_h = CHUNK_HEIGHT * 14
		margen = CABLE_RANGE + 48
		mina = clamp(floor((center_x - margen) / chunk_w), 0, chunk_xsize - 1)
		maxa = clamp(floor((center_x + margen) / chunk_w), 0, chunk_xsize - 1)
		minb = clamp(floor((center_y - margen) / chunk_h), 0, chunk_ysize - 1)
		maxb = clamp(floor((center_y + margen) / chunk_h), 0, chunk_ysize - 1)
		for(c = mina; c <= maxa; c++)
			for(d = minb; d <= maxb; d++){
				_edificios = chunk_edificios_jugador[_jugador][# c, d]
				for(i = array_length(_edificios) - 1; i >= 0; i--){
					temp_edificio = _edificios[i]
					if (temp_edificio.a != a or temp_edificio.b != b) and edificio_energia[temp_edificio.index] and (index = id_cable or temp_edificio.index = id_cable) and
						point_distance(center_x, center_y, temp_edificio.center_x, temp_edificio.center_y) <= CABLE_RANGE and not array_contains(output, temp_edificio)
						array_push(output, temp_edificio)
				}
			}
		if index = id_torre_de_alta_tension{
			_edificios = edificios_index[id_torre_de_alta_tension]
			for(c = array_length(_edificios) - 1; c >= 0; c--){
				temp_edificio = _edificios[c]
				if (temp_edificio.a != a or temp_edificio.b != b) and temp_edificio.jugador = _jugador and
					point_distance(center_x, center_y, temp_edificio.center_x, temp_edificio.center_y) < TORRE_TENSION_RANGE and not array_contains(output, temp_edificio)
					array_push(output, temp_edificio)
			}
		}
		return output
	}
}
