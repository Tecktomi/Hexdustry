function ia_camino_nucleo(a, b, rss, _tiles_usados, _ruta = undefined){
	with control{
		var nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0], _destino = array_create(0, 0), _costes = array_create(array_length(ia_tiles_nucleo) div 2, 0), i, j, k, aa, bb, _struct, _ok = false, _marca, _coste, e, _inicio = array_length(ia_build_queue), _puentes = (ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA), _mineral = array_contains(ore_recurso, rss)
		if is_undefined(_ruta) or not _ruta.activa{
			array_copy(_destino, 0, ia_tiles_nucleo, 0, array_length(ia_tiles_nucleo))
			ia_puente_espera = false
			ia_isla_cerrada = 0
			ia_red_destinos()
			var len_ia_red_salidas = array_length(ia_red_salidas)
			for(i = 0; i < len_ia_red_salidas; i += 2){
				aa = ia_red_salidas[i]
				bb = ia_red_salidas[i + 1]
				_marca = ia_grid_camino[# aa, bb]
				if _marca & (1 << rss) and ia_mezclable[# aa, bb] != IA_LINEA_MUERTA
					_coste = 0
				else if _marca != 0 and ia_mezclable[# aa, bb] > 0
					_coste = IA_COSTE_MEZCLA * ia_mezclable[# aa, bb]
				else
					continue
				e = edificio_id[# aa, bb]
				if _mineral and ia_linea_llena(e)
					continue
				if e.carga_total >= edificio_carga_max[e.index]
					_coste += IA_COSTE_SATURADA
				array_push(_destino, aa, bb)
				array_push(_costes, _coste)
			}
			if _puentes{
				#region Comprobar que la isla se puede conectar
					var _estado = array_create(array_length(ia_isla_pasos), 0), _islas = [ia_isla[# a, b]], _pasos, _conecta
					var len_destino = array_length(_destino)
					for(i = 0; i < len_destino; i += 2)
						_estado[ia_isla[# _destino[i], _destino[i + 1]]] = 1
					_conecta = (_estado[_islas[0]] = 1)
					_estado[_islas[0]] = 2
					for(i = 0; i < array_length(_islas) and not _conecta; i++){
						_pasos = ia_isla_pasos[_islas[i]]
						var len_pasos = array_length(_pasos)
						for(j = 0; j < len_pasos and not _conecta; j++){
							k = ia_isla[# _pasos[j].a, _pasos[j].b]
							if _estado[k] = 2 or not ia_puente_libre(_pasos[j], _tiles_usados, rss)
								continue
							_conecta = (_estado[k] = 1)
							_estado[k] = 2
							array_push(_islas, k)
						}
					}
				#endregion
				if not _conecta{
					ia_isla_cerrada = ia_isla[# a, b]
					return false
				}
			}
		}
		_struct = ia_bfs(a, b, _destino, _tiles_usados, _puentes ? IA_BFS_MAX : min(IA_BFS_MAX + IA_BFS_LEJOS * max(0, ia_grid_real[# a, b] - IA_BFS_CERCA), IA_BFS_TOPE), rss, _costes, _puentes,, _ruta)
		if is_undefined(_struct)
			return false
		if _struct.done
			_ok = ia_camino_atob(a, b, nucleo.a, nucleo.b, _struct.bfs, _tiles_usados, rss, _puentes)
		if _ok and _puentes and ia_atob_puentes * (edificio_precio_num[id_tunel, 1] + edificio_precio_num[id_tunel_salida, 1]) > jugador_recursos[JUGADOR_IA, idr_hierro]{
			_ok = false
			ia_puente_espera = true
		}
		if is_undefined(_ruta)
			ds_grid_destroy(_struct.bfs)
		if _ok{
			#region Conversiones a lo largo de la línea
				a = ia_atob_fin_a
				b = ia_atob_fin_b
				var _cola = array_create(0, array_create(5, 0)), _pos, _conversion
				for(i = xsize * ysize; i > 0; i--){
					if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b] or ia_grid_camino[# a, b] & (1 << rss)
						break
					e = edificio_id[# a, b]
					if e.index = id_enrutador{
						_conversion = ia_conversiones[$ string(a + b * xsize)]
						if is_undefined(_conversion)
							break
						_cola = array_concat(_cola, _conversion.cola)
						a = _conversion.sigue_a
						b = _conversion.sigue_b
						continue
					}
					if not tag_edificio_cinta[e.index] and e.index != id_selector and not tag_edificio_tunel[e.index]
						break
					_pos = ia_avanzar(e)
					a = _pos[0]
					b = _pos[1]
				}
			#endregion
			var len_cola = array_length(_cola)
			for(i = 0; i < len_cola; i++)
				array_insert(ia_build_queue, _inicio + i, _cola[i])
			array_push(ia_build_queue, [-3, rss, ia_atob_fin_a, ia_atob_fin_b])
		}
		return _ok
	}
}