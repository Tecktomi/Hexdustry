function ia_mezclar_linea(a, b, rss){
	with control{
		var _k, _e, _pos
		for(_k = xsize * ysize; _k > 0; _k--){
			if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
				exit
			_e = edificio_id[# a, b]
			if _e.jugador != JUGADOR_IA or not tag_edificio_cinta[_e.index] or ia_grid_camino[# a, b] = rss or ia_grid_camino[# a, b] = IA_RSS_MIXTO
				exit
			ia_grid_camino[# a, b] = IA_RSS_MIXTO
			_pos = ia_saltar_cruces(a, b, _e.dir)
			a = _pos[0]
			b = _pos[1]
		}
	}
}