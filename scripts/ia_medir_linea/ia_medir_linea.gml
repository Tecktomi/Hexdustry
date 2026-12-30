function ia_medir_linea(a, b){
	with control{
		var _camino = array_create(0, 0), _estado = IA_LINEA_MUERTA, i = 0, e = null_edificio, _pos = array_create(0, 0), _valor = 0, _sigue = null_edificio, _rama = null_edificio, _llegan = 0
		var ca = 0, cb = 0, dir = 0, _marca = 0, _salida = 0, _giro = 0, _lado = 0, _rss = 0, len = 0, _previo = false, _libre = array_create(0, 0)
		var _cola = array_create(0, array_create(0, 0)), o = null_edificio
		while a >= 0 and b >= 0 and a < xsize and b < ysize and edificio_bool[# a, b]{
			e = edificio_id[# a, b]
			if e.jugador != JUGADOR_IA
				break
			if e.index = id_nucleo{
				_estado = 1
				break
			}
			if not tag_edificio_cinta[e.index] and not tag_edificio_desvio[e.index] and e.index != id_enrutador and not tag_edificio_tunel[e.index]
				break
			_valor = ia_mezclable[# a, b]
			if _valor != 0{
				_estado = _valor
				break
			}
			ia_mezclable[# a, b] = IA_LINEA_MUERTA
			array_push(_camino, a, b)
			if e.index = id_overflow and e.mode{
				_pos = ia_avanzar(e)
				_estado = (ia_medir_linea(_pos[0], _pos[1]) = IA_LINEA_MUERTA) ? IA_LINEA_MUERTA : IA_LINEA_FIJA
				break
			}
			if e.index = id_enrutador and not ia_pegado(e){
				_llegan = 0
				_sigue = null_edificio
				_rama = null_edificio
				for(i = array_length(e.outputs) - 1; i >= 0; i--){
					_valor = ia_medir_linea(e.outputs[i].a, e.outputs[i].b)
					if _valor = IA_LINEA_MUERTA
						_rama = e.outputs[i]
					else{
						_llegan++
						_sigue = e.outputs[i]
						_estado = _valor
					}
				}
				if _llegan = 0
					break
				_valor = _estado
				_estado = IA_LINEA_FIJA
				if _valor = IA_LINEA_FIJA or _llegan > 1 or array_length(e.outputs) != 2
					break
				#region Convertir el enrutador en desvío
					ca = a
					cb = b
					dir = -1
					_marca = ia_grid_camino[# a, b]
					_salida = -1
					_previo = false
					_cola = array_create(0, array_create(5, 0))
					_rss = 0
					if _marca = 0 or (_marca & (_marca - 1)) != 0 or not tag_edificio_cinta[_sigue.index] or not tag_edificio_cinta[_rama.index] or array_length(_rama.inputs) != 1
						break
					for(i = 0; i < 6; i++){
						_pos = next_to(a, b, i)
						if _pos[0] = _sigue.a and _pos[1] = _sigue.b
							dir = i
						if _pos[0] = _rama.a and _pos[1] = _rama.b
							_salida = i
					}
					_giro = (_salida - dir + 6) mod 6
					if dir < 0 or _salida < 0 or _giro = 3
						break
					_lado = (_giro < 3) ? 1 : -1
					if _giro = 2 or _giro = 4{
						_pos = next_to(a, b, dir + 3)
						ca = _pos[0]
						cb = _pos[1]
						if ca < 0 or cb < 0 or ca >= xsize or cb >= ysize or not edificio_bool[# ca, cb]
							break
						o = edificio_id[# ca, cb]
						if o.jugador != JUGADOR_IA or not tag_edificio_cinta[o.index] or o.dir != dir
							break
						_previo = true
						array_push(_cola, [id_cinta_transportadora, dir, a, b, -1])
					}
					else if _sigue.dir = (dir + 2 * _lado + 6) mod 6 or tag_edificio_cinta_reforzada[_sigue.index]
						break
					_libre = ia_desvio_posible(ca, cb, dir, _lado, _rama.dir)
					if is_undefined(_libre) or not ia_sigue_aceptando(_rama)
						break
					while (_marca & (1 << _rss)) = 0
						_rss++
					array_push(_cola, [id_enrutador, dir, _rama.a, _rama.b, _rss], [id_selector, dir, ca, cb, _rss])
					ia_conversiones[$ string(a + b * xsize)] = {cola : _cola, previo : _previo, a : ca, b : cb, sigue_a : _sigue.a, sigue_b : _sigue.b}
					_estado = _valor + 1
				#endregion
				break
			}
			_pos = ia_avanzar(e)
			a = _pos[0]
			b = _pos[1]
		}
		len = array_length(_camino)
		for(i = 0; i < len; i += 2)
			ia_mezclable[# _camino[i], _camino[i + 1]] = _estado
		return _estado
	}
}