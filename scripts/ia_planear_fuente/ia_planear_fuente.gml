function ia_planear_fuente(r, _fallos, _tiles_usados){
	with control{
		var _rss = r.entradas[0][0], _anclas = array_create(0, array_create(4, 0)), _cerca = array_create(0, 0), f = {flag : false}, _obra = null_obra, _lista = array_create(0, null_edificio), a = 0, b = 0, c = 0, d = array_create(0, 0), e = null_edificio, i = 0, j = 0, m = 0
		var _largo = 0, len = 0, _cintas = array_create(0, null_edificio)
		var _cercanas = array_create(0, array_create(0, 0)), _celda = array_create(0, 0), _camino = null_camino, _ruta = null_ruta
		var _taladros = array_create(0, null_edificio), _sueltas = array_create(0, null_edificio), _lejos = 0
		ia_plan_fuentes = [array_create(0, 0), array_create(0, 0)]
		#region Elegir junto a qué se construye
			e = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
			if r.liquido = idl_acido{
				_lista = ia_plantas(0)
				if array_length(_lista) = 0
					return false
				e = _lista[_fallos mod array_length(_lista)]
				ia_medir_acido(_lista)
			}
			_cerca = [e.a, e.b]
		#endregion
		if r.ore >= 0{
			#region Elegir los mejores sitios sobre la mena
				_taladros = edificios_jugador_index[JUGADOR_IA, r.fabrica]
				for(i = array_length(ia_sitios_uranio) - 3; i >= 0; i -= 3){
					a = ia_sitios_uranio[i]
					b = ia_sitios_uranio[i + 1]
					m = ia_sitios_uranio[i + 2]
					if ia_fallo_horno(a, b, r.rss) or not ia_solido_libre(a, b, m, edificio_size[r.fabrica], _tiles_usados)
						continue
					c = ia_rendimiento_uranio(a, b, m)
					if c <= 0
						continue
					_lejos = array_length(_taladros) > 0 ? infinity : ia_grid_real[# a, b]
					for(j = array_length(_taladros) - 1; j >= 0; j--)
						_lejos = min(_lejos, ia_distancia_celdas(a, b, _taladros[j].a, _taladros[j].b))
					array_push(_anclas, [_lejos - IA_URANIO_PESO * c, a, b, m])
				}
				if array_length(_anclas) = 0
					return false
				array_sort(_anclas, ia_comparar)
				_cerca = [_anclas[0][1], _anclas[0][2]]
			#endregion
		}
		#region Elegir de dónde sale
			if ia_subproducto[_rss] < 0 or array_length(ia_procesos[_rss]) > 0
				f = ia_find_fuente(r.entradas[0], _tiles_usados, _cerca)
			if f.flag
				ia_plan_fuentes[0] = [f.rss, f.ta, f.tb]
			else{
				#region Marcar las cintas que ya lo llevan a otros taladros
					for(i = array_length(_taladros) - 1; i >= 0; i--){
						_lista = array_concat(array_create(0, null_edificio), _taladros[i].inputs)
						while array_length(_lista) > 0{
							e = array_pop(_lista)
							if not tag_camino_o_tunel[e.index] or ia_grid_camino[# e.a, e.b] != 0
								continue
							ia_grid_camino[# e.a, e.b] = 1 << _rss
							array_push(_sueltas, e)
							_lista = array_concat(_lista, e.inputs)
						}
					}
				#endregion
				#region Tomarlo de la línea más cercana que lo lleva
					_cintas = ia_cintas()
					_largo = array_length(ia_build_queue)
					_cercanas = array_create(0, array_create(3, 0))
					for(i = array_length(_cintas) - 1; i >= 0; i--){
						e = _cintas[i]
						if ia_grid_camino[# e.a, e.b] & (1 << _rss)
							array_push(_cercanas, [ia_distancia_celdas(_cerca[0], _cerca[1], e.a, e.b), e.a, e.b])
					}
					array_sort(_cercanas, ia_comparar)
					ia_version_destinos = -1
					ds_grid_copy(ia_tiles_copia, _tiles_usados)
					len = array_length(_cercanas)
					for(i = 0; i < len and not f.flag; i++){
						_celda = _cercanas[(i + _fallos * IA_TOMA_SALTO) mod len]
						for(j = 0; j < 6 and not f.flag; j++){
							d = next_to(_celda[1], _celda[2], j)
							if not ia_celda_libre(d[0], d[1], _tiles_usados) or ia_contacto_ajeno(d[0], d[1], _rss, _tiles_usados)
								continue
							ds_grid_clear(usable_grid_real, infinity)
							_camino = ia_camino_recurso(d[0], d[1], [_rss], usable_grid_real, 3, _tiles_usados)
							if _camino.done and _camino.a >= 0 and _camino.b >= 0 and _camino.a < xsize and _camino.b < ysize and not _tiles_usados[# _camino.a, _camino.b]{
								#region Comprobar que se puede salir de la toma
									_ruta = ia_bfs(_camino.a, _camino.b, _cerca, _tiles_usados, 0, _rss)
									ds_grid_destroy(_ruta.bfs)
									if not _ruta.encerrado
										f = {flag : true, a : _camino.a, b : _camino.b, rss : _rss, sale : _rss, orig : undefined}
								#endregion
							}
							if not f.flag{
								array_resize(ia_build_queue, _largo)
								ds_grid_copy(_tiles_usados, ia_tiles_copia)
							}
						}
					}
				#endregion
			}
			for(i = array_length(_sueltas) - 1; i >= 0; i--)
				ia_grid_camino[# _sueltas[i].a, _sueltas[i].b] = 0
			#region Tomarlo junto a la fábrica que lo produce
				_lista = (f.flag or r.ore < 0) ? array_create(0, null_edificio) : edificios_jugador_index[JUGADOR_IA, ia_subproducto[_rss]]
				for(i = array_length(_lista) - 1; i >= 0 and not f.flag; i--){
					e = _lista[i]
					if ia_sale(e) != _rss
						continue
					_celda = get_arround(e.a, e.b, e.dir, edificio_size[e.index])
					for(j = array_length(_celda) - 2; j >= 0 and not f.flag; j -= 2){
						a = _celda[j]
						b = _celda[j + 1]
						if not ia_celda_libre(a, b, _tiles_usados) or ia_contacto_ajeno(a, b, _rss, _tiles_usados)
							continue
						_ruta = ia_bfs(a, b, _cerca, _tiles_usados, 0, _rss)
						ds_grid_destroy(_ruta.bfs)
						if not _ruta.encerrado
							f = {flag : true, a : a, b : b, rss : _rss, sale : _rss, orig : undefined}
					}
				}
			#endregion
			if not f.flag
				return false
		#endregion
		_tiles_usados[# f.a, f.b] = true
		_obra = ia_crear_obra(r.plantillas, [{a : f.a, b : f.b, rss : f.sale, orig : f.orig}], r.rss, r.extras)
		if r.liquido = idl_acido and (_fallos & 1)
			ia_iniciar_plan(r, _obra, _cerca[0], _cerca[1], _tiles_usados)
		else
			ia_iniciar_plan(r, _obra, f.a, f.b, _tiles_usados)
		if r.ore >= 0{
			ia_plan_fuentes[1] = [r.rss, _cerca[0], _cerca[1]]
			ia_plan.cands = ia_evaluar_anclas(_anclas, _obra, ia_tiles_plan)
			ia_plan.sitio = true
			ia_plan.fase = IA_FASE_PROBAR
			if array_length(ia_plan.cands) = 0{
				array_push(ia_fallos_horno, r.rss, _cerca[0], _cerca[1])
				return false
			}
		}
		return true
	}
}
