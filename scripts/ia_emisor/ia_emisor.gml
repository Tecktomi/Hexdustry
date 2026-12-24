function ia_emisor(a, b, dir, _tiles_usados){
	with control{
		var e, _rss
		do{
			e = a + DESFACE_A[b & 1, dir]
			b += DESFACE_B[b & 1, dir]
			a = e
			if a < 0 or b < 0 or a >= xsize or b >= ysize
				return -1
			if _tiles_usados[# a, b] >= IA_USADO_EMISOR
				return _tiles_usados[# a, b] - IA_USADO_EMISOR
			if not edificio_bool[# a, b]
				return -1
			e = edificio_id[# a, b]
		}
		until e.index != id_cruce
		if e.jugador != JUGADOR_IA or not ia_emite[e.index]
			return -1
		_rss = in(e.index, id_taladro, id_taladro_electrico) ? ia_taladro_rss(e.a, e.b, e.dir, e.index) : ia_edificio_sale[e.index]
		return (_rss >= 0) ? _rss : rss_max
	}
}
