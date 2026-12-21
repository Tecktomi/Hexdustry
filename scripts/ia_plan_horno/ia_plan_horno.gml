function ia_plan_horno(_ore, _rss, _producto, _tiles_usados){
	with control{
		var _carbon = ia_find_rss(ido_carbon, _tiles_usados, false), _distances = usable_grid_real, _fuente, _mena, _fa, _fb, _ruta, _dis, _sig, _ma, _mb, _j, _k, _h, _aa, _bb, _cola, _ha = -1, _hb = -1, _hd = 0, _celdas, _vecinos, _puertos = [], _bloqueados = [], _i, _sa = -1, _sb = -1, _min = infinity, _puntas = 0, _contactos, _ok, _usa_mena = false, _junto, _marcados = [], _carbon_pegado, _mena_pegada = false
		if not _carbon.flag
			return false
		_tiles_usados[# _carbon.a, _carbon.b] = true
		ds_grid_clear(_distances, infinity)
		_fuente = ia_camino_recurso(_carbon.a, _carbon.b, [_rss], _distances, IA_HORNO_DISTANCIA)
		if _fuente.done and not _tiles_usados[# _fuente.salida_a, _fuente.salida_b]{
			_fa = _fuente.salida_a
			_fb = _fuente.salida_b
		}
		else{
			if _fuente.done
				array_pop(ia_build_queue)
			_mena = ia_find_rss(_ore, _tiles_usados, false)
			if not _mena.flag
				return false
			_usa_mena = true
			_fa = _mena.a
			_fb = _mena.b
		}
		_tiles_usados[# _carbon.a, _carbon.b] = false
		_ruta = ia_bfs([_fa, _fb], [_carbon.a, _carbon.b], _tiles_usados, terreno_cinta, IA_HORNO_RUTA_MAX)
		_tiles_usados[# _carbon.a, _carbon.b] = true
		_tiles_usados[# _fa, _fb] = true
		_ma = clamp(xytoa(floor((pre_abtox[# _fa + 1, _fb + 1] + pre_abtox[# _carbon.a + 1, _carbon.b + 1]) / 2), floor((pre_abtoy[# _fa + 1, _fb + 1] + pre_abtoy[# _carbon.a + 1, _carbon.b + 1]) / 2)), 0, xsize - 1)
		_mb = clamp(xytob(floor((pre_abtox[# _fa + 1, _fb + 1] + pre_abtox[# _carbon.a + 1, _carbon.b + 1]) / 2), floor((pre_abtoy[# _fa + 1, _fb + 1] + pre_abtoy[# _carbon.a + 1, _carbon.b + 1]) / 2)), 0, ysize - 1)
		if _ruta.done{
			_ma = _fa
			_mb = _fb
			_dis = _ruta.bfs[# _ma, _mb]
			repeat(floor(_dis / 2)){
				_sig = -1
				for(_j = 0; _j < 6; _j++){
					_aa = _ma + DESFACE_A[_mb & 1, _j]
					_bb = _mb + DESFACE_B[_mb & 1, _j]
					if _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and _ruta.bfs[# _aa, _bb] < _dis{
						_dis = _ruta.bfs[# _aa, _bb]
						_sig = _j
					}
				}
				if _sig < 0
					break
				_aa = _ma + DESFACE_A[_mb & 1, _sig]
				_mb = _mb + DESFACE_B[_mb & 1, _sig]
				_ma = _aa
			}
		}
		ds_grid_destroy(_ruta.bfs)
		ds_grid_clear(_distances, 0)
		_distances[# _ma, _mb] = 1
		_cola = [_ma, _mb]
		for(_k = 0; _k < array_length(_cola) and _k < 2 * IA_HORNO_BUSQUEDA and _ha < 0; _k += 2){
			for(_h = 0; _h < 2 and _ha < 0; _h++)
				if ia_horno_libre(_cola[_k], _cola[_k + 1], _h, _tiles_usados) and ia_contactos(_carbon.a, _carbon.b, get_size(_cola[_k], _cola[_k + 1], _h, edificio_size[id_horno])) < 2 and ia_contactos(_fa, _fb, get_size(_cola[_k], _cola[_k + 1], _h, edificio_size[id_horno])) < 2{
					_ha = _cola[_k]
					_hb = _cola[_k + 1]
					_hd = _h
				}
			for(_j = 0; _j < 6; _j++){
				_aa = _cola[_k] + DESFACE_A[_cola[_k + 1] & 1, _j]
				_bb = _cola[_k + 1] + DESFACE_B[_cola[_k + 1] & 1, _j]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or _distances[# _aa, _bb] != 0 or edificio_bool[# _aa, _bb] or not terreno_caminable[terreno[# _aa, _bb]]
					continue
				_distances[# _aa, _bb] = 1
				array_push(_cola, _aa, _bb)
			}
		}
		if _ha < 0
			return false
		array_push(ia_build_queue, [id_horno, _hd, _ha, _hb])
		_celdas = get_size(_ha, _hb, _hd, edificio_size[id_horno])
		for(_i = 0; _i < array_length(_celdas); _i += 2)
			_tiles_usados[# _celdas[_i], _celdas[_i + 1]] = true
		_tiles_usados[# _carbon.a, _carbon.b] = false
		_tiles_usados[# _fa, _fb] = false
		_carbon_pegado = ia_celdas_tocan(get_size(_carbon.ta, _carbon.tb, _carbon.dir, edificio_size[id_taladro]), _celdas)
		_junto = get_arround(_carbon.ta, _carbon.tb, _carbon.dir, edificio_size[id_taladro])
		if _usa_mena{
			_mena_pegada = ia_celdas_tocan(get_size(_mena.ta, _mena.tb, _mena.dir, edificio_size[id_taladro]), _celdas)
			_junto = array_concat(_junto, get_arround(_mena.ta, _mena.tb, _mena.dir, edificio_size[id_taladro]))
		}
		_vecinos = get_arround(_ha, _hb, _hd, edificio_size[id_horno])
		for(_i = 0; _i < array_length(_vecinos); _i += 2)
			if not _tiles_usados[# _vecinos[_i], _vecinos[_i + 1]] and terreno_cinta[terreno[# _vecinos[_i], _vecinos[_i + 1]]]{
				array_push(_puertos, _vecinos[_i], _vecinos[_i + 1])
				if ia_contactos(_vecinos[_i], _vecinos[_i + 1], _celdas) = 1
					_puntas++
			}
		for(_i = 0; _i < array_length(_puertos); _i += 2){
			_contactos = ia_contactos(_puertos[_i], _puertos[_i + 1], _celdas)
			if (_contactos > 1 or _puntas > 2) and ia_grid_real[# _puertos[_i], _puertos[_i + 1]] + (_contactos > 1 ? 0 : xsize * ysize) < _min and not (_puertos[_i] = _carbon.a and _puertos[_i + 1] = _carbon.b) and not (_puertos[_i] = _fa and _puertos[_i + 1] = _fb) and not check_tile_usado(_puertos[_i], _puertos[_i + 1], _junto){
				_min = ia_grid_real[# _puertos[_i], _puertos[_i + 1]] + (_contactos > 1 ? 0 : xsize * ysize)
				_sa = _puertos[_i]
				_sb = _puertos[_i + 1]
			}
		}
		if _sa < 0
			return false
		for(_i = 0; _i < array_length(_puertos); _i += 2)
			if not (_puertos[_i] = _sa and _puertos[_i + 1] = _sb){
				_tiles_usados[# _puertos[_i], _puertos[_i + 1]] = true
				array_push(_bloqueados, _puertos[_i], _puertos[_i + 1])
			}
		_tiles_usados[# _carbon.a, _carbon.b] = true
		_tiles_usados[# _fa, _fb] = true
		for(_i = 0; _i < array_length(_junto); _i += 2)
			if _junto[_i] >= 0 and _junto[_i + 1] >= 0 and _junto[_i] < xsize and _junto[_i + 1] < ysize and not _tiles_usados[# _junto[_i], _junto[_i + 1]]{
				_tiles_usados[# _junto[_i], _junto[_i + 1]] = true
				array_push(_marcados, _junto[_i], _junto[_i + 1])
			}
		array_push(ia_build_queue, [-1, _producto])
		_ok = ia_camino_nucleo(_sa, _sb, _producto, _tiles_usados)
		for(_i = 0; _i < array_length(_bloqueados); _i += 2)
			_tiles_usados[# _bloqueados[_i], _bloqueados[_i + 1]] = false
		for(_i = 0; _i < array_length(_marcados); _i += 2)
			_tiles_usados[# _marcados[_i], _marcados[_i + 1]] = false
		_tiles_usados[# _carbon.a, _carbon.b] = false
		if not _ok
			return false
		array_push(ia_build_queue, [-1, -1])
		if not _carbon_pegado and not ia_conectar_horno(_carbon.a, _carbon.b, _puertos, _celdas, _tiles_usados, idr_carbon)
			return false
		_tiles_usados[# _fa, _fb] = false
		if _usa_mena and _mena_pegada
			return true
		return ia_conectar_horno(_fa, _fb, _puertos, _celdas, _tiles_usados, _rss)
	}
}
