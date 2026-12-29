function ia_emisor(a, b, dir, _tiles_usados){
	with control{
		var e = null_edificio, _rss = 0
		var _aa = 0
		do{
			_aa = a + DESFACE_A[b & 1, dir]
			b += DESFACE_B[b & 1, dir]
			a = _aa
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
		_rss = ia_sale(e)
		return (_rss >= 0) ? _rss : rss_max
	}
}
