function ia_potenciables(_rss){
	with control{
		var _res = {edificios : array_create(0, null_edificio), cintas : array_create(0, null_edificio), seca : false}, _silo = false, _lista = array_create(0, null_edificio), _marca = 0, _min = 0, c = array_create(0, null_edificio), e = null_edificio, i = 0, j = 0, k = 0, o = null_edificio, v = array_create(0, 0)
		#region Reunir los edificios que lo aprovecharían
			var len = array_length(ia_potencia[_rss])
			var len_2 = 0, len_3 = 0, _cola = array_create(0, null_edificio)
			for(i = 0; i < len; i++){
				v = ia_potencia[_rss, i]
				c = edificios_jugador_index[JUGADOR_IA, v[0]]
				len_2 = array_length(c)
				for(j = 0; j < len_2; j++){
					e = c[j]
					if (tag_edificio_taladro_continuo[e.index] ? e.waiting : (v[1] >= 0 and e.carga[v[1]] <= 0)) or ia_fallo_horno(e.a, e.b, IA_POTENCIA + _rss) or ia_con_mula(3, e.a, e.b, [_rss])
						continue
					#region Ver si ya le llega
						for(k = array_length(e.inputs) - 1; k >= 0; k--){
							o = e.inputs[k]
							repeat(xsize + ysize){
								_marca = ia_grid_camino[# o.a, o.b]
								if _marca != 0 or array_length(o.inputs) = 0 or not tag_camino_o_tunel[o.index]
									break
								o = o.inputs[0]
							}
							if (_marca & (1 << _rss)) != 0 or ia_sale(o) = _rss
								break
						}
					#endregion
					if k < 0
						array_push(_lista, e)
				}
			}
		#endregion
		#region Añadir el silo al que ya no le llega
			c = edificios_jugador_index[JUGADOR_IA, id_silo_de_misiles]
			for(j = array_length(c) - 1; j >= 0; j--){
				e = c[j]
				if e.carga[_rss] >= e.carga_max[_rss] or ia_fallo_horno(e.a, e.b, IA_POTENCIA + _rss)
					continue
				_silo = true
				for(k = array_length(e.inputs) - 1; k >= 0 and _silo; k--){
					o = e.inputs[k]
					repeat(xsize + ysize){
						_silo = (o.carga_total <= 0 or o.carga_id != _rss)
						if not _silo or array_length(o.inputs) = 0 or not tag_camino_o_tunel[o.index]
							break
						o = o.inputs[0]
					}
				}
				if _silo
					array_push(_lista, e)
			}
		#endregion
		if array_length(_lista) = 0
			return _res
		#region Seguir las líneas que ya lo llevan
			c = _silo ? ia_cintas() : array_create(0, null_edificio)
			for(j = array_length(c) - 1; j >= 0; j--)
				if c[j].carga_total > 0 and c[j].carga_id = _rss and (ia_grid_camino[# c[j].a, c[j].b] & (1 << _rss)) != 0{
					array_push(_cola, c[j])
					array_push(_res.cintas, c[j])
				}
			len = _silo ? 0 : array_length(ia_emisores)
			for(i = 0; i < len; i++){
				if ia_emisores[i] = id_taladro or tag_camino_o_tunel[ia_emisores[i]]
					continue
				c = edificios_jugador_index[JUGADOR_IA, ia_emisores[i]]
				for(j = array_length(c) - 1; j >= 0; j--)
					if ia_sale(c[j]) = _rss
						array_push(_cola, c[j])
			}
			_marca = ia_nueva_marca()
			while array_length(_cola) > 0{
				e = array_pop(_cola)
				for(j = array_length(e.outputs) - 1; j >= 0; j--){
					o = e.outputs[j]
					k = ia_grid_camino[# o.a, o.b]
					if not tag_camino_o_tunel[o.index] or ia_visitas[# o.a, o.b] = _marca or (k != 0 and (k & (1 << _rss)) = 0)
						continue
					ia_visitas[# o.a, o.b] = _marca
					array_push(_cola, o)
					if tag_edificio_cinta[o.index]
						array_push(_res.cintas, o)
				}
			}
		#endregion
		_res.seca = _silo and array_length(_res.cintas) = 0
		#region Quitar los que no tienen ninguna fuente cerca
			len = array_length(_lista)
			len_2 = array_length(_res.cintas)
			len_3 = array_length(ia_vetas[_rss])
			for(i = 0; i < len; i++){
				e = _lista[i]
				_min = infinity
				for(j = 0; j < len_2; j++)
					_min = min(_min, ia_distancia_celdas(e.a, e.b, _res.cintas[j].a, _res.cintas[j].b))
				for(j = 0; j < len_3; j++){
					v = ia_vetas[_rss, j]
					_min = min(_min, ia_distancia_celdas(e.a, e.b, min(xsize - 1, v[1] + CHUNK_WIDTH div 2), min(ysize - 1, v[2] + CHUNK_HEIGHT div 2)) - IA_VETA_RADIO)
				}
				if _min <= (_silo ? IA_SILO_DISTANCIA : IA_REABASTECER_DISTANCIA) or (len_3 > 0 and ia_desbloqueado(id_puerto_de_carga) and array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) > 0)
					array_push(_res.edificios, e)
			}
		#endregion
		return _res
	}
}
