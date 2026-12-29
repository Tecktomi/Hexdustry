function ia_cables(_fuentes, _index, _dir, c, q, _tiles_usados, _alta = IA_ALTA_SI){
	with control{
		var _centro = edificio_centro(_index, _dir, c, q), _cx = _centro[0], _cy = _centro[1], k = 0, _min = infinity
		var n = 0, _cola = 0, _padre = -1, _coste = -1, _expandidos = 0, a = 0, b = 0, aa = 0, bb = 0, g = 0, h = 0, i = 0, j = 0, p = 0, _x = 0, _y = 0, _nx = 0
		var _ny = 0, _anterior = 0, _sobra = 0, len = 0, _llega = false, _ruta = array_create(0, 0), v = array_create(0, 0), _origen = array_create(0, 0)
		var _base = array_create(0, 0), _previo = array_create(0, 0), _vistas = array_create(0, null_red), _meta = array_create(0, null_red)
		var _conectados = array_create(0, null_edificio), e = null_edificio, o = null_edificio, _fin = undefined
		if _alta != IA_ALTA_NO{
			#region Probar primero con torres de alta tensión si queda muy lejos
				for(k = array_length(_fuentes) - 5; k >= 0; k -= 5)
					_min = min(_min, point_distance(_fuentes[k + 2], _fuentes[k + 3], _cx, _cy))
				if _min >= IA_ALTA_CABLES * ia_cable_largo{
					if ia_alta_tension(_fuentes, _index, _dir, c, q, _tiles_usados, _min / ia_cable_largo)
						return true
					_alta = (_alta = IA_ALTA_SI) ? IA_ALTA_NO : _alta
				}
				if _alta = IA_ALTA_SOLO
					return false
			#endregion
		}
		n = xsize * ysize
		_cola = camino_cola
		_padre = ds_grid_create(xsize, ysize)
		_coste = ds_grid_create(xsize, ysize)
		_origen = variable_clone(_fuentes)
		len = array_length(_fuentes) div 5
		_base = array_create(len, 0)
		_previo = array_create(len, -1)
		#region Redes que ya llegan al edificio
			if edificio_bool[# c, q] and edificio_id[# c, q].index = _index
				array_push(_meta, edificio_id[# c, q].red)
			_conectados = conexiones_electricas(_index, _dir, c, q, JUGADOR_IA)
			for(i = array_length(_conectados) - 1; i >= 0; i--)
				if not array_contains(_meta, _conectados[i].red)
					array_push(_meta, _conectados[i].red)
		#endregion
		ds_grid_clear(_coste, infinity)
		ds_grid_clear(_padre, -1)
		ds_priority_clear(_cola)
		for(i = array_length(ia_build_queue) - 1; i >= 0; i--)
			if ia_build_queue[i][0] = id_cable
				_padre[# ia_build_queue[i][2], ia_build_queue[i][3]] = IA_CABLE_PLANEADO
		for(k = array_length(_origen) - 5; k >= 0; k -= 5){
			h = point_distance(_origen[k + 2], _origen[k + 3], _cx, _cy)
			ds_priority_add(_cola, n + k, IA_CABLE_PESO * ceil(max(0, h - CABLE_RANGE) / ia_cable_largo) * IA_CABLE_TRAMO + h + k / IA_DESEMPATE)
		}
		while is_undefined(_fin) and not ds_priority_empty(_cola) and _expandidos++ < IA_CABLE_BUSQUEDA{
			p = ds_priority_delete_min(_cola)
			k = p - n
			if k >= 0{
				a = _origen[k]
				b = _origen[k + 1]
				_x = _origen[k + 2]
				_y = _origen[k + 3]
				_llega = _origen[k + 4]
				g = _base[k div 5] + 1
				_anterior = _previo[k div 5]
			}
			else{
				a = p mod xsize
				b = p div xsize
				_x = pre_abtox[# a + 1, b + 1]
				_y = pre_abtoy[# a + 1, b + 1]
				_llega = true
				g = _coste[# a, b] + 1
				_anterior = p
			}
			if _llega and point_distance(_x, _y, _cx, _cy) <= CABLE_RANGE{
				_fin = _anterior
				break
			}
			v = ia_cable_saltos[b & 1]
			for(i = array_length(v) - 2; i >= 0; i -= 2){
				aa = a + v[i]
				bb = b + v[i + 1]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
					continue
				if edificio_bool[# aa, bb]{
					#region Seguir por los cables de una red existente
						e = edificio_id[# aa, bb]
						if e.jugador != JUGADOR_IA or not edificio_energia[e.index] or not (_llega or e.index = id_cable) or array_contains(_vistas, e.red) or point_distance(_x, _y, e.center_x, e.center_y) > CABLE_RANGE
							continue
						array_push(_vistas, e.red)
						if array_contains(_meta, e.red){
							_fin = _anterior
							break
						}
						_sobra = red_produccion(e.red)
						for(j = array_length(e.red.edificios) - 1; j >= 0; j--)
							_sobra -= max(0, ia_consumo[e.red.edificios[j].index])
						if _sobra < 0
							continue
						for(j = array_length(e.red.edificios) - 1; j >= 0; j--){
							o = e.red.edificios[j]
							if o.index != id_cable
								continue
							h = point_distance(o.center_x, o.center_y, _cx, _cy)
							ds_priority_add(_cola, n + array_length(_origen), (g - 1 + IA_CABLE_PESO * ceil(max(0, h - CABLE_RANGE) / ia_cable_largo)) * IA_CABLE_TRAMO + h + j / IA_DESEMPATE)
							array_push(_origen, o.a, o.b, o.center_x, o.center_y, true)
							array_push(_base, g - 1)
							array_push(_previo, _anterior)
						}
					#endregion
					continue
				}
				_nx = pre_abtox[# aa + 1, bb + 1]
				_ny = pre_abtoy[# aa + 1, bb + 1]
				if _padre[# aa, bb] = IA_CABLE_PLANEADO{
					#region Seguir por un cable ya planeado
						if point_distance(_nx, _ny, _x, _y) > CABLE_RANGE
							continue
						_padre[# aa, bb] = IA_CABLE_VISTO
						h = point_distance(_nx, _ny, _cx, _cy)
						ds_priority_add(_cola, n + array_length(_origen), (g - 1 + IA_CABLE_PESO * ceil(max(0, h - CABLE_RANGE) / ia_cable_largo)) * IA_CABLE_TRAMO + h)
						array_push(_origen, aa, bb, _nx, _ny, true)
						array_push(_base, g - 1)
						array_push(_previo, _anterior)
					#endregion
					continue
				}
				if _coste[# aa, bb] <= g or ia_bloqueo[# aa, bb] >= IA_SUELO_LIQUIDO or _tiles_usados[# aa, bb] or (k >= 0 and point_distance(_nx, _ny, _x, _y) > CABLE_RANGE)
					continue
				_coste[# aa, bb] = g
				_padre[# aa, bb] = _anterior
				h = point_distance(_nx, _ny, _cx, _cy)
				ds_priority_add(_cola, aa + bb * xsize, (g + IA_CABLE_PESO * ceil(max(0, h - CABLE_RANGE) / ia_cable_largo)) * IA_CABLE_TRAMO + h + (aa + bb * xsize) / IA_DESEMPATE)
			}
		}
		if not is_undefined(_fin)
			for(p = _fin; p >= 0; p = _padre[# p mod xsize, p div xsize])
				array_push(_ruta, p mod xsize, p div xsize)
		ds_grid_destroy(_coste)
		ds_grid_destroy(_padre)
		if _alta = IA_ALTA_SI and (is_undefined(_fin) or array_length(_ruta) >= 2 * IA_ALTA_CABLES) and ia_alta_tension(_fuentes, _index, _dir, c, q, _tiles_usados, is_undefined(_fin) ? infinity : array_length(_ruta) div 4)
			return true
		for(i = array_length(_ruta) - 2; i >= 0; i -= 2){
			array_push(ia_build_queue, [id_cable, 0, _ruta[i], _ruta[i + 1]])
			_tiles_usados[# _ruta[i], _ruta[i + 1]] = true
		}
		return not is_undefined(_fin)
	}
}
