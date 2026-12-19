function ia_elegir_linea(_tiles_usados){
	with control{
		var _taladros = edificios_jugador_index[JUGADOR_IA, id_taladro], _i, _j, _k, _t, _o, _camino, _eval, _mejor = [], _mejor_n = 0
		for(_i = array_length(_taladros) - 1; _i >= 0; _i--){
			_t = _taladros[_i]
			for(_j = array_length(_t.outputs) - 1; _j >= 0; _j--){
				_o = _t.outputs[_j]
				if _o.jugador != JUGADOR_IA or not tag_edificio_cinta[_o.index] or _tiles_usados[# _o.a, _o.b]
					continue
				_camino = ia_seguir_linea(_o.a, _o.b, IA_ENRUTADORES_MAX)
				for(_k = 0; _k < array_length(_camino); _k += 2)
					_tiles_usados[# _camino[_k], _camino[_k + 1]] = true
				_eval = ia_evaluar_linea(_camino)
				if _eval[0] >= 0 and _eval[1] >= IA_SATURACION_MIN and _eval[1] > _mejor_n{
					_mejor = _camino
					_mejor_n = _eval[1]
				}
			}
		}
		return _mejor
	}
}
