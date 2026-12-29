function campo_rellenar(_campo, _celdas){
	with control{
		var g = _campo.dis, l = _campo.lab, k = 0, a = 0, b = 0, j = 0, _aa = 0, _bb = 0, r = 0, _rl = 0, _min = infinity, _cubos = [array_create(0, 0)], _borde = array_create(0, 0)
		var len = array_length(_celdas)
		for(k = 0; k < len; k += 2){
			a = _celdas[k]
			b = _celdas[k + 1]
			r = infinity
			_rl = 0
			for(j = 0; j < 6; j++){
				_aa = a + DESFACE_A[b & 1, j]
				_bb = b + DESFACE_B[b & 1, j]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or campo_marca[# _aa, _bb] = campo_stamp
					continue
				if g[# _aa, _bb] < r or (g[# _aa, _bb] = r and l[# _aa, _bb] < _rl){
					r = g[# _aa, _bb]
					_rl = l[# _aa, _bb]
				}
			}
			g[# a, b] = infinity
			if not is_infinity(r){
				r += campo_costo(_campo, a, b)
				if not is_infinity(r){
					array_push(_borde, a, b, r, _rl)
					_min = min(_min, r)
				}
			}
		}
		if is_infinity(_min)
			exit
		len = array_length(_borde)
		for(k = 0; k < len; k += BORDE_SIZE){
			a = _borde[k]
			b = _borde[k + 1]
			r = _borde[k + 2]
			g[# a, b] = r
			l[# a, b] = _borde[k + 3]
			while array_length(_cubos) <= r - _min
				array_push(_cubos, array_create(0, 0))
			array_push(_cubos[r - _min], a + b * xsize)
		}
		campo_propagar(_campo, _cubos, _min)
	}
}