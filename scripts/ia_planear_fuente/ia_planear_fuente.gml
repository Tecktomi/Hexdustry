function ia_planear_fuente(r, _fallos, _tiles_usados){
	with control{
		var _rss = r.entradas[0][0], _anclas = array_create(0, array_create(4, 0)), _cerca = array_create(0, 0), f = {flag : false}, _obra = null_obra, _lista = array_create(0, null_edificio), _vetas = array_create(0, array_create(0, 0)), a = 0, b = 0, c = 0, d = array_create(0, 0), e = null_edificio, i = 0, j = 0, k = 0, m = 0, n = 0, v = array_create(0, 0)
		var _largo = 0, len = 0, _cola = array_create(0, 0), _tubos = array_create(0, null_edificio), _cintas = array_create(0, null_edificio)
		var _cercanas = array_create(0, array_create(0, 0)), _celda = array_create(0, 0), _camino = null_camino, _ruta = null_ruta
		ia_plan_fuentes = [array_create(0, 0), array_create(0, 0)]
		#region Elegir junto a qué se construye
			e = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
			if r.liquido = idl_acido{
				_lista = ia_plantas(0)
				e = _lista[_fallos mod array_length(_lista)]
				#region Medir la distancia a la red de ácido
					ds_grid_clear(ia_grid_acido, infinity)
					for(i = array_length(_lista) - 1; i >= 0; i--){
						_tubos = _lista[i].flujo.edificios
						for(j = array_length(_tubos) - 1; j >= 0; j--){
							v = get_size(_tubos[j].a, _tubos[j].b, _tubos[j].dir, edificio_size[_tubos[j].index])
							for(k = array_length(v) - 2; k >= 0; k -= 2)
								if ia_grid_acido[# v[k], v[k + 1]] != 0{
									ia_grid_acido[# v[k], v[k + 1]] = 0
									array_push(_cola, v[k], v[k + 1])
								}
						}
					}
					ia_distancia_liquido(ia_grid_acido, _cola)
				#endregion
			}
			_cerca = [e.a, e.b]
		#endregion
		if r.ore >= 0{
			#region Elegir los mejores sitios sobre la mena
				_vetas = ia_ordenar_vetas(r.rss, undefined, 0)
				n = array_length(_vetas)
				for(i = 0; i < n and (i < IA_URANIO_VETAS or array_length(_anclas) = 0); i++)
					for(k = CHUNK_WIDTH * CHUNK_HEIGHT - 1; k >= 0; k--){
						a = _vetas[i][1] + k mod CHUNK_WIDTH
						b = _vetas[i][2] + k div CHUNK_WIDTH
						if a >= xsize or b >= ysize or ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA or ia_fallo_horno(a, b, r.rss)
							continue
						for(m = 0; m < 2; m++){
							if not ia_solido_libre(a, b, m, edificio_size[r.fabrica], _tiles_usados)
								continue
							v = get_size(a, b, m, edificio_size[r.fabrica] + 2)
							c = 0
							for(j = array_length(v) - 2; j >= 0; j -= 2)
								c += (v[j] >= 0 and v[j + 1] >= 0 and v[j] < xsize and v[j + 1] < ysize and ore[# v[j], v[j + 1]] = r.ore)
							if c >= IA_URANIO_CELDAS
								array_push(_anclas, [ia_grid_real[# a, b] - 2 * c, a, b, m])
						}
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
							if d[0] < 0 or d[1] < 0 or d[0] >= xsize or d[1] >= ysize or _tiles_usados[# d[0], d[1]] or edificio_bool[# d[0], d[1]] or not terreno_cinta[terreno[# d[0], d[1]]] or ia_contacto_ajeno(d[0], d[1], _rss, _tiles_usados)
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
