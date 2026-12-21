function ia_conversion(edificio, _sigue, _rama){
	with control{
		var a = edificio.a, b = edificio.b, _marca = ia_grid_camino[# a, b], i, _pos, dir = -1, _salida = -1, _giro, _lado, _previo = false, e, _libre, _cola = [], _rss = 0
		if _marca = 0 or (_marca & (_marca - 1)) != 0 or not tag_edificio_cinta[_sigue.index] or not tag_edificio_cinta[_rama.index] or array_length(_rama.inputs) != 1
			return undefined
		for(i = 0; i < 6; i++){
			_pos = next_to(a, b, i)
			if _pos[0] = _sigue.a and _pos[1] = _sigue.b
				dir = i
			if _pos[0] = _rama.a and _pos[1] = _rama.b
				_salida = i
		}
		if dir < 0 or _salida < 0
			return undefined
		_giro = (_salida - dir + 6) mod 6
		if _giro = 3
			return undefined
		_lado = (_giro < 3) ? 1 : -1
		if _giro = 2 or _giro = 4{
			_pos = next_to(a, b, dir + 3)
			if _pos[0] < 0 or _pos[1] < 0 or _pos[0] >= xsize or _pos[1] >= ysize or not edificio_bool[# _pos[0], _pos[1]]
				return undefined
			e = edificio_id[# _pos[0], _pos[1]]
			if e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index] or e.dir != dir
				return undefined
			_previo = true
			array_push(_cola, [id_cinta_transportadora, dir, a, b, -1])
			a = _pos[0]
			b = _pos[1]
		}
		else if _sigue.dir = (dir + 2 * _lado + 6) mod 6
			return undefined
		_libre = ia_desvio_posible(a, b, dir, _lado, _rama.dir)
		if is_undefined(_libre)
			return undefined
		while (_marca & (1 << _rss)) = 0
			_rss++
		array_push(_cola, [id_enrutador, dir, _rama.a, _rama.b, _rss], [id_selector, dir, a, b, _rss])
		return {cola : _cola, libre : _libre, previo : _previo, a : a, b : b, sigue_a : _sigue.a, sigue_b : _sigue.b}
	}
}
