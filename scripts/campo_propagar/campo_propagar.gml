function campo_propagar(_campo, _cubos, _d0, _paso = 0, _tope = infinity){
	with control{
		var g = _campo.dis, l = _campo.lab, _equipo = _campo.equipo, _terrenos_validos = _campo.agua ? tag_agua : terreno_caminable, d = _d0 + _paso, n = 0, _arr, k, _idx, a, b, _bmod, j, _aa, _bb, _nd, _lb, _edificio, w
		while d - _d0 < array_length(_cubos) and n < _tope{
			_arr = _cubos[d - _d0]
			n += array_length(_arr)
			var len_arr = array_length(_arr)
			for(k = 0; k < len_arr; k++){
				_idx = _arr[k]
				a = _idx mod xsize
				b = _idx div xsize
				if g[# a, b] != d
					continue
				_lb = l[# a, b]
				_bmod = b & 1
				for(j = 0; j < 6; j++){
					_aa = a + DESFACE_A[_bmod, j]
					_bb = b + DESFACE_B[_bmod, j]
					if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or not _terrenos_validos[terreno[# _aa, _bb]]
						continue
					w = 1
					if edificio_bool[# _aa, _bb]{
						_edificio = edificio_id[# _aa, _bb]
						if tag_edificio_solido[_edificio.index]{
							if not aliados[# _equipo, _edificio.jugador]
								continue
							w = edificio_costo_paso[_edificio.index]
						}
					}
					_nd = d + w
					if _nd < g[# _aa, _bb] or (_nd = g[# _aa, _bb] and _lb < l[# _aa, _bb]){
						g[# _aa, _bb] = _nd
						l[# _aa, _bb] = _lb
						while array_length(_cubos) <= _nd - _d0
							array_push(_cubos, array_create(0, 0))
						array_push(_cubos[_nd - _d0], _aa + _bb * xsize)
					}
				}
			}
			d++
		}
		return d - _d0
	}
}