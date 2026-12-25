function campo_propagar(_campo, _cubos, _d0, _paso = 0, _tope = infinity){
	with control{
		var _g = _campo.dis, _l = _campo.lab, _equipo = _campo.equipo, _terrenos_validos = _campo.agua ? tag_agua : terreno_caminable, _d = _d0 + _paso, _n = 0, _arr, _k, _idx, _a, _b, _bmod, _j, _aa, _bb, _nd, _lb, _edificio, _w
		while _d - _d0 < array_length(_cubos) and _n < _tope{
			_arr = _cubos[_d - _d0]
			_n += array_length(_arr)
			for(_k = 0; _k < array_length(_arr); _k++){
				_idx = _arr[_k]
				_a = _idx mod xsize
				_b = _idx div xsize
				if _g[# _a, _b] != _d
					continue
				_lb = _l[# _a, _b]
				_bmod = _b & 1
				for(_j = 0; _j < 6; _j++){
					_aa = _a + DESFACE_A[_bmod, _j]
					_bb = _b + DESFACE_B[_bmod, _j]
					if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or not _terrenos_validos[terreno[# _aa, _bb]]
						continue
					_w = 1
					if edificio_bool[# _aa, _bb]{
						_edificio = edificio_id[# _aa, _bb]
						if tag_edificio_solido[_edificio.index]{
							if not aliados[# _equipo, _edificio.jugador]
								continue
							_w = edificio_costo_paso[_edificio.index]
						}
					}
					_nd = _d + _w
					if _nd < _g[# _aa, _bb] or (_nd = _g[# _aa, _bb] and _lb < _l[# _aa, _bb]){
						_g[# _aa, _bb] = _nd
						_l[# _aa, _bb] = _lb
						while array_length(_cubos) <= _nd - _d0
							array_push(_cubos, [])
						array_push(_cubos[_nd - _d0], _aa + _bb * xsize)
					}
				}
			}
			_d++
		}
		return _d - _d0
	}
}