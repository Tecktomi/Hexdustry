function ia_contactos(a, b, _celdas){
	with control{
		var n = 0, j = 0, k = 0, _aa = 0, _bb = 0, len = array_length(_celdas)
		for(j = 0; j < 6; j++){
			_aa = a + DESFACE_A[b & 1, j]
			_bb = b + DESFACE_B[b & 1, j]
			for(k = 0; k < len; k += 2)
				if _celdas[k] = _aa and _celdas[k + 1] = _bb
					n++
		}
		return n
	}
}