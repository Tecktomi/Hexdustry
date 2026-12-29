function ia_find_terreno(_rss, _tiles_usados, _procesador = -1, _tope = infinity, _cerca = undefined){
	with control{
		var _size = edificio_size[id_taladro_electrico], _max = array_length(GET_SIZE[0, 0][_size - 1]) / 2, _vetas = ia_ordenar_vetas(_rss, _cerca, _max + 2), _mejor = _tope, i = 0, j = 0, k = 0, m = 0, o = 0, t = 0, v = array_create(0, 0), a = 0, b = 0, aa = 0, bb = 0, ca = 0, cb = 0, d = 0, p = {flag : false, pa : 0, pb : 0, pd : 0, a : 0, b : 0}, s = {a : -1, b : -1, dis : 0, vecinos : 0}, _bono = 0, _lejos = 0, _cuenta = 0, _valor = 0, _res = {a : 0, b : 0, dir : 0, flag : false, dis : 0, ta : 0, tb : 0, conectado : false, espera : false, valor : infinity, rss : _rss, proc : _procesador, pa : 0, pb : 0, pd : 0}
		var len = array_length(_vetas)
		var _min = 0, _tam = 0, len_2 = 0, len_3 = 0, _celdas = array_create(0, 0), _vecinos = array_create(0, 0), _pc = array_create(0, 0)
		var _anillo = array_create(0, 0)
		for(i = 0; i < len and _vetas[i][0] < _mejor; i++){
			_bono = _vetas[i][3]
			for(k = 0; k < CHUNK_WIDTH * CHUNK_HEIGHT; k++){
				a = _vetas[i][1] + k mod CHUNK_WIDTH
				b = _vetas[i][2] + k div CHUNK_WIDTH
				if a >= xsize or b >= ysize or _tiles_usados[# a, b] or (ia_bloqueo[# a, b] & (IA_SUELO_OBRA | IA_SUELO_AISLADO)) != 0
					continue
				_lejos = is_undefined(_cerca) ? ia_grid_real[# a, b] : ia_distancia_celdas(a, b, _cerca[0], _cerca[1])
				if _lejos - _max + _bono >= _mejor
					continue
				#region Contar el recurso bajo el taladro
					v = GET_SIZE[b & 1, 0][_size - 1]
					_cuenta = 0
					for(j = array_length(v) - 2; j >= 0; j -= 2){
						aa = a + v[j]
						bb = b + v[j + 1]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or (ia_bloqueo[# aa, bb] & IA_SUELO_OBRA) != 0 or _tiles_usados[# aa, bb]
							break
						t = terreno[# aa, bb]
						o = ore[# aa, bb]
						if o >= 0 and array_contains(nucleo_ores, o){
							if ore_recurso[o] != _rss
								break
						}
						else if terreno_recurso_bool[t] and terreno_recurso_id[t] != _rss
							break
						_cuenta += terreno_recurso_bool[t]
					}
				#endregion
				_valor = _lejos - _cuenta + _bono
				if j >= 0 or _cuenta = 0 or _valor >= _mejor or ia_fallo_horno(a, b, _rss)
					continue
				s = ia_salida_libre(a, b, 0, id_taladro_electrico, _rss, false, _tiles_usados)
				if s.vecinos and ia_vecinos_receptores(get_size(a, b, 0, _size), _rss, _tiles_usados) != 0
					continue
				if _procesador >= 0{
					#region Buscar sitio para el procesador
						p = {flag : false, pa : 0, pb : 0, pd : 0, a : 0, b : 0}
						_celdas = get_size(a, b, 0, _size)
						_vecinos = get_arround(a, b, 0, _size)
						_min = infinity
						_tam = edificio_size[_procesador]
						len_2 = array_length(_vecinos)
						for(j = 0; j < len_2; j += 2){
							ca = _vecinos[j]
							cb = _vecinos[j + 1]
							for(d = 0; d < 2; d++){
								if ca < 0 or cb < 0 or ca >= xsize or cb >= ysize or not ia_solido_libre(ca, cb, d, _tam, _tiles_usados)
									continue
								_pc = get_size(ca, cb, d, _tam)
								if ia_celdas_comunes(_pc, _celdas) or (ia_salida_libre(ca, cb, d, _procesador, -1, false, _tiles_usados).vecinos and ia_vecinos_receptores(_pc, -1) != 0)
									continue
								_anillo = get_arround(ca, cb, d, _tam)
								len_3 = array_length(_anillo)
								for(m = 0; m < len_3; m += 2){
									aa = _anillo[m]
									bb = _anillo[m + 1]
									if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or ia_grid_real[# aa, bb] >= _min or _tiles_usados[# aa, bb] or ia_bloqueo[# aa, bb] >= IA_SUELO_AISLADO or check_tile_usado(aa, bb, _celdas) or ia_contactos(aa, bb, _celdas) > 0 or ia_contacto_ajeno(aa, bb, -1, _tiles_usados)
										continue
									_min = ia_grid_real[# aa, bb]
									p = {flag : true, pa : ca, pb : cb, pd : d, a : aa, b : bb}
								}
							}
						}
					#endregion
					if not p.flag
						continue
					_res.a = p.a
					_res.b = p.b
					_res.pa = p.pa
					_res.pb = p.pb
					_res.pd = p.pd
				}
				else{
					if s.a < 0
						continue
					_res.a = s.a
					_res.b = s.b
				}
				_mejor = _valor
				_res.flag = true
				_res.dis = ia_grid_real[# _res.a, _res.b]
				_res.ta = a
				_res.tb = b
				_res.valor = _valor
			}
		}
		return _res
	}
}
