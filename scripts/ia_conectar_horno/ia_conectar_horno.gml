function ia_conectar_horno(origen_a, origen_b, _puertos, _celdas, _tiles_usados, _rss = -1){
	with control{
		var _i, _j, _k, _p = -1, _min = infinity, _d, _pa, _pb, _aa, _bb, _bloqueados = [], _struct, _ok = false
		for(_i = 0; _i < array_length(_puertos); _i += 2){
			if _tiles_usados[# _puertos[_i], _puertos[_i + 1]] or ia_contactos(_puertos[_i], _puertos[_i + 1], _celdas) != 1
				continue
			_d = point_distance(pre_abtox[# origen_a + 1, origen_b + 1], pre_abtoy[# origen_a + 1, origen_b + 1], pre_abtox[# _puertos[_i] + 1, _puertos[_i + 1] + 1], pre_abtoy[# _puertos[_i] + 1, _puertos[_i + 1] + 1])
			if _d < _min{
				_min = _d
				_p = _i
			}
		}
		if _p < 0
			return false
		_pa = _puertos[_p]
		_pb = _puertos[_p + 1]
		for(_i = 0; _i < array_length(_puertos); _i += 2)
			if _i != _p and not _tiles_usados[# _puertos[_i], _puertos[_i + 1]]{
				_tiles_usados[# _puertos[_i], _puertos[_i + 1]] = true
				array_push(_bloqueados, _puertos[_i], _puertos[_i + 1])
			}
		_struct = ia_bfs([origen_a, origen_b], [_pa, _pb], _tiles_usados, terreno_cinta, IA_BFS_MAX, _rss)
		if _struct.done
			_ok = ia_camino_atob(origen_a, origen_b, _pa, _pb, _struct.bfs, _tiles_usados)
		ds_grid_destroy(_struct.bfs)
		for(_i = 0; _i < array_length(_bloqueados); _i += 2)
			_tiles_usados[# _bloqueados[_i], _bloqueados[_i + 1]] = false
		if not _ok
			return false
		for(_j = 0; _j < 6; _j++){
			_aa = _pa + DESFACE_A[_pb & 1, _j]
			_bb = _pb + DESFACE_B[_pb & 1, _j]
			for(_k = 0; _k < array_length(_celdas); _k += 2)
				if _celdas[_k] = _aa and _celdas[_k + 1] = _bb{
					array_push(ia_build_queue, [id_cinta_transportadora, _j, _pa, _pb])
					_tiles_usados[# _pa, _pb] = true
					return true
				}
		}
		return false
	}
}