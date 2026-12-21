function ia_camino_nucleo(a, b, rss, _tiles_usados){
	with control{
		var nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0], _destino = [], _costes = array_create(array_length(ia_tiles_nucleo) div 2, 0), i, aa, bb, _struct, _ok = false, _marca, _coste, e, _inicio = array_length(ia_build_queue), _cola
		array_copy(_destino, 0, ia_tiles_nucleo, 0, array_length(ia_tiles_nucleo))
		ia_red_destinos()
		for(i = 0; i < array_length(ia_red_salidas); i += 2){
			aa = ia_red_salidas[i]
			bb = ia_red_salidas[i + 1]
			_marca = ia_grid_camino[# aa, bb]
			if _marca & (1 << rss) and ia_mezclable[# aa, bb] != IA_LINEA_MUERTA
				_coste = 0
			else if IA_CINTAS_MIXTAS and _marca != 0 and ia_mezclable[# aa, bb] > 0
				_coste = IA_COSTE_MEZCLA * ia_mezclable[# aa, bb]
			else
				continue
			e = edificio_id[# aa, bb]
			if e.carga_total >= edificio_carga_max[e.index]
				_coste += IA_COSTE_SATURADA
			array_push(_destino, aa, bb)
			array_push(_costes, _coste)
		}
		_struct = ia_bfs([a, b], _destino, _tiles_usados, terreno_cinta, IA_BFS_MAX, rss, _costes)
		if _struct.done
			_ok = ia_camino_atob(a, b, nucleo.a, nucleo.b, _struct.bfs, _tiles_usados)
		ds_grid_destroy(_struct.bfs)
		if _ok and IA_CINTAS_MIXTAS{
			_cola = ia_conversiones_linea(ia_atob_fin_a, ia_atob_fin_b, rss)
			for(i = 0; i < array_length(_cola); i++)
				array_insert(ia_build_queue, _inicio + i, _cola[i])
			array_push(ia_build_queue, [-3, rss, ia_atob_fin_a, ia_atob_fin_b])
		}
		return _ok
	}
}
