function ia_mezclar_linea(a, b, rss){
	with control{
		var i, e, _pos
		for(i = xsize * ysize; i > 0; i--){
			if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
				exit
			e = edificio_id[# a, b]
			if e.jugador != JUGADOR_IA or (not tag_edificio_cinta[e.index] and e.index != id_selector and not tag_edificio_tunel[e.index]) or ia_grid_camino[# a, b] & (1 << rss)
				exit
			ia_grid_camino[# a, b] += 1 << rss
			_pos = ia_avanzar(e)
			a = _pos[0]
			b = _pos[1]
		}
	}
}
