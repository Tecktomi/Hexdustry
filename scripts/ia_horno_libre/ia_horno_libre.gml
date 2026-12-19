function ia_horno_libre(a, b, dir, _tiles_usados){
	with control{
		if not check_colision(a, b, id_horno, dir) or not ia_permitido(id_horno, dir, a, b)
			return false
		var _celdas = get_size(a, b, dir, edificio_size[id_horno]), _vecinos = get_arround(a, b, dir, edificio_size[id_horno]), _i, _aa, _bb, _libres = 0, _puntas = 0
		for(_i = 0; _i < array_length(_celdas); _i += 2)
			if _tiles_usados[# _celdas[_i], _celdas[_i + 1]] or is_infinity(ia_grid_real[# _celdas[_i], _celdas[_i + 1]])
				return false
		for(_i = 0; _i < array_length(_vecinos); _i += 2){
			_aa = _vecinos[_i]
			_bb = _vecinos[_i + 1]
			if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or edificio_bool[# _aa, _bb] or ia_junto_horno[# _aa, _bb]
				return false
			if not _tiles_usados[# _aa, _bb] and terreno_cinta[terreno[# _aa, _bb]]{
				_libres++
				if ia_contactos_horno(_aa, _bb, _celdas) = 1
					_puntas++
			}
		}
		return _libres >= 3 and _puntas >= 2
	}
}