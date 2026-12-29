function ia_cruzable(a, b, j, _tiles_usados){
	with control{
		var d = 0, _aa = 0, _bb = 0, e = null_edificio, p = null_edificio, _destino = null_edificio
		if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
			return false
		e = edificio_id[# a, b]
		if e.jugador = JUGADOR_IA and e.index = id_cruce{
			_destino = edificio_tras_cruces(a, b, j mod 3, JUGADOR_IA)
			p = edificio_tras_cruces(a, b, j mod 3 + 3, JUGADOR_IA)
			return _destino = null_edificio or p = null_edificio or not (array_contains(_destino.outputs, p) or array_contains(p.outputs, _destino))
		}
		if e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index] or tag_edificio_cinta_reforzada[e.index] or array_length(e.inputs) > 1
			return false
		d = e.dir
		if (d mod 3) = (j mod 3)
			return false
		p = edificio_tras_cruces(a, b, (d + 3) mod 6, JUGADOR_IA)
		if p = null_edificio or not tag_edificio_cinta[p.index] or p.dir != d
			return false
		_aa = a + DESFACE_A[b & 1, d]
		_bb = b + DESFACE_B[b & 1, d]
		return _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and edificio_bool[# _aa, _bb] and not ia_contacto_ajeno(a, b, -1, _tiles_usados)
	}
}