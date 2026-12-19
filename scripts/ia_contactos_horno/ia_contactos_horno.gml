function ia_contactos_horno(a, b, _celdas){
	with control{
		var _n = 0, _j, _k, _aa, _bb
		for(_j = 0; _j < 6; _j++){
			_aa = a + DESFACE_A[b & 1, _j]
			_bb = b + DESFACE_B[b & 1, _j]
			for(_k = 0; _k < array_length(_celdas); _k += 2)
				if _celdas[_k] = _aa and _celdas[_k + 1] = _bb
					_n++
		}
		return _n
	}
}