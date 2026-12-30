function ia_planear_tomas(_receta, _plantillas, _producto, _materiales, _fallos, _tiles_usados, _extras = array_create(0, 0), _hueco = undefined){
	with control{
		var _pide = variable_clone(_materiales), _tomas = array_create(array_length(_pide)), _centros = array_create(0, array_create(3, 0)), _fuentes = array_create(0, {a : 0, b : 0, rss : 0}), _min = 0, _marca = 0, _viva = 0, _lista = array_create(0, null_edificio), m = -1, _mineral = array_create(array_length(_pide), false), d = 0, e = null_edificio, i = 0, j = 0, k = 0, n = 0, p = array_create(0, 0)
		var len = 0, _ore = 0, _suma = 0, _base = 0, len_3 = 0, len_2 = 0, _emisor = 0, _clave = "", _fabricas = array_create(0, null_edificio)
		var _cambios = array_create(0, array_create(0, 0)), _celdas = array_create(0, 0), _cola = array_create(0, null_edificio), _celda = array_create(0, 0)
		var _cercanas = array_create(0, array_create(0, 0)), _centro = array_create(0, 0), _queda = {}, _camino = null_camino, _receta_toma = null_receta
		var _obra = null_obra, _toma = null_toma, _fuente = null_fuente, _sigue = false, _origen = array_create(0, null_edificio)
		var _pieza = _plantillas[0].piezas[0], _mar = (tag_edificio_fabrica_drones[_pieza[0]] and tag_dron_marino[_pieza[4]]), _costa = _mar ? campo_de_equipo(JUGADOR_IA, true).dis : -1
		#region Reunir las celdas donde se puede abrir una toma de cada material
			_lista = ia_cintas()
			ia_version_destinos = -1
			ds_grid_copy(ia_tiles_copia, _tiles_usados)
			ds_grid_clear(usable_grid_real, infinity)
			len = array_length(_pide)
			for(k = 0; k < len; k++){
				_tomas[k] = array_create(0, {a : 0, b : 0, oa : 0, ob : 0, ca : 0, cb : 0, pieza : array_create(0, 0)})
				_mineral[k] = (_pide[k] != idr_uranio_bruto and array_get_index(ore_recurso, _pide[k]) >= 0)
				_sigue = _mineral[k] or (_pide[k] = idr_uranio_enriquecido and _producto < 0)
				if _sigue{
					#region Marcar las cintas a las que aún les llega mineral o lo que sale de la planta de enriquecimiento
						_queda = {}
						_ore = array_get_index(ore_recurso, _pide[k])
						_cola = array_create(0, null_edificio)
						_origen = edificios_jugador_index[JUGADOR_IA, _mineral[k] ? id_taladro : id_planta_de_enriquecimiento]
						for(i = array_length(_origen) - 1; i >= 0; i--){
							e = _origen[i]
							if _mineral[k] and ia_taladro_rss(e.a, e.b, e.dir) != _pide[k]
								continue
							_suma = _mineral[k] ? ia_taladro_reserva(e.a, e.b, e.dir, _ore) : IA_TOMA_MENA
							_viva = ia_nueva_marca()
							array_push(_cola, e)
							while array_length(_cola) > 0{
								e = array_pop(_cola)
								for(j = array_length(e.outputs) - 1; j >= 0; j--)
									if tag_camino_o_tunel[e.outputs[j].index] and ia_visitas[# e.outputs[j].a, e.outputs[j].b] != _viva{
										ia_visitas[# e.outputs[j].a, e.outputs[j].b] = _viva
										_clave = string(e.outputs[j].a + e.outputs[j].b * xsize)
										_queda[$ _clave] = (_queda[$ _clave] ?? 0) + _suma
										array_push(_cola, e.outputs[j])
									}
							}
						}
					#endregion
				}
				_marca = ia_nueva_marca()
				len_2 = array_length(_lista)
				for(i = 0; i < len_2; i++){
					e = _lista[i]
					if _sigue and (_queda[$ string(e.a + e.b * xsize)] ?? 0) < IA_TOMA_MENA
						continue
					for(j = 0; j < 6 and ia_grid_camino[# e.a, e.b] & (1 << _pide[k]); j++){
						p = next_to(e.a, e.b, j)
						if not ia_celda_libre(p[0], p[1], _tiles_usados) or ia_visitas[# p[0], p[1]] = _marca
							continue
						ia_visitas[# p[0], p[1]] = _marca
						if ia_contacto_ajeno(p[0], p[1], _pide[k], _tiles_usados)
							continue
						_camino = ia_camino_recurso(p[0], p[1], [_pide[k]], usable_grid_real, 3, _tiles_usados)
						if _camino.done{
							array_push(_tomas[k], {a : _camino.a, b : _camino.b, oa : p[0], ob : p[1], ca : e.a, cb : e.b, pieza : array_create(0, 0)})
							array_resize(ia_build_queue, 0)
							ds_grid_copy(_tiles_usados, ia_tiles_copia)
						}
						ds_grid_set_region(usable_grid_real, max(0, p[0] - 4), max(0, p[1] - 4), min(xsize - 1, p[0] + 4), min(ysize - 1, p[1] + 4), infinity)
					}
				}
				#region Añadir las celdas junto a las fábricas que lo producen
					_receta_toma = ia_receta(_pide[k])
					_fabricas = (_pide[k] = idr_uranio_bruto or (array_length(_tomas[k]) > 0 and (_fallos & 1) = 0) or is_undefined(_receta_toma) or _receta_toma.fabrica < 0 or _receta_toma.fabrica = id_refineria_de_petroleo) ? array_create(0, null_edificio) : (_receta_toma.modo >= 0 ? ia_plantas(_receta_toma.modo) : edificios_jugador_index[JUGADOR_IA, _receta_toma.fabrica])
					for(i = array_length(_fabricas) - 1; i >= 0; i--){
						e = _fabricas[i]
						#region Ver si está haciendo ese producto
							_cambios = ia_transformaciones[e.index]
							if not is_undefined(_cambios) and _receta_toma.modo < 0{
								for(j = array_length(_cambios) - 1; j >= 0; j--)
									if (e.carga[_cambios[j][0]] > 0 or e.carga[_cambios[j][1]] > 0) != (_cambios[j][1] = _pide[k])
										break
								if j >= 0
									continue
							}
						#endregion
						_celdas = get_arround(e.a, e.b, e.dir, edificio_size[e.index])
						for(n = array_length(_celdas) - 2; n >= 0; n -= 2){
							p = [_celdas[n], _celdas[n + 1]]
							if not ia_celda_libre(p[0], p[1], _tiles_usados)
								continue
							for(j = 5; j >= 0; j--){
								_celda = next_to(p[0], p[1], j)
								if _celda[0] < 0 or _celda[1] < 0 or _celda[0] >= xsize or _celda[1] >= ysize or edificio_id[# _celda[0], _celda[1]] = e
									continue
								_emisor = ia_emisor(p[0], p[1], j, _tiles_usados)
								if _emisor >= 0 and _emisor != _pide[k]
									break
							}
							if j < 0
								array_push(_tomas[k], {a : p[0], b : p[1], oa : -1, ob : -1, ca : p[0], cb : p[1], pieza : [-1, e.dir, e.a, e.b, e.index]})
						}
					}
				#endregion
				if not _mineral[k] and (m < 0 or array_length(_tomas[k]) < array_length(_tomas[m]))
					m = k
			}
		#endregion
		#region Buscar dónde pasan más juntas
			_cercanas = array_create(0, array_create(3, 0))
			for(_base = is_undefined(_hueco) ? len - 1 : -1; _base >= 0; _base--){
				if _mineral[_base]
					continue
				n = array_length(_tomas[_base])
				for(i = 0; i < n; i += max(1, n div IA_EJERCITO_MUESTRAS)){
					_toma = _tomas[_base][i]
					d = 0
					for(k = 0; k < len; k++){
						_min = _mineral[k] ? IA_TOMA_DISTANCIA : infinity
						for(j = array_length(_tomas[k]) - 1; j >= 0 and k != _base; j--)
							_min = min(_min, ia_distancia_celdas(_toma.a, _toma.b, _tomas[k][j].a, _tomas[k][j].b))
						if k != _base
							d += _min
					}
					if not is_infinity(d) and (not _mar or not is_infinity(ds_grid_get_min(_costa, max(0, _toma.ca - IA_BARCO_COSTA), max(0, _toma.cb - 2 * IA_BARCO_COSTA), min(xsize - 1, _toma.ca + IA_BARCO_COSTA), min(ysize - 1, _toma.cb + 2 * IA_BARCO_COSTA))))
						array_push(_cercanas, [d, _toma.ca, _toma.cb])
				}
			}
			array_sort(_cercanas, ia_comparar)
			len_2 = array_length(_cercanas)
			for(i = 0; i < len_2; i++){
				len_3 = array_length(_centros)
				for(j = 0; j < len_3; j++)
					if ia_distancia_celdas(_cercanas[i][1], _cercanas[i][2], _centros[j][1], _centros[j][2]) < IA_EJERCITO_SEPARACION
						break
				if j = len_3
					array_push(_centros, _cercanas[i])
			}
		#endregion
		if not is_undefined(_hueco) and (array_length(_tomas[m]) > 0 or (array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) > 0 and ia_desbloqueado(id_puerto_de_carga)))
			_centros = [[0, _hueco[0], _hueco[1]]]
		if array_length(_centros) = 0{
			ia_falta_toma(_pide[m])
			return false
		}
		#region Elegir un centro con todos los materiales, con un taladro propio como toma de cada mineral
			len_2 = array_length(_centros)
			for(i = 0; i < len_2; i++){
				_centro = _centros[(_fallos + i) mod len_2]
				for(k = 0; k < len; k++){
					if not _mineral[k]
						continue
					n = array_length(ia_build_queue)
					ds_grid_copy(ia_tiles_copia, _tiles_usados)
					_fuente = ia_find_fuente([_pide[k]], _tiles_usados, [_centro[1], _centro[2]])
					if _fuente.flag and ia_distancia_celdas(_fuente.a, _fuente.b, _centro[1], _centro[2]) <= IA_TOMA_DISTANCIA
						array_push(_tomas[k], {a : _fuente.a, b : _fuente.b, oa : -1, ob : -1, ca : _fuente.a, cb : _fuente.b, pieza : ia_build_queue[array_length(ia_build_queue) - 1]})
					array_resize(ia_build_queue, n)
					ds_grid_copy(_tiles_usados, ia_tiles_copia)
					for(j = array_length(_tomas[k]) - 1; j >= 0; j--)
						if ia_distancia_celdas(_tomas[k][j].a, _tomas[k][j].b, _centro[1], _centro[2]) <= IA_TOMA_DISTANCIA
							break
					if j < 0
						break
				}
				if k = len
					break
			}
			if i = len_2
				return false
		#endregion
		array_push(_tomas, _tomas[m])
		array_push(_pide, _pide[m])
		array_delete(_tomas, m, 1)
		array_delete(_pide, m, 1)
		len = array_length(_pide)
		for(k = 0; k < len; k++)
			array_push(_fuentes, {a : _centro[1], b : _centro[2], rss : _pide[k]})
		ia_plan_culpa = -1
		ia_plan_fuentes = [array_create(0, 0), array_create(0, 0)]
		_obra = ia_crear_obra(_plantillas, _fuentes, _producto, _extras,,, _tomas)
		_obra.hueco = _hueco
		return ia_iniciar_plan(_receta, _obra, _centro[1], _centro[2], _tiles_usados)
	}
}