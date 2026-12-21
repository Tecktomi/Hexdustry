function ia_seguir_linea(a, b, _enrutadores, _visitado = {}){
	with control{
		var _camino = [], _k, _j, _e, _v, _resto, _clave, _previo, _pos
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
				for(_j = 0; _j < array_length(_e.outputs); _j++){
					_v = _e.outputs[_j]
					if _v.index = id_nucleo
						return _camino
					_resto = ia_seguir_linea(_v.a, _v.b, _enrutadores - 1, _visitado)
					if array_length(_resto) > 0
						return array_concat(_camino, _resto)
				}
				return []
			}
			if tag_edificio_cinta[_e.index]
				array_push(_camino, a, b)
			else if _e.index != id_selector and not tag_edificio_tunel[_e.index]
				return []
			_pos = ia_avanzar(_e)
			a = _pos[0]
			b = _pos[1]
		}
		return []
	}
}
