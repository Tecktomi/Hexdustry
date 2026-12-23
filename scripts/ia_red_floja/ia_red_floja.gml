function ia_red_floja(){
	with control{
		var i, j, r, e, _pide, _mayor, _peor = IA_RED_MINIMA, _res = {edificio : null_edificio, falta : 0}
		for(i = 0; i < array_length(redes); i++){
			r = redes[i]
			if array_length(r.edificios) = 0 or r.edificios[0].jugador != JUGADOR_IA
				continue
			_pide = 0
			_mayor = null_edificio
			for(j = 0; j < array_length(r.edificios); j++){
				e = r.edificios[j]
				if edificio_energia_consumo[e.index] <= 0
					continue
				_pide += edificio_energia_consumo[e.index]
				if _mayor = null_edificio or edificio_energia_consumo[e.index] > edificio_energia_consumo[_mayor.index]
					_mayor = e
			}
			if _pide > 0 and r.generacion / _pide < _peor{
				_peor = r.generacion / _pide
				_res = {edificio : _mayor, falta : _pide - r.generacion}
			}
		}
		return _res
	}
}
