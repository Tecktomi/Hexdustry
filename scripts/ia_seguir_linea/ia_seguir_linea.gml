function ia_seguir_linea(a, b, _enrutadores, _visitado = {}){
	with control{
		var _camino = [], _k, _j, _e, _v, _x, _y, _resto, _clave, _previo, _pos
		for(_k = xsize * ysize; _k > 0; _k--){
			if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
				return []
			_clave = string(a + b * xsize)
			_previo = _visitado[$ _clave]
			if not is_undefined(_previo) and _previo >= _enrutadores
				return []
			_visitado[$ _clave] = _enrutadores
			_e = edificio_id[# a, b]
			if _e.jugador != JUGADOR_IA
				return []
			if _e.index = id_nucleo
				return _camino
			if _e.index = id_enrutador{
				if _enrutadores <= 0
					return []
				for(_j = 0; _j < 6; _j++){
					_pos = ia_saltar_cruces(a, b, _j)
					_x = _pos[0]
					_y = _pos[1]
					if _x < 0 or _y < 0 or _x >= xsize or _y >= ysize or not edificio_bool[# _x, _y]
						continue
					_v = edificio_id[# _x, _y]
					if _v.jugador != JUGADOR_IA
						continue
					if _v.index = id_nucleo
						return _camino
					if not (tag_edificio_cinta[_v.index] or _v.index = id_enrutador) or (tag_edificio_cinta[_v.index] and _v.dir = (_j + 3) mod 6)
						continue
					_resto = ia_seguir_linea(_x, _y, _enrutadores - 1, _visitado)
					if array_length(_resto) > 0
						return array_concat(_camino, _resto)
				}
				return []
			}
			if not tag_edificio_cinta[_e.index]
				return []
			array_push(_camino, a, b)
			_pos = ia_saltar_cruces(a, b, _e.dir)
			a = _pos[0]
			b = _pos[1]
		}
		return []
	}
}
