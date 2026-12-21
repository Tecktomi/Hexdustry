function ia_marcar_mezclables(){
	with control{
		var _cintas = array_concat(edificios_jugador_index[JUGADOR_IA, id_cinta_transportadora], edificios_jugador_index[JUGADOR_IA, id_cinta_rapida]), _i, _k, _e, _camino, _a, _b, _v, _estado, _pos
		ds_grid_clear(ia_mezclable, 0)
		for(_i = array_length(_cintas) - 1; _i >= 0; _i--){
			_e = _cintas[_i]
			if ia_mezclable[# _e.a, _e.b] != 0
				continue
			_camino = []
			_a = _e.a
			_b = _e.b
			_estado = 2
			for(_k = xsize * ysize; _k > 0; _k--){
				_v = ia_mezclable[# _a, _b]
				if _v = 1 or _v = 2{
					_estado = _v
					break
				}
				if _v = 3
					break
				ia_mezclable[# _a, _b] = 3
				array_push(_camino, _a, _b)
				_pos = ia_saltar_cruces(_a, _b, edificio_id[# _a, _b].dir)
				_a = _pos[0]
				_b = _pos[1]
				if _a < 0 or _b < 0 or _a >= xsize or _b >= ysize or not edificio_bool[# _a, _b]
					break
				_e = edificio_id[# _a, _b]
				if _e.jugador = JUGADOR_IA and _e.index = id_nucleo{
					_estado = 1
					break
				}
				if _e.jugador != JUGADOR_IA or not tag_edificio_cinta[_e.index]
					break
			}
			for(_k = 0; _k < array_length(_camino); _k += 2)
				ia_mezclable[# _camino[_k], _camino[_k + 1]] = _estado
		}
	}
}