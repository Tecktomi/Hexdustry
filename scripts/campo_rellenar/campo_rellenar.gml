function campo_rellenar(_campo, _celdas){
	with control{
		var _g = _campo.dis, _l = _campo.lab, _k, _a, _b, _j, _aa, _bb, _r, _rl, _min = infinity, _cubos = [[]], _borde = []
		for(_k = 0; _k < array_length(_celdas); _k += 2){
			_a = _celdas[_k]
			_b = _celdas[_k + 1]
			_r = infinity
			_rl = 0
			for(_j = 0; _j < 6; _j++){
				_aa = _a + DESFACE_A[_b & 1, _j]
				_bb = _b + DESFACE_B[_b & 1, _j]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or campo_marca[# _aa, _bb] = campo_stamp
					continue
				if _g[# _aa, _bb] < _r or (_g[# _aa, _bb] = _r and _l[# _aa, _bb] < _rl){
					_r = _g[# _aa, _bb]
					_rl = _l[# _aa, _bb]
				}
			}
			_g[# _a, _b] = infinity
			if not is_infinity(_r){
				_r += campo_costo(_campo, _a, _b)
				if not is_infinity(_r){
					array_push(_borde, _a, _b, _r, _rl)
					_min = min(_min, _r)
				}
			}
		}
		if is_infinity(_min)
			exit
		for(_k = 0; _k < array_length(_borde); _k += BORDE_SIZE){
			_a = _borde[_k]
			_b = _borde[_k + 1]
			_r = _borde[_k + 2]
			_g[# _a, _b] = _r
			_l[# _a, _b] = _borde[_k + 3]
			while array_length(_cubos) <= _r - _min
				array_push(_cubos, [])
			array_push(_cubos[_r - _min], _a + _b * xsize)
		}
		campo_propagar(_campo, _cubos, _min)
	}
}