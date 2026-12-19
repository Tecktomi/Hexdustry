function ia_seguir_linea(a, b, _enrutadores){
	with control{
		var _camino = [], _k, _j, _e, _v, _d, _aa, _x, _y, _resto
		for(_k = xsize * ysize; _k > 0; _k--){
			if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
				return []
			_e = edificio_id[# a, b]
			if _e.jugador != JUGADOR_IA
				return []
			if _e.index = id_nucleo
				return _camino
			if _e.index = id_enrutador{
				if _enrutadores <= 0
					return []
				for(_j = 0; _j < 6; _j++){
					_x = a + DESFACE_A[b & 1, _j]
					_y = b + DESFACE_B[b & 1, _j]
					if _x < 0 or _y < 0 or _x >= xsize or _y >= ysize or not edificio_bool[# _x, _y]
						continue
					_v = edificio_id[# _x, _y]
					if _v.jugador != JUGADOR_IA
						continue
					if _v.index = id_nucleo
						return _camino
					if not tag_edificio_cinta[_v.index] or _v.dir = (_j + 3) mod 6
						continue
					_resto = ia_seguir_linea(_x, _y, _enrutadores - 1)
					if array_length(_resto) > 0
						return array_concat(_camino, _resto)
				}
				return []
			}
			if not tag_edificio_cinta[_e.index]
				return []
			array_push(_camino, a, b)
			_d = _e.dir
			do{
				_aa = a + DESFACE_A[b & 1, _d]
				b = b + DESFACE_B[b & 1, _d]
				a = _aa
			} until a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b] or edificio_id[# a, b].index != id_cruce
		}
		return []
	}
}
