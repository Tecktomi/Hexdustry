function camino_existe(a1, b1, a2, b2, _terrenos_validos, _visitado = control.usable_grid_bool){
	with control{
		var _cola = camino_cola, _idx, _a, _b, _bmod, _j, _pa, _pb, _tx = 48 * a2 + 24 * (b2 & 1), _ty = 14 * b2, _lista, _k
		ds_grid_clear(_visitado, false)
		_visitado[# a1, b1] = true
		if a2 = -1{
			_lista = [a1, b1]
			for(_k = 0; _k < array_length(_lista); _k += 2){
				_a = _lista[_k]
				_b = _lista[_k + 1]
				_bmod = _b & 1
				for(_j = 0; _j < 6; _j++){
					_pa = _a + DESFACE_A[_bmod, _j]
					_pb = _b + DESFACE_B[_bmod, _j]
					if _pa < 0 or _pb < 0 or _pa >= xsize or _pb >= ysize or _visitado[# _pa, _pb] or not _terrenos_validos[terreno[# _pa, _pb]]
						continue
					_visitado[# _pa, _pb] = true
					array_push(_lista, _pa, _pb)
				}
			}
			return false
		}
		ds_priority_clear(_cola)
		ds_priority_add(_cola, a1 + b1 * xsize, 0)
		while not ds_priority_empty(_cola){
			_idx = ds_priority_delete_min(_cola)
			_a = _idx mod xsize
			_b = _idx div xsize
			if _a = a2 and _b = b2
				return true
			_bmod = _b & 1
			for(_j = 0; _j < 6; _j++){
				_pa = _a + DESFACE_A[_bmod, _j]
				_pb = _b + DESFACE_B[_bmod, _j]
				if _pa < 0 or _pb < 0 or _pa >= xsize or _pb >= ysize or _visitado[# _pa, _pb] or not _terrenos_validos[terreno[# _pa, _pb]]
					continue
				_visitado[# _pa, _pb] = true
				ds_priority_add(_cola, _pa + _pb * xsize, point_distance(48 * _pa + 24 * (_pb & 1), 14 * _pb, _tx, _ty))
			}
		}
		return false
	}
}
