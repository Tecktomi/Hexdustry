function ia_red_floja(){
	with control{
		var i, j, r, e, _pide, _produce, _mayor, _peor = IA_RED_MINIMA, _res = {edificio : null_edificio, falta : 0}
		var len_redes = array_length(redes)
		for(i = 0; i < len_redes; i++){
			r = redes[i]
			if array_length(r.edificios) = 0 or r.edificios[0].jugador != JUGADOR_IA
				continue
			_pide = 0
			_mayor = null_edificio
			var len_edificios = array_length(r.edificios)
			for(j = 0; j < len_edificios; j++){
				e = r.edificios[j]
				if edificio_energia_consumo[e.index] <= 0
					continue
				_pide += edificio_energia_consumo[e.index]
				if _mayor = null_edificio or edificio_energia_consumo[e.index] > edificio_energia_consumo[_mayor.index]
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
