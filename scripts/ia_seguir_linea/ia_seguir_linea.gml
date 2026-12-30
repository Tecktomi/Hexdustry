function ia_seguir_linea(a, b, _enrutadores, _marca = ia_nueva_marca()){
	with control{
		var _camino = array_create(0, 0), k = 0, j = 0, e = null_edificio, v = null_edificio, _resto = array_create(0, 0), _pos = array_create(0, 0)
		var len = 0
		for(k = xsize * ysize; k > 0; k--){
			if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b] or ia_visitas[# a, b] >= _marca + _enrutadores
				return array_create(0, 0)
			ia_visitas[# a, b] = _marca + _enrutadores
			e = edificio_id[# a, b]
			if e.jugador != JUGADOR_IA
				return array_create(0, 0)
			if e.index = id_nucleo
				return _camino
			if e.index = id_enrutador and not ia_pegado(e){
				if _enrutadores <= 0
					return array_create(0, 0)
				len = array_length(e.outputs)
				for(j = 0; j < len; j++){
					v = e.outputs[j]
					if v.index = id_nucleo
						return _camino
					_resto = ia_seguir_linea(v.a, v.b, _enrutadores - 1, _marca)
					if array_length(_resto) > 0
						return array_concat(_camino, _resto)
				}
				return array_create(0, 0)
			}
			if tag_edificio_cinta[e.index]
				array_push(_camino, a, b)
			else if not tag_edificio_desvio[e.index] and e.index != id_enrutador and not tag_edificio_tunel[e.index]
				return array_create(0, 0)
			_pos = ia_avanzar(e)
			a = _pos[0]
			b = _pos[1]
		}
		return array_create(0, 0)
	}
}
