function ia_mezclar_linea(a, b, rss){
	with control{
		var _k, _e, _d, _aa
		for(_k = xsize * ysize; _k > 0; _k--){
			if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
				exit
			_e = edificio_id[# a, b]
			if _e.jugador != JUGADOR_IA or not tag_edificio_cinta[_e.index] or ia_grid_camino[# a, b] = rss or ia_grid_camino[# a, b] = IA_RSS_MIXTO
				exit
			ia_grid_camino[# a, b] = IA_RSS_MIXTO
			_d = _e.dir
			do{
				_aa = a + DESFACE_A[b & 1, _d]
				b = b + DESFACE_B[b & 1, _d]
				a = _aa
			} until a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b] or edificio_id[# a, b].index != id_cruce
		}
	}
}