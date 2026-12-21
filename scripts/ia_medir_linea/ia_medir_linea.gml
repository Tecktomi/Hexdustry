function ia_medir_linea(a, b){
	with control{
		var _camino = [], _estado = IA_LINEA_MUERTA, i, e, _pos, _valor, _sigue, _rama, _llegan, _conversion
		while a >= 0 and b >= 0 and a < xsize and b < ysize and edificio_bool[# a, b]{
			e = edificio_id[# a, b]
			if e.jugador != JUGADOR_IA
				break
			if e.index = id_nucleo{
				_estado = 1
				break
			}
			if not tag_edificio_cinta[e.index] and e.index != id_selector and e.index != id_enrutador and not tag_edificio_tunel[e.index]
				break
			_valor = ia_mezclable[# a, b]
			if _valor != 0{
				_estado = _valor
				break
			}
			ia_mezclable[# a, b] = IA_LINEA_MUERTA
			array_push(_camino, a, b)
			if e.index = id_enrutador{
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
				_conversion = (_llegan = 1 and array_length(e.outputs) = 2) ? ia_conversion(e, _sigue, _rama) : undefined
				if is_undefined(_conversion) or _estado = IA_LINEA_FIJA
					_estado = IA_LINEA_FIJA
				else{
					_estado++
					ia_conversiones[$ string(a + b * xsize)] = _conversion
				}
				break
			}
			_pos = ia_avanzar(e)
			a = _pos[0]
			b = _pos[1]
		}
		for(i = 0; i < array_length(_camino); i += 2)
			ia_mezclable[# _camino[i], _camino[i + 1]] = _estado
		return _estado
	}
}
