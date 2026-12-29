function ia_find_rss(_ore, _tiles_usados, _al_nucleo = true, _cerca = undefined){
	with control{
		var _rss = ore_recurso[_ore], _size = edificio_size[id_taladro], _ventaja = IA_TALADRO_PESO * IA_TALADRO_RESERVA, _vetas = ia_ordenar_vetas(_rss, _cerca, _ventaja), _corto = jugador_recursos[JUGADOR_IA, idr_hierro] < IA_PUENTE_HIERRO, _mejor = infinity, _espera = false, i = 0, j = 0, k = 0, a = 0, b = 0, dir = 0, s = null_fuente, _bono = 0, _lejos = 0, _reserva = 0, _valor = 0, _vecinos = 0, _res = {a : 0, b : 0, dir : 0, flag : false, dis : 0, ta : 0, tb : 0, conectado : false}
		var len = 0, _dc = 0, _df = 0, len_2 = 0
		if ia_fallos_version != ia_red_version{
			ia_fallos_version = ia_red_version
			ia_fallos = array_create(0, 0)
		}
		len = array_length(_vetas)
		for(i = 0; i < len and _vetas[i][0] < _mejor; i++){
			_bono = _vetas[i][3]
			for(k = 0; k < CHUNK_WIDTH * CHUNK_HEIGHT; k++){
				a = _vetas[i][1] + k mod CHUNK_WIDTH
				b = _vetas[i][2] + k div CHUNK_WIDTH
				if a >= xsize or b >= ysize or ore[# a, b] != _ore or _tiles_usados[# a, b] or (ia_bloqueo[# a, b] & (IA_SUELO_OBRA | IA_SUELO_AISLADO)) != 0
					continue
				if _corto and ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA{
					_espera = true
					continue
				}
				_lejos = is_undefined(_cerca) ? ia_grid_real[# a, b] : ia_distancia_celdas(a, b, _cerca[0], _cerca[1])
				if _lejos - _ventaja + _bono >= _mejor or (not _al_nucleo and ia_fallo_horno(a, b, _rss))
					continue
				if _al_nucleo{
					#region Fallos cercanos de este recurso
						len_2 = array_length(ia_fallos)
						for(j = 0; j < len_2; j += 4){
							if ia_fallos[j] != _rss
								continue
							if ia_fallos[j + 3] != 0 and ia_isla[# a, b] = ia_fallos[j + 3]
								break
							_dc = abs(2 * (a - ia_fallos[j + 1]) + (b & 1) - (ia_fallos[j + 2] & 1))
							_df = abs(b - ia_fallos[j + 2])
							if max(2 * _dc, _dc + _df) <= 2 * IA_FALLO_RADIO
								break
						}
					#endregion
					if j < array_length(ia_fallos)
						continue
				}
				for(dir = 0; dir < 2; dir++){
					_reserva = ia_taladro_reserva(a, b, dir, _ore)
					_valor = _lejos - IA_TALADRO_PESO * _reserva + _bono
					if _reserva <= 0 or _valor >= _mejor or not ia_solido_libre(a, b, dir, _size, _tiles_usados, IA_SUELO_OBRA)
						continue
					s = ia_salida_libre(a, b, dir, id_taladro, _rss, _al_nucleo, _tiles_usados)
					_vecinos = s.vecinos ? ia_vecinos_receptores(get_size(a, b, dir, _size), _rss, _tiles_usados) : 0
					if _vecinos < 0 or (s.a < 0 and not (_al_nucleo and _vecinos = 1))
						continue
					if s.a < 0
						s = {a : a, b : b, dis : 0, vecinos : 0}
					_mejor = _valor
					_res = {a : s.a, b : s.b, dir : dir, flag : true, dis : s.dis, ta : a, tb : b, conectado : (_vecinos = 1)}
				}
			}
		}
		_res.espera = _espera
		if not _res.flag
			return _res
		array_push(ia_build_queue, [id_taladro, _res.dir, _res.ta, _res.tb])
		ia_reclamar_chunk(_res.ta, _res.tb, _rss + 1)
		ia_marcar_celdas(get_size(_res.ta, _res.tb, _res.dir, _size), _tiles_usados, IA_USADO_EMISOR + _rss)
		return _res
	}
}
