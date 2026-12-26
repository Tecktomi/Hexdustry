function ia_evaluar_linea(_camino){
	with control{
		var k, e, a, b, _objetivo = -1, _corte = false, _llenas = 0, _total = 0, n = 0
		for(k = array_length(_camino) - 2; k >= 0; k -= 2){
			a = _camino[k]
			b = _camino[k + 1]
			if not edificio_bool[# a, b]
				return [-1, 0]
			e = edificio_id[# a, b]
			if e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index]
				return [-1, 0]
			if tag_edificio_cinta_veloz[e.index]{
				if array_length(e.inputs) > 1 and _objetivo < 0
					_corte = true
				continue
			}
			if _objetivo < 0 and not _corte
				_objetivo = k
			_total++
			if e.carga_total >= edificio_carga_max[e.index]
				_llenas++
			if _llenas >= IA_SATURACION * _total
				n = _total
		}
		return [_objetivo, n]
	}
}
