function ia_cruzable(a, b, j, _tiles_usados){
	with control{
		if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
			return false
		var _e = edificio_id[# a, b], _d, _aa, _bb, _p
		if _e.jugador != JUGADOR_IA or not tag_edificio_cinta[_e.index] or tag_edificio_cinta_reforzada[_e.index] or array_length(_e.inputs) > 1
			return false
		_d = _e.dir
		if (_d mod 3) = (j mod 3)
			return false
		_aa = a + DESFACE_A[b & 1, (_d + 3) mod 6]
		_bb = b + DESFACE_B[b & 1, (_d + 3) mod 6]
		if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or not edificio_bool[# _aa, _bb]
			return false
		_p = edificio_id[# _aa, _bb]
		if _p.jugador != JUGADOR_IA or not tag_edificio_cinta[_p.index] or _p.dir != _d
			return false
		_aa = a + DESFACE_A[b & 1, _d]
		_bb = b + DESFACE_B[b & 1, _d]
		return _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and edificio_bool[# _aa, _bb] and not ia_contacto_ajeno(a, b, -1, _tiles_usados)
	}
}