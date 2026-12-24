function ia_evaluar_linea(_camino){
	with control{
		var _k, _e, _a, _b, _objetivo = -1, _corte = false, _llenas = 0, _total = 0, _n = 0
		for(_k = array_length(_camino) - 2; _k >= 0; _k -= 2){
			_a = _camino[_k]
			_b = _camino[_k + 1]
			if not edificio_bool[# _a, _b]
				return [-1, 0]
			_e = edificio_id[# _a, _b]
			if _e.jugador != JUGADOR_IA or not tag_edificio_cinta[_e.index]
				return [-1, 0]
			if in(_e.index, id_cinta_rapida, id_cinta_rapida_reforzada){
				if array_length(_e.inputs) > 1 and _objetivo < 0
					_corte = true
				continue
			}
			if _objetivo < 0 and not _corte
				_objetivo = _k
			_total++
			if _e.carga_total >= edificio_carga_max[_e.index]
				_llenas++
			if _llenas >= IA_SATURACION * _total
				_n = _total
		}
		return [_objetivo, _n]
	}
}
