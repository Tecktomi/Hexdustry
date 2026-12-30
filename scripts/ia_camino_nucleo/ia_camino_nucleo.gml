function ia_camino_nucleo(a, b, rss, _tiles_usados, _ruta = undefined){
	with control{
		var nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0], _destino = array_create(0, 0), _costes = array_create(array_length(ia_tiles_nucleo) div 2, 0), i = 0, j = 0, k = 0, aa = 0, bb = 0, _struct = null_ruta, _ok = false, _marca = 0, _coste = 0, e = null_edificio, _inicio = array_length(ia_build_queue), _puentes = (ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA), _mineral = array_contains(ore_recurso, rss)
		var len = 0, _previos = array_create(0, null_edificio), _conecta = false, _estado = array_create(0, 0), _islas = array_create(0, 0), _pasos = array_create(0, null_paso)
		var _cola = array_create(0, array_create(5, 0)), _pos = array_create(0, 0), _conversion = {cola : array_create(0, 0), sigue_a : 0, sigue_b : 0}
		if is_undefined(_ruta) or not _ruta.activa{
			ia_puente_espera = false
			ia_isla_cerrada = 0
			ia_red_destinos()
			#region Llevar el Uranio a las cintas que pasan por la refinería
				if rss = idr_uranio_bruto{
					_costes = array_create(0, 0)
					_marca = ia_nueva_marca()
					for(i = array_length(edificios_jugador_index[JUGADOR_IA, id_refineria_de_metales]) - 1; i >= 0; i--)
						_previos = array_concat(_previos, edificios_jugador_index[JUGADOR_IA, id_refineria_de_metales][i].inputs)
					while array_length(_previos) > 0{
						e = array_pop(_previos)
						if not tag_camino_o_tunel[e.index] or ia_visitas[# e.a, e.b] = _marca
							continue
						ia_visitas[# e.a, e.b] = _marca
						_previos = array_concat(_previos, e.inputs)
						if tag_edificio_cinta[e.index] and ia_mezclable[# e.a, e.b] != IA_LINEA_MUERTA and ia_grid_camino[# e.a, e.b] & (1 << rss){
							array_push(_destino, e.a, e.b)
							array_push(_costes, 0)
						}
					}
				}
			#endregion
			len = 0
			if array_length(_destino) = 0{
				_costes = array_create(array_length(ia_tiles_nucleo) div 2, 0)
				array_copy(_destino, 0, ia_tiles_nucleo, 0, array_length(ia_tiles_nucleo))
				len = array_length(ia_red_salidas)
			}
			for(i = 0; i < len; i += 2){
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
					_estado = array_create(array_length(ia_isla_pasos), 0)
					_islas = [ia_isla[# a, b]]
					len = array_length(_destino)
					for(i = 0; i < len; i += 2)
						_estado[ia_isla[# _destino[i], _destino[i + 1]]] = 1
					_conecta = (_estado[_islas[0]] = 1)
					_estado[_islas[0]] = 2
					for(i = 0; i < array_length(_islas) and not _conecta; i++){
						_pasos = ia_isla_pasos[_islas[i]]
						len = array_length(_pasos)
						for(j = 0; j < len and not _conecta; j++){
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
		_struct = ia_bfs(a, b, _destino, _tiles_usados, ia_personalidad.alcance * (_puentes ? IA_BFS_MAX : min(IA_BFS_MAX + IA_BFS_LEJOS * max(0, ia_grid_real[# a, b] - IA_BFS_CERCA), IA_BFS_TOPE)), rss, _costes, _puentes,, _ruta)
		if is_undefined(_struct)
			return false
		if _struct.done
			_ok = ia_camino_atob(a, b, nucleo.a, nucleo.b, _struct.bfs, _tiles_usados, rss, _puentes)
		if _ok and _puentes and ia_atob_puentes * (equipo_precio_num[JUGADOR_IA][id_tunel, 1] + equipo_precio_num[JUGADOR_IA][id_tunel_salida, 1]) > jugador_recursos[JUGADOR_IA, idr_hierro]{
			_ok = false
			ia_puente_espera = true
		}
		if is_undefined(_ruta)
			ds_grid_destroy(_struct.bfs)
		if _ok{
			#region Conversiones a lo largo de la línea
				a = ia_atob_fin_a
				b = ia_atob_fin_b
				for(i = xsize * ysize; i > 0; i--){
					if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b] or ia_grid_camino[# a, b] & (1 << rss)
						break
					e = edificio_id[# a, b]
					if e.index = id_enrutador and not ia_pegado(e){
						_conversion = ia_conversiones[$ string(a + b * xsize)]
						if is_undefined(_conversion)
							break
						_cola = array_concat(_cola, _conversion.cola)
						a = _conversion.sigue_a
						b = _conversion.sigue_b
						continue
					}
					if not tag_edificio_cinta[e.index] and not tag_edificio_desvio[e.index] and e.index != id_enrutador and not tag_edificio_tunel[e.index]
						break
					_pos = ia_avanzar(e)
					a = _pos[0]
					b = _pos[1]
				}
			#endregion
			len = array_length(_cola)
			for(i = 0; i < len; i++)
				array_insert(ia_build_queue, _inicio + i, _cola[i])
			array_push(ia_build_queue, [-3, rss, ia_atob_fin_a, ia_atob_fin_b])
		}
		return _ok
	}
}