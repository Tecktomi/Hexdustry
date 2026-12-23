function ia_medir_lineas(){
	with control{
		if ia_version_lineas = ia_red_version
			exit
		ia_version_lineas = ia_red_version
		var _cintas = array_concat(edificios_jugador_index[JUGADOR_IA, id_cinta_transportadora], edificios_jugador_index[JUGADOR_IA, id_cinta_rapida]), _taladros = edificios_jugador_index[JUGADOR_IA, id_taladro], _camino, a, b, i, j, k, e, o, p, v
		ds_grid_clear(ia_grid_linea, 0)
		ia_linea_carga = [0]
		for(i = 0; i < array_length(_cintas); i++){
			a = _cintas[i].a
			b = _cintas[i].b
			_camino = []
			v = ia_grid_linea[# a, b]
			while v = 0{
				ia_grid_linea[# a, b] = -1
				array_push(_camino, a, b)
				p = ia_avanzar(edificio_id[# a, b])
				a = p[0]
				b = p[1]
				if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
					break
				e = edificio_id[# a, b]
				if e.jugador != JUGADOR_IA or not (tag_edificio_cinta[e.index] or tag_edificio_tunel[e.index])
					break
				v = ia_grid_linea[# a, b]
			}
			if v <= 0{
				v = array_length(ia_linea_carga)
				array_push(ia_linea_carga, 0)
			}
			ia_marcar_celdas(_camino, ia_grid_linea, v)
		}
		for(i = 0; i < array_length(_taladros); i++){
			o = _taladros[i].outputs
			k = array_length(o)
			for(j = 0; j < k; j++)
				if tag_edificio_cinta[o[j].index]
					ia_linea_carga[ia_grid_linea[# o[j].a, o[j].b]] += 1 / k
		}
	}
}
