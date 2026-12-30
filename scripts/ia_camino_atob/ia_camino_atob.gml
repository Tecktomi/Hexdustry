function ia_camino_atob(origen_a, origen_b, destino_a, destino_b, _distances, _tiles_usados, _rss, _puentes = false, _colector = false){
	with control{
		var _fin = abtoxy(destino_a, destino_b), a = origen_a, b = origen_b, dis = _distances[# a, b], fin = (dis = 0), pasos = xsize + ysize, _dir = -1, _tunel = false, _falta = false, _cintas = array_create(0, {q : array_create(4, 0), recta : false, tunel : false}), _piezas = array_create(0, array_create(0, 0)), _cruzados = array_create(0, 0), _saltos = 0, _puente = null_paso, _xy = array_create(0, 0), angle = 0, i = 0, j = 0, k = 0, m = 0, n = 0, c = 0, aa = 0, bb = 0
		var len = 0, _cinta = {q : array_create(0, 0), recta : false, tunel : false}
		ia_atob_puentes = 0
		while not fin{
			if --pasos <= 0
				return false
			_xy = abtoxy(a, b)
			angle = floor(point_direction(_xy[0], _xy[1], _fin[0], _fin[1]) / 30)
			#region Elegir el paso siguiente
				n = _puentes ? 18 : 12
				for(m = 0; m < n; m++){
					j = preset_dir[angle, m mod 6]
					k = ia_emisor(a, b, (j + 3) mod 6, _tiles_usados)
					if k >= 0 and k != _rss
						continue
					_piezas = array_create(0, array_create(4, 0))
					_cruzados = array_create(0, 0)
					_saltos = 0
					aa = a + DESFACE_A[b & 1, j]
					bb = b + DESFACE_B[b & 1, j]
					if m >= 12{
						_puente = ia_puente(a, b, j, _puentes = IA_PUENTE_EDIFICIOS ? _tiles_usados : undefined)
						if is_undefined(_puente) or not ia_puente_libre(_puente, _tiles_usados, _rss)
							continue
						_piezas = [[id_tunel, j, _puente.ea, _puente.eb], [id_tunel_salida, (j + 3) mod 6, _puente.sa, _puente.sb]]
						aa = _puente.a
						bb = _puente.b
					}
					else if m >= 6{
						repeat(IA_CRUCE_MAX){
							if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and _distances[# aa, bb] = 0
								break
							if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or ((ia_eje_plan[# aa, bb] < 0 or ia_eje_plan[# aa, bb] = j mod 3) and (not ia_cruzable(aa, bb, j, _tiles_usados) or _tiles_usados[# aa, bb]))
								break
							_saltos++
							if not edificio_bool[# aa, bb] or edificio_id[# aa, bb].index != id_cruce
								array_push(_piezas, [id_cruce, 0, aa, bb])
							else
								array_push(_cruzados, aa, bb)
							c = aa + DESFACE_A[bb & 1, j]
							bb += DESFACE_B[bb & 1, j]
							aa = c
						}
						if _saltos = 0
							continue
					}
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
						continue
					c = _distances[# aa, bb]
					if (aa = destino_a and bb = destino_b) or c = 0 or (c < dis and (edificio_bool[# aa, bb] or not _tiles_usados[# aa, bb]))
						break
				}
				if m = n{
					ia_atob_fin_a = a
					ia_atob_fin_b = b
					return false
				}
			#endregion
			ia_marcar_celdas(_cruzados, _tiles_usados, true)
			len = array_length(_piezas)
			for(i = 0; i < len; i++){
				array_push(ia_build_queue, _piezas[i])
				_tiles_usados[# _piezas[i][2], _piezas[i][3]] = tag_edificio_tunel[_piezas[i][0]] ? IA_USADO_EMISOR + _rss : true
			}
			if not edificio_bool[# a, b]{
				array_push(_cintas, {q : [id_cinta_transportadora, j, a, b], recta : (_dir < 0 ? k = _rss : j = _dir), tunel : _tunel})
				array_push(ia_build_queue, array_last(_cintas).q)
				_tiles_usados[# a, b] = true
				_distances[# a, b] = infinity
			}
			_tunel = (m >= 12)
			ia_atob_puentes += _tunel
			_dir = j
			a = aa
			b = bb
			dis = c
			fin = (c = 0 or edificio_bool[# a, b])
		}
		ia_atob_fin_a = a
		ia_atob_fin_b = b
		if edificio_bool[# a, b] and tag_edificio_cinta[edificio_id[# a, b].index]
			_tiles_usados[# a, b] = true
		#region Reforzar las celdas que tocan otros emisores
			_falta = edificio_bool[# a, b] and not ia_acepta(edificio_id[# a, b], _dir)
			for(i = array_length(_cintas) - 1; i >= 0; i--){
				_cinta = _cintas[i]
				if not _falta and not ia_contacto_ajeno(_cinta.q[2], _cinta.q[3], _rss, _tiles_usados, _cinta.q[1])
					continue
				if (i = 0 and _colector) or (_cinta.tunel and not _cinta.recta){
					ia_atob_fin_a = _cinta.q[2]
					ia_atob_fin_b = _cinta.q[3]
					return false
				}
				_cinta.q[0] = id_cinta_reforzada
				_falta = not _cinta.recta
			}
		#endregion
		if _falta{
			ia_atob_fin_a = origen_a
			ia_atob_fin_b = origen_b
		}
		return not _falta
	}
}
