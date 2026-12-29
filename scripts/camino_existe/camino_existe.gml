function camino_existe(a1, b1, a2, b2, _terrenos_validos, _visitado = control.usable_grid_bool){
	with control{
		var _cola = camino_cola, _idx = 0, a = 0, b = 0, _bmod = 0, j = 0, _pa = 0, _pb = 0, _tx = 48 * a2 + 24 * (b2 & 1), _ty = 14 * b2, _lista = array_create(0, 0), k = 0
		ds_grid_clear(_visitado, false)
		_visitado[# a1, b1] = true
		if a2 = -1{
			_lista = [a1, b1]
			for(k = 0; k < array_length(_lista); k += 2){
				a = _lista[k]
				b = _lista[k + 1]
				_bmod = b & 1
				for(j = 0; j < 6; j++){
					_pa = a + DESFACE_A[_bmod, j]
					_pb = b + DESFACE_B[_bmod, j]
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
			a = _idx mod xsize
			b = _idx div xsize
			if a = a2 and b = b2
				return true
			_bmod = b & 1
			for(j = 0; j < 6; j++){
				_pa = a + DESFACE_A[_bmod, j]
				_pb = b + DESFACE_B[_bmod, j]
				if _pa < 0 or _pb < 0 or _pa >= xsize or _pb >= ysize or _visitado[# _pa, _pb] or not _terrenos_validos[terreno[# _pa, _pb]]
					continue
				_visitado[# _pa, _pb] = true
				ds_priority_add(_cola, _pa + _pb * xsize, point_distance(48 * _pa + 24 * (_pb & 1), 14 * _pb, _tx, _ty))
			}
		}
		return false
	}
}
