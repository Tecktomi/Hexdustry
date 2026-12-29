function ia_bfs(_oa, _ob, _destino, _tiles_usados, _max_expandidos = infinity, _rss = -1, _costes = undefined, _puentes = false, _contorno = false, _ruta = undefined){
	with control{
		var _entera = is_undefined(_ruta), _cola = _entera ? camino_cola : ia_ruta_cola, _distancia = _entera ? ds_grid_create(xsize, ysize) : ia_ruta_distancia, _cerrado = _entera ? ds_grid_create(xsize, ysize) : ia_ruta_cerrado, n = xsize * ysize, _cx = 2 * _oa + (_ob & 1), _resta = _puentes ? IA_PUENTE_DISTANCIA : 0, _ro = ia_grid_real[# _oa, _ob], _ajeno = not _contorno and ia_contacto_ajeno(_oa, _ob, _rss, _tiles_usados), _expandidos = 0, _pasos = array_create(0, null_paso), _saltos = 0, i = 0, j = 0, k = 0, p = 0, v = 0, a = 0, b = 0, aa = 0, bb = 0, c = 0, g = 0, h = 0, _idx = 0, _ca = 0, _cb = 0, _dc = 0, _df = 0, _puente = null_paso
		var len = 0, _marca = 0, _pausa = 0, _encerrado = true, _bolsa = array_create(0, 0)
		if _ro >= _resta
			_ro -= _resta
		if _entera or not _ruta.activa{
			ds_grid_clear(_distancia, infinity)
			ds_priority_clear(_cola)
			if not _entera
				ds_grid_clear(_cerrado, false)
			if ia_version_cruzables != ia_red_version{
				ia_version_cruzables = ia_red_version
				ds_grid_clear(ia_eje_cruce, IA_EJE_PENDIENTE)
			}
			len = array_length(_destino)
			for(i = 0; i < len; i += 2){
				aa = _destino[i]
				bb = _destino[i + 1]
				if _tiles_usados[# aa, bb] and edificio_bool[# aa, bb] and tag_edificio_cinta[edificio_id[# aa, bb].index]
					continue
				g = is_undefined(_costes) ? 0 : _costes[i div 2]
				if g >= _distancia[# aa, bb]
					continue
				_distancia[# aa, bb] = g
				_dc = abs(2 * aa + (bb & 1) - _cx)
				_df = abs(bb - _ob)
				h = max(2 * _dc, _dc + _df)
				v = ia_grid_real[# aa, bb]
				if not is_infinity(v)
					h = max(h, 2 * (abs(_ro - (v >= _resta ? v - _resta : v)) - IA_REFERENCIA_MARGEN))
				ds_priority_add(_cola, aa + bb * xsize, ((2 * g + IA_BFS_PESO * h) * 4096 - g) * n + aa + bb * xsize)
			}
			if not _puentes and not _contorno{
				#region Comprobar que el origen no está encerrado
					_bolsa = [_oa, _ob]
					_marca = ia_nueva_marca()
					ia_visitas[# _oa, _ob] = _marca
					for(i = 0; i < array_length(_bolsa) and _encerrado; i += 2){
						if i >= 2 * IA_BOLSA_MAX{
							_encerrado = false
							break
						}
						a = _bolsa[i]
						b = _bolsa[i + 1]
						for(j = 0; j < 6 and _encerrado; j++){
							aa = a + DESFACE_A[b & 1, j]
							bb = b + DESFACE_B[b & 1, j]
							if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or ia_visitas[# aa, bb] = _marca
								continue
							if not is_infinity(_distancia[# aa, bb]){
								_encerrado = false
								break
							}
							v = ia_bloqueo[# aa, bb]
							if v >= IA_SUELO_OCUPADO or _tiles_usados[# aa, bb]{
								k = j mod 3
								repeat(IA_CRUCE_MAX){
									p = ia_eje_plan[# aa, bb]
									if p < 0 or p = k{
										if _tiles_usados[# aa, bb]
											break
										p = ia_eje_cruzable(aa, bb, _tiles_usados)
										if p < 0 or p = k or (p > 2 and p - 3 != k)
											break
									}
									_ca = aa + DESFACE_A[bb & 1, j]
									bb += DESFACE_B[bb & 1, j]
									aa = _ca
									if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
										break
									if not is_infinity(_distancia[# aa, bb]){
										_encerrado = false
										break
									}
								}
								if not _encerrado or aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _tiles_usados[# aa, bb] or ia_visitas[# aa, bb] = _marca
									continue
								v = ia_bloqueo[# aa, bb]
							}
							if v >= IA_SUELO_AISLADO
								continue
							ia_visitas[# aa, bb] = _marca
							array_push(_bolsa, aa, bb)
						}
					}
				#endregion
				if _encerrado{
					if _entera
						ds_grid_destroy(_cerrado)
					return {done : false, bfs : _distancia, encerrado : true}
				}
			}
		}
		if not _entera{
			_expandidos = _ruta.activa ? _ruta.expandidos : 0
			_ruta.activa = true
		}
		_pausa = _entera ? infinity : _expandidos + IA_BFS_PASO
		while not ds_priority_empty(_cola){
			if _expandidos >= _pausa{
				_ruta.expandidos = _expandidos
				return undefined
			}
			_idx = ds_priority_delete_min(_cola)
			a = _idx mod xsize
			b = _idx div xsize
			if _cerrado[# a, b]
				continue
			if ++_expandidos > _max_expandidos
				break
			_cerrado[# a, b] = true
			if (a = _oa and b = _ob and _contorno != IA_CONTORNO_ENTERO) or (_contorno and ia_grid_contorno[# a, b] > 0){
				if _entera
					ds_grid_destroy(_cerrado)
				else
					_ruta.activa = false
				return {done : true, bfs : _distancia, a : a, b : b}
			}
			g = _distancia[# a, b] + 1
			if _puentes{
				if _puentes = IA_PUENTE_EDIFICIOS{
					_pasos = array_create(0, null_paso)
					for(j = 0; j < 6 and g > 1; j++){
						aa = a + DESFACE_A[b & 1, j]
						bb = b + DESFACE_B[b & 1, j]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or edificio_bool[# aa, bb] or _tiles_usados[# aa, bb]
							continue
						_ca = aa + DESFACE_A[bb & 1, j]
						_cb = bb + DESFACE_B[bb & 1, j]
						if _ca < 0 or _cb < 0 or _ca >= xsize or _cb >= ysize or (not edificio_bool[# _ca, _cb] and not _tiles_usados[# _ca, _cb] and terreno_cinta[terreno[# _ca, _cb]])
							continue
						_puente = ia_puente(a, b, j, _tiles_usados)
						if not is_undefined(_puente)
							array_push(_pasos, _puente)
					}
				}
				else
					_pasos = ia_pasos[# a, b]
				_saltos = is_array(_pasos) ? array_length(_pasos) : 0
			}
			for(j = 0; j < 6 + _saltos; j++){
				if j < 6{
					aa = a + DESFACE_A[b & 1, j]
					bb = b + DESFACE_B[b & 1, j]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _cerrado[# aa, bb]
						continue
					v = ia_bloqueo[# aa, bb]
					if v >= IA_SUELO_OCUPADO or _tiles_usados[# aa, bb]{
						c = g
						k = j mod 3
						repeat(IA_CRUCE_MAX){
							p = ia_eje_plan[# aa, bb]
							if p < 0 or p = k{
								if _tiles_usados[# aa, bb]
									break
								p = ia_eje_cruzable(aa, bb, _tiles_usados)
								if p < 0 or p = k or (p > 2 and p - 3 != k)
									break
							}
							_ca = aa + DESFACE_A[bb & 1, j]
							bb += DESFACE_B[bb & 1, j]
							aa = _ca
							c++
							if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
								break
						}
						if c = g or aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _tiles_usados[# aa, bb]
							continue
						v = ia_bloqueo[# aa, bb]
					}
					else
						c = (v & IA_SUELO_CALLE) ? g : g + IA_CALLE_DESVIO - 1
					k = j
				}
				else{
					_puente = _pasos[j - 6]
					aa = _puente.a
					bb = _puente.b
					c = g + _puente.largo + IA_PUENTE_COSTE
					if c >= _distancia[# aa, bb] or _distancia[# _puente.ea, _puente.eb] < g - 1 or _tiles_usados[# aa, bb] or not ia_puente_libre(_puente, _tiles_usados, _rss, true)
						continue
					v = ia_bloqueo[# aa, bb]
					k = _puente.dir
				}
				if c >= _distancia[# aa, bb] or _cerrado[# aa, bb] or v >= IA_SUELO_AISLADO
					continue
				_ca = aa + DESFACE_A[bb & 1, k]
				_cb = bb + DESFACE_B[bb & 1, k]
				p = (_ca >= 0 and _cb >= 0 and _ca < xsize and _cb < ysize and (edificio_bool[# _ca, _cb] or _tiles_usados[# _ca, _cb] >= IA_USADO_EMISOR)) ? ia_emisor(aa, bb, k, _tiles_usados) : -1
				if p != _rss and (p >= 0 or (_ajeno and aa = _oa and bb = _ob))
					continue
				_distancia[# aa, bb] = c
				_dc = abs(2 * aa + (bb & 1) - _cx)
				_df = abs(bb - _ob)
				v = ia_grid_real[# aa, bb]
				h = max(2 * _dc, _dc + _df, 2 * (abs(_ro - (v >= _resta ? v - _resta : v)) - IA_REFERENCIA_MARGEN))
				ds_priority_add(_cola, aa + bb * xsize, ((2 * c + IA_BFS_PESO * h) * 4096 - c) * n + aa + bb * xsize)
			}
		}
		if _entera
			ds_grid_destroy(_cerrado)
		else
			_ruta.activa = false
		return {done : false, bfs : _distancia, encerrado : false}
	}
}