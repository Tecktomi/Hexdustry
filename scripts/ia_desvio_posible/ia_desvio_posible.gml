function ia_desvio_posible(a, b, dir, _lado, _salida){
	with control{
		var _lateral = (dir + _lado + 6) mod 6, _otra = 0, _pos = next_to(a, b, _lateral), aa = _pos[0], bb = _pos[1], i = 0, j = 0, e = null_edificio
		if _salida != dir and _salida != _lateral
			return undefined
		_otra = (_salida = dir) ? _lateral : dir
		if not ia_aislado(a, b, dir - _lado) or not ia_aislado(aa, bb, _otra)
			return undefined
		for(i = 2; i < 5; i++){
			j = (dir + i) mod 6
			_pos = ia_saltar_cruces(aa, bb, j)
			if (_pos[0] = a and _pos[1] = b) or _pos[0] < 0 or _pos[1] < 0 or _pos[0] >= xsize or _pos[1] >= ysize or not edificio_bool[# _pos[0], _pos[1]]
				continue
			e = edificio_id[# _pos[0], _pos[1]]
			if tag_edificio_cinta[e.index] and e.dir = (j + 3) mod 6
				return undefined
		}
		return next_to(aa, bb, _otra)
	}
}
