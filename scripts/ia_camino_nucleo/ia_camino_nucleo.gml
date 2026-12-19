function ia_camino_nucleo(a, b, rss, _tiles_usados){
	with control{
		var nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0], _cintas = array_concat(edificios_jugador_index[JUGADOR_IA, id_cinta_transportadora], edificios_jugador_index[JUGADOR_IA, id_cinta_rapida]), _destino = [], i, aa, bb, edificio, _struct, _ok = false, _marca
		array_copy(_destino, 0, ia_tiles_nucleo, 0, array_length(ia_tiles_nucleo))
		if IA_CINTAS_MIXTAS
			ia_marcar_mezclables()
		for(i = array_length(_cintas) - 1; i >= 0; i--){
			edificio = _cintas[i]
			_marca = ia_grid_camino[# edificio.a, edificio.b]
			if _marca != rss and not (IA_CINTAS_MIXTAS and _marca >= 0 and ia_mezclable[# edificio.a, edificio.b] = 1)
				continue
			aa = edificio.a + DESFACE_A[edificio.b & 1, edificio.dir]
			bb = edificio.b + DESFACE_B[edificio.b & 1, edificio.dir]
			if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and edificio_bool[# aa, bb]
				array_push(_destino, edificio.a, edificio.b)
		}
		_struct = ia_bfs([a, b], _destino, _tiles_usados, terreno_cinta, IA_BFS_MAX)
		if _struct.done
			_ok = ia_camino_atob(a, b, nucleo.a, nucleo.b, _struct.bfs, _tiles_usados)
		ds_grid_destroy(_struct.bfs)
		if _ok and IA_CINTAS_MIXTAS
			ia_mezclar_linea(ia_atob_fin_a, ia_atob_fin_b, rss)
		return _ok
	}
}