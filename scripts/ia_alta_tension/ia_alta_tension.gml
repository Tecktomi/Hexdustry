function ia_alta_tension(_fuentes, _index, _dir, a, b, _tiles_usados, _tope){
	with control{
		var _cx = 0, _cy = 0, _inicio = 0, _min = 0, _cerca = -1, h = 0, i = 0, len = 0, _previa = false, _ok = true, _nueva = false, _centro = array_create(0, 0)
		var _lista = array_create(0, null_edificio), _ta = array_create(0, 0), e = null_edificio, _tb = undefined
		if not array_contains(ia_tacticas, id_torre_de_alta_tension) or not ia_desbloqueado(id_torre_de_alta_tension)
			return false
		_centro = edificio_centro(_index, _dir, a, b)
		_cx = _centro[0]
		_cy = _centro[1]
		_inicio = array_length(ia_build_queue)
		_lista = edificios_jugador_index[JUGADOR_IA, id_torre_de_alta_tension]
		_min = IA_ALTA_CERCA
		len = array_length(edificio_precio_id[id_torre_de_alta_tension])
		for(i = 0; i < len; i++)
			if jugador_recursos[JUGADOR_IA, edificio_precio_id[id_torre_de_alta_tension, i]] < 2 * equipo_precio_num[JUGADOR_IA][id_torre_de_alta_tension, i]
				return false
		ds_grid_copy(ia_tiles_alta, _tiles_usados)
		#region Usar una torre cercana o buscar sitio para una nueva
			for(i = array_length(_lista) - 1; i >= 0; i--){
				e = _lista[i]
				h = point_distance(e.center_x, e.center_y, _cx, _cy)
				if h < _min{
					_min = h
					_tb = [e.a, e.b, e.center_x, e.center_y, false]
				}
			}
			_nueva = is_undefined(_tb)
			if _nueva
				_tb = ia_sitio_alta(_cx, _cy, _cx, _cy, _tiles_usados)
			if is_undefined(_tb)
				return false
			if _nueva
				ia_marcar_celdas(get_size(_tb[0], _tb[1], _tb[5], edificio_size[id_torre_de_alta_tension]), _tiles_usados, true)
		#endregion
		#region Poner el otro extremo cerca de la red de origen
			_min = infinity
			for(i = array_length(_fuentes) - 5; i >= 0; i -= 5){
				h = point_distance(_fuentes[i + 2], _fuentes[i + 3], _tb[2], _tb[3])
				_previa = _previa or (h < TORRE_TENSION_RANGE and edificio_bool[# _fuentes[i], _fuentes[i + 1]] and edificio_id[# _fuentes[i], _fuentes[i + 1]].index = id_torre_de_alta_tension)
				if h < _min{
					_min = h
					_cerca = i
				}
			}
			if not _previa{
				h = min(1, (TORRE_TENSION_RANGE - IA_ALTA_MARGEN) / max(1, _min))
				_ta = ia_sitio_alta(lerp(_tb[2], _fuentes[_cerca + 2], h), lerp(_tb[3], _fuentes[_cerca + 3], h), _tb[2], _tb[3], _tiles_usados)
				_ok = not is_undefined(_ta)
				if _ok{
					ia_marcar_celdas(get_size(_ta[0], _ta[1], _ta[5], edificio_size[id_torre_de_alta_tension]), _tiles_usados, true)
					array_push(ia_build_queue, [id_torre_de_alta_tension, _ta[5], _ta[0], _ta[1]])
					_ok = ia_cables(_fuentes, id_torre_de_alta_tension, _ta[5], _ta[0], _ta[1], _tiles_usados, IA_ALTA_NO)
				}
			}
		#endregion
		if _ok{
			if _nueva
				array_push(ia_build_queue, [id_torre_de_alta_tension, _tb[5], _tb[0], _tb[1]])
			_ok = ia_cables([_tb[0], _tb[1], _tb[2], _tb[3], false], _index, _dir, a, b, _tiles_usados, IA_ALTA_NO)
		}
		if _ok and array_length(ia_build_queue) - _inicio <= _tope
			return true
		array_resize(ia_build_queue, _inicio)
		ds_grid_copy(_tiles_usados, ia_tiles_alta)
		return false
	}
}
