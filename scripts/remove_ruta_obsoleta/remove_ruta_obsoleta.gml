function remove_ruta_obsoleta(_tiles_usados){
	with control{
		var a = 0, b = 0, d = null_edificio, e = null_edificio, f = null_edificio, i = 0, j = 0, l = null_linea, n = 0, p = array_create(0, 0), v = array_create(0, 0), _dir = 0, _previo = null_edificio, _siguiente = null_edificio, _recta = null_edificio, _refuerzo = false, _quieta = false, _sobra = false, _lista = array_create(0, null_edificio), _libre = (array_length(ia_build_queue) = 0 and array_length(repair_array[JUGADOR_IA]) = 0)
		ia_preparar_recalculo(_tiles_usados)
		#region Proteger las líneas pendientes
			for(i = array_length(ia_lineas) - 1; i >= 0; i--){
				l = ia_lineas[i]
				if not l.abierta{
					for(j = array_length(l.cola) - 1; j >= l.pos; j--){
						p = l.cola[j]
						v = get_size(p[2], p[3], p[1], edificio_size[p[0]])
						for(n = array_length(v) - 2; n >= 0; n -= 2)
							if not edificio_bool[# v[n], v[n + 1]]
								_tiles_usados[# v[n], v[n + 1]] = IA_USADO_PENDIENTE
					}
				}
				else if edificio_bool[# l.sa, l.sb] and (l.suministro or array_length(l.activos) > 0 or ia_taladros_quedan(l) > 0)
					_tiles_usados[# l.sa, l.sb] = true
			}
		#endregion
		#region Vender lo que ya no lleva nada
			_lista = array_concat(ia_cintas(), edificios_jugador_index[JUGADOR_IA, id_enrutador], edificios_jugador_index[JUGADOR_IA, id_selector], edificios_jugador_index[JUGADOR_IA, id_overflow], edificios_jugador_index[JUGADOR_IA, id_tunel], edificios_jugador_index[JUGADOR_IA, id_tunel_salida], edificios_jugador_index[JUGADOR_IA, id_taladro], edificios_jugador_index[JUGADOR_IA, id_taladro_electrico], edificios_jugador_index[JUGADOR_IA, id_generador], edificios_jugador_index[JUGADOR_IA, id_almacen])
			if _libre
				_lista = array_concat(_lista, edificios_jugador_index[JUGADOR_IA, id_cable], edificios_jugador_index[JUGADOR_IA, id_torre_de_alta_tension])
			while array_length(_lista) > 0{
				e = array_pop(_lista)
				if not e.vivo
					continue
				#region Ver si sobra
					if e.index = id_cable or e.index = id_torre_de_alta_tension
						_sobra = (_libre and array_length(e.energia_link) < 2)
					else if e.index = id_generador
						_sobra = (array_length(e.inputs) = 0 and e.carga_total = 0)
					else if tag_edificio_taladro_continuo[e.index] or (ia_es_industria[e.index] and ia_emite[e.index] and not (e.index = id_planta_quimica and e.select = 0))
						_sobra = (array_length(e.outputs) = 0 and not ia_con_mula(1, e.a, e.b))
					else if e.index = id_almacen
						_sobra = not ia_con_mula(1, e.a, e.b)
					else if not tag_camino_o_tunel[e.index]
						_sobra = false
					else if array_length(e.outputs) = 0
						_sobra = true
					else if array_length(e.inputs) = 0 and e.carga_total = 0{
						f = ia_fin_linea(e)
						_sobra = (f = null_edificio or f.index = id_nucleo or f.index = id_enrutador or f.index = id_selector) and (array_length(edificios_jugador_index[JUGADOR_IA, id_refineria_de_metales]) = 0 or (ia_grid_camino[# e.a, e.b] & (1 << idr_uranio_bruto)) = 0)
					}
					else
						_sobra = false
				#endregion
				if not _sobra
					continue
				#region Respetar lo que falta por construir
					_quieta = (_tiles_usados[# e.a, e.b] > 0)
					if edificio_size[e.index] = 1
						for(j = 5; j >= 0 and not _quieta; j--){
							p = ia_saltar_cruces(e.a, e.b, j)
							_quieta = p[0] >= 0 and p[1] >= 0 and p[0] < xsize and p[1] < ysize and _tiles_usados[# p[0], p[1]] > 0 and not edificio_bool[# p[0], p[1]]
						}
					else{
						v = get_arround(e.a, e.b, e.dir, edificio_size[e.index])
						for(j = array_length(v) - 2; j >= 0 and not _quieta; j -= 2)
							_quieta = v[j] >= 0 and v[j + 1] >= 0 and v[j] < xsize and v[j + 1] < ysize and _tiles_usados[# v[j], v[j + 1]] > 0 and not edificio_bool[# v[j], v[j + 1]]
					}
				#endregion
				if _quieta
					continue
				_lista = array_concat(_lista, e.inputs, e.outputs)
				if _libre and edificio_energia[e.index]
					_lista = array_concat(_lista, e.energia_link)
				ia_grid_camino[# e.a, e.b] = 0
				ia_vender(e)
			}
		#endregion
		#region Devolver a cinta los cruces y selectores que ya no hacen falta
			_lista = array_concat(edificios_jugador_index[JUGADOR_IA, id_cruce], edificios_jugador_index[JUGADOR_IA, id_selector])
			for(i = array_length(_lista) - 1; i >= 0; i--){
				e = _lista[i]
				a = e.a
				b = e.b
				n = 0
				if e.index = id_selector{
					if array_length(e.inputs) = 0 or array_length(e.outputs) != 1 or edificio_tras_cruces(a, b, e.dir, JUGADOR_IA) != e.outputs[0]
						continue
					n = 1
					_dir = e.dir
					_previo = e.inputs[0]
					_siguiente = e.outputs[0]
				}
				_quieta = (_tiles_usados[# a, b] != 0)
				for(j = 5; j >= 0 and not _quieta; j--){
					p = ia_saltar_cruces(a, b, j)
					_quieta = p[0] >= 0 and p[1] >= 0 and p[0] < xsize and p[1] < ysize and _tiles_usados[# p[0], p[1]] != 0 and not edificio_bool[# p[0], p[1]]
				}
				if _quieta
					continue
				if e.index = id_cruce
					for(j = 2; j >= 0; j--){
						d = edificio_tras_cruces(a, b, j, JUGADOR_IA)
						f = edificio_tras_cruces(a, b, j + 3, JUGADOR_IA)
						if d = null_edificio or f = null_edificio
							continue
						if array_contains(d.outputs, f){
							n++
							_dir = j + 3
							_previo = d
							_siguiente = f
						}
						else if array_contains(f.outputs, d){
							n++
							_dir = j
							_previo = f
							_siguiente = d
						}
					}
				if n = 0
					ia_vender(e)
				else if n = 1{
					_refuerzo = ia_contacto_ajeno(a, b, -1, _tiles_usados) or not ia_acepta(_siguiente, _dir)
					#region Dejarlo si al cambiarlo entraría otra línea o se cortaría una entrada
						_recta = edificio_tras_cruces(a, b, (_dir + 3) mod 6, JUGADOR_IA)
						if e.index = id_cruce{
							for(j = 5; j >= 0; j--){
								d = edificio_tras_cruces(a, b, j, JUGADOR_IA)
								if d != null_edificio and d != _recta and tag_edificio_cinta[d.index] and d.dir = (j + 3) mod 6
									break
							}
						}
						else
							for(j = _refuerzo ? array_length(e.inputs) - 1 : -1; j >= 0; j--)
								if e.inputs[j] != _recta and not tag_edificio_cinta_reforzada[e.inputs[j].index]
									break
						if j >= 0
							continue
					#endregion
					construir(_refuerzo ? id_cinta_reforzada : (tag_edificio_cinta_veloz[_previo.index] ? id_cinta_rapida : id_cinta_transportadora), _dir, a, b, false, true, JUGADOR_IA)
					ia_grid_camino[# a, b] = ia_grid_camino[# _previo.a, _previo.b]
				}
			}
		#endregion
	}
}
