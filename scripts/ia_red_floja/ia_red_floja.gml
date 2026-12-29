function ia_red_floja(){
	with control{
		var i = 0, j = 0, r = null_red, e = null_edificio, _pide = 0, _produce = 0, _mayor = null_edificio, _peor = IA_RED_MINIMA, _res = {edificio : null_edificio, falta : 0}
		var len = array_length(redes)
		var len_2 = 0
		for(i = 0; i < len; i++){
			r = redes[i]
			if array_length(r.edificios) = 0 or r.edificios[0].jugador != JUGADOR_IA
				continue
			_pide = 0
			_mayor = null_edificio
			len_2 = array_length(r.edificios)
			for(j = 0; j < len_2; j++){
				e = r.edificios[j]
				if ia_consumo[e.index] <= 0
					continue
				_pide += ia_consumo[e.index]
				if _mayor = null_edificio or ia_consumo[e.index] > ia_consumo[_mayor.index]
					_mayor = e
			}
			_produce = red_produccion(r)
			if _pide > 0 and _produce / _pide < _peor{
				_peor = _produce / _pide
				_res = {edificio : _mayor, falta : _pide - _produce}
			}
		}
		return _res
	}
}
