function calcular_edificios_adyascentes(edificio = control.null_edificio, set_receptor = true){
	var index = edificio.index, a = edificio.a, b = edificio.b, dir = edificio.dir, _jugador = edificio.jugador
	var i = 0, c = 0, aa = 0, bb = 0, len = 0, temp_list = array_create(0, 0), temp_edificio = control.null_edificio
	with control{
		for(i = array_length(edificio.inputs) - 1; i >= 0; i--){
			temp_edificio = edificio.inputs[i]
			array_remove(temp_edificio.outputs, edificio)
		}
		edificio.inputs = array_create(0, null_edificio)
		if set_receptor
			edificio.receptor = edificio_receptor[index] and (index != id_bomba_hidraulica or edificio.mode)
		for(i = array_length(edificio.outputs) - 1; i >= 0; i--){
			temp_edificio = edificio.outputs[i]
			array_remove(temp_edificio.inputs, edificio)
			if tag_edificio_cinta[temp_edificio.index]
				camino_calcular_in(temp_edificio)
		}
		edificio.outputs = array_create(0, null_edificio)
		if set_receptor
			edificio.emisor = edificio_emisor[index]
		if tag_edificio_tunel[index] and edificio.link != null_edificio{
			temp_edificio = (index = id_tunel) ? edificio : edificio.link
			array_push(temp_edificio.outputs, temp_edificio.link)
			array_push(temp_edificio.link.inputs, temp_edificio)
		}
		if index = id_cruce{
			for(c = 0; c < 6; c++)
				enlazar(edificio_tras_cruces(a, b, (c + 3) mod 6, _jugador), edificio_tras_cruces(a, b, c, _jugador), c)
		}
		else{
			temp_list = get_arround(a, b, dir, edificio_size[index])
			len = array_length(temp_list)
			for(c = 0; c < len;){
				aa = temp_list[c++]
				bb = temp_list[c++]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or not edificio_bool[# aa, bb]
					continue
				temp_edificio = edificio_id[# aa, bb]
				if aliados[# _jugador, temp_edificio.jugador]
					continue
				if temp_edificio.index = id_cruce{
					calcular_edificios_adyascentes(temp_edificio)
					continue
				}
				enlazar(edificio, temp_edificio)
				enlazar(temp_edificio, edificio)
			}
			if tag_edificio_cinta[index]
				camino_calcular_in(edificio)
			for(c = array_length(edificio.outputs) - 1; c >= 0; c--){
				temp_edificio = edificio.outputs[c]
				if tag_edificio_cinta[temp_edificio.index]
					camino_calcular_in(temp_edificio)
			}
		}
	}
}