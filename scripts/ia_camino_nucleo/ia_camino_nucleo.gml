function ia_camino_nucleo(a, b, rss, _tiles_usados){
	with control{
		var nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0], _destino = [], i, aa, bb, _struct, _ok = false, _marca
		array_copy(_destino, 0, ia_tiles_nucleo, 0, array_length(ia_tiles_nucleo))
		ia_red_destinos()
		for(i = 0; i < array_length(ia_red_salidas); i += 2){
			aa = ia_red_salidas[i]
			bb = ia_red_salidas[i + 1]
			_marca = ia_grid_camino[# aa, bb]
			if _marca = rss or (IA_CINTAS_MIXTAS and _marca >= 0 and ia_mezclable[# aa, bb] = 1)
				array_push(_destino, aa, bb)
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