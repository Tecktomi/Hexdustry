function ia_buscar_liquido(_index, _dir, f, q, _liquido, _dulce, _tiles_usados){
	with control{
		var _meta = ia_grid_liquido(_liquido, _dulce), n = xsize * ysize, _padre = [ds_grid_create(xsize, ysize), ds_grid_create(xsize, ysize)], _coste = [ds_grid_create(xsize, ysize), ds_grid_create(xsize, ysize)], _cola = ds_priority_create(), v = get_arround(f, q, _dir, edificio_size[_index]), _fin = undefined, _expandidos = 0, _intentos = 0, a = 0, b = 0, c = 0, d = 0, g = 0, i = 0, j = 0, k = 0, m = 0, p = 0, w = array_create(0, 0), aa = 0, bb = 0, _corte = false, _ruta = array_create(0, 0), _coste_0 = _coste[0], _coste_1 = _coste[1], _subterranea = ia_desbloqueado(id_tuberia_subterranea), _sueltas = array_any(edificios_jugador_index[JUGADOR_IA, id_tuberia_subterranea], function(e){
			return e.link = control.null_edificio
		})
		#region Saltos de tubería subterránea
			var _celdas = array_create(0, 0), _saltos = [array_create(0, 0), array_create(0, 0)]
			var len = 0, len_2 = 0, _mejor = 0, _max = 0, _apto = false, _orillas = array_create(0, 0), _pie = array_create(0, 0), _hielo = (ia_hielo and _liquido = idl_agua)
			for(p = 0; p < 2; p++){
				_celdas = get_size(0, p, 0, 7)
				len = array_length(_celdas)
				for(i = 0; i < len; i += 2)
					if ia_distancia_celdas(8, 8 + p, 8 + _celdas[i], 8 + _celdas[i + 1]) >= 2
						array_push(_saltos[p], _celdas[i], _celdas[i + 1] - p)
			}
		#endregion
		for(k = 0; k < 2; k++){
			ds_grid_clear(_padre[k], -1)
			ds_grid_clear(_coste[k], infinity)
		}
		len = array_length(v)
		for(i = 0; i < len; i += 2)
			if ia_tuberia_libre(v[i], v[i + 1], _tiles_usados) and not is_infinity(_meta[# v[i], v[i + 1]]){
				ds_grid_set(_coste[0], v[i], v[i + 1], 1)
				ds_priority_add(_cola, v[i] + v[i + 1] * xsize, 1 + _meta[# v[i], v[i + 1]] + (v[i] + v[i + 1] * xsize) / IA_DESEMPATE)
			}
		while not ds_priority_empty(_cola) and is_undefined(_fin) and _expandidos < IA_TUBERIA_BUSQUEDA{
			p = ds_priority_delete_min(_cola)
			k = p div n
			c = p mod n
			a = c mod xsize
			b = c div xsize
			g = ds_grid_get(_coste[k], a, b)
			if g < 0
				continue
			ds_grid_set(_coste[k], a, b, -1)
			_expandidos++
			if _liquido = idl_acido{
				if _meta[# a, b] <= 1
					_fin = {ruta : ia_tuberia_ruta(_padre, p), bombas : array_create(0, 0)}
			}
			else if _dulce and _meta[# a, b] <= 1{
				_ruta = ia_tuberia_ruta(_padre, p)
				#region Buscar sitio para la bomba
					for(i = 0; i < 6 and is_undefined(_fin); i++){
						w = next_to(a, b, i)
						if w[0] < 0 or w[1] < 0 or w[0] >= xsize or w[1] >= ysize or (_hielo ? terreno[# w[0], w[1]] != idt_hielo : tag_terreno_liquido[terreno[# w[0], w[1]]] != _liquido)
							continue
						v = get_size(w[0], w[1], 0, 3)
						len = array_length(v)
						for(j = 0; j < len and is_undefined(_fin); j += 2)
							for(d = 0; d < 2 and is_undefined(_fin); d++){
								_pie = get_size(v[j], v[j + 1], d, edificio_size[id_bomba_hidraulica])
								_apto = check_tile_usado(w[0], w[1], _pie) and (not _hielo or ia_permitido(id_bomba_hidraulica, d, v[j], v[j + 1]))
								len_2 = array_length(_pie)
								for(m = 0; m < len_2 and _apto; m += 2)
									_apto = _pie[m] >= 0 and _pie[m + 1] >= 0 and _pie[m] < xsize and _pie[m + 1] < ysize and not _tiles_usados[# _pie[m], _pie[m + 1]] and not edificio_bool[# _pie[m], _pie[m + 1]] and (_hielo ? terreno[# _pie[m], _pie[m + 1]] = idt_hielo : tag_terreno_liquido[terreno[# _pie[m], _pie[m + 1]]] = _liquido) and not ia_reservado[# _pie[m], _pie[m + 1]]
								len_2 = array_length(_ruta)
								for(m = 0; m < len_2 and _apto; m += 3)
									_apto = not check_tile_usado(_ruta[m], _ruta[m + 1], _pie)
								if _apto
									_fin = {ruta : _ruta, bombas : [v[j], v[j + 1], d]}
							}
					}
				#endregion
			}
			else if not _dulce and tag_agua_baja[terreno[# a, b]] and _intentos < IA_EVAPORADORES_INTENTOS{
				_intentos++
				_ruta = ia_tuberia_ruta(_padre, p)
				#region Buscar orillas para los evaporadores
					_orillas = ia_orillas_libres(_ruta, _tiles_usados)
					repeat(IA_EVAPORADORES){
						if array_length(_orillas) >= 2 * IA_EVAPORADORES{
							array_resize(_orillas, 2 * IA_EVAPORADORES)
							_fin = {ruta : _ruta, bombas : _orillas}
							break
						}
						_mejor = -1
						_max = array_length(_orillas)
						len = array_length(_orillas)
						for(i = 0; i < len; i += 2){
							array_push(_ruta, _orillas[i], _orillas[i + 1], false)
							m = array_length(ia_orillas_libres(_ruta, _tiles_usados))
							array_resize(_ruta, array_length(_ruta) - 3)
							if m > _max{
								_max = m
								_mejor = i
							}
						}
						if _mejor < 0
							break
						array_push(_ruta, _orillas[_mejor], _orillas[_mejor + 1], false)
						_orillas = ia_orillas_libres(_ruta, _tiles_usados)
					}
				#endregion
			}
			_corte = false
			for(i = 0; i < 6; i++){
				aa = a + DESFACE_A[b & 1, i]
				bb = b + DESFACE_B[b & 1, i]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _tiles_usados[# aa, bb] or (ia_bloqueo[# aa, bb] & (IA_SUELO_PARED | IA_SUELO_OCUPADO)) != 0{
					_corte = true
					continue
				}
				c = g + 1 + ia_calle[# aa, bb]
				if c >= _coste_0[# aa, bb] or is_infinity(_meta[# aa, bb])
					continue
				_coste_0[# aa, bb] = c
				ds_grid_set(_padre[0], aa, bb, p)
				ds_priority_add(_cola, aa + bb * xsize, c + _meta[# aa, bb] + (aa + bb * xsize) / IA_DESEMPATE)
			}
			if k = 1 or not _corte or not _subterranea or (_sueltas and ia_tuberia_suelta(a, b))
				continue
			v = _saltos[b & 1]
			c = g + IA_TUBERIA_SALTO
			len = array_length(v)
			for(i = 0; i < len; i += 2){
				aa = a + v[i]
				bb = b + v[i + 1]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or c >= _coste_1[# aa, bb] or _tiles_usados[# aa, bb] or (ia_bloqueo[# aa, bb] & (IA_SUELO_PARED | IA_SUELO_OCUPADO)) != 0 or is_infinity(_meta[# aa, bb]) or (_sueltas and ia_tuberia_suelta(aa, bb))
					continue
				_coste_1[# aa, bb] = c
				ds_grid_set(_padre[1], aa, bb, p)
				ds_priority_add(_cola, n + aa + bb * xsize, c + _meta[# aa, bb] + (aa + bb * xsize) / IA_DESEMPATE)
			}
		}
		ds_priority_destroy(_cola)
		for(k = 0; k < 2; k++){
			ds_grid_destroy(_padre[k])
			ds_grid_destroy(_coste[k])
		}
		return _fin
	}
}
