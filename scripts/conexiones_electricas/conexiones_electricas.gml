function conexiones_electricas(index, dir, a, b, _jugador = control.jugador){
	with control{
		var output = array_create(0, null_edificio), c, d, i, len, aa, bb, temp_edificio, temp_list
		if not edificio_energia[index]
			return output
		var centro = edificio_centro(index, dir, a, b), center_x = centro[0], center_y = centro[1]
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
		var chunk_w = CHUNK_WIDTH * 48, chunk_h = CHUNK_HEIGHT * 14, margen = CABLE_RANGE + 48
		var mina = clamp(floor((center_x - margen) / chunk_w), 0, chunk_xsize - 1), maxa = clamp(floor((center_x + margen) / chunk_w), 0, chunk_xsize - 1)
		var minb = clamp(floor((center_y - margen) / chunk_h), 0, chunk_ysize - 1), maxb = clamp(floor((center_y + margen) / chunk_h), 0, chunk_ysize - 1)
		for(c = mina; c <= maxa; c++)
			for(d = minb; d <= maxb; d++){
				temp_list = chunk_edificios_jugador[_jugador][# c, d]
				for(i = array_length(temp_list) - 1; i >= 0; i--){
					temp_edificio = temp_list[i]
					if (temp_edificio.a != a or temp_edificio.b != b) and edificio_energia[temp_edificio.index] and (index = id_cable or temp_edificio.index = id_cable) and
						point_distance(center_x, center_y, temp_edificio.center_x, temp_edificio.center_y) <= CABLE_RANGE and not array_contains(output, temp_edificio)
						array_push(output, temp_edificio)
				}
			}
		if index = id_torre_de_alta_tension{
			temp_list = edificios_index[id_torre_de_alta_tension]
			for(c = array_length(temp_list) - 1; c >= 0; c--){
				temp_edificio = temp_list[c]
				if (temp_edificio.a != a or temp_edificio.b != b) and temp_edificio.jugador = _jugador and
					point_distance(center_x, center_y, temp_edificio.center_x, temp_edificio.center_y) < TORRE_TENSION_RANGE and not array_contains(output, temp_edificio)
					array_push(output, temp_edificio)
			}
		}
		return output
	}
}
