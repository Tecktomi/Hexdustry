function ia_plan_mejorar(_tiles_usados){
	with control{
		var _taladros = edificios_jugador_index[JUGADOR_IA, id_taladro], _i, _j, _k, _t, _o, _e, _camino, _llenas, _total, _n, _objetivo, _corte, _mejor = null_edificio, _mejor_n = 0
		if ia_temporizador = 0 and jugador_recursos[JUGADOR_IA, idr_bronce] < 1
			return false
		if ++ia_temporizador > IA_TEMPORIZADOR{
			ia_temporizador = 0
			return false
		}
		for(_i = array_length(_taladros) - 1; _i >= 0; _i--){
			_t = _taladros[_i]
			for(_j = array_length(_t.outputs) - 1; _j >= 0; _j--){
				_o = _t.outputs[_j]
				if _o.jugador != JUGADOR_IA or not tag_edificio_cinta[_o.index] or _tiles_usados[# _o.a, _o.b]
					continue
				_camino = ia_seguir_linea(_o.a, _o.b, IA_ENRUTADORES_MAX)
				_objetivo = null_edificio
				_corte = false
				_llenas = 0
				_total = 0
				_n = 0
				for(_k = array_length(_camino) - 1; _k >= 0; _k--){
					_e = _camino[_k]
					_tiles_usados[# _e.a, _e.b] = true
					if _e.index != id_cinta_transportadora{
						if array_length(_e.inputs) > 1 and _objetivo = null_edificio
							_corte = true
						continue
					}
					if _objetivo = null_edificio and not _corte
						_objetivo = _e
					_total++
					if _e.carga_total >= edificio_carga_max[_e.index]
						_llenas++
					if _llenas >= IA_SATURACION * _total
						_n = _total
				}
				if _objetivo != null_edificio and _n >= IA_SATURACION_MIN and _n > _mejor_n{
					_mejor = _objetivo
					_mejor_n = _n
				}
			}
		}
		if _mejor = null_edificio{
			ia_temporizador = 0
			return false
		}
		construir(id_cinta_rapida, _mejor.dir, _mejor.a, _mejor.b,,, JUGADOR_IA)
		return true
	}
}
