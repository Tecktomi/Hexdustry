function ia_probar_candidato(c, _obra, _tiles_usados, _prueba = undefined){
	with control{
		var _pl = c[1], _fuentes = _obra.fuentes, _ok = true, _seguido = is_undefined(_prueba), _inicio, _boca, _toma, e, f, i, k, p, q, r
		if _seguido
			_prueba = {paso : -1, activa : false}
		do{
			if _prueba.paso < 0{
				#region Colocar el edificio
					_prueba.inicio = array_length(ia_build_queue)
					_prueba.centrales = variable_clone(ia_centrales)
					_prueba.paso = array_length(_fuentes) + 1
					ds_grid_copy(ia_tiles_prueba, _tiles_usados)
					var len_piezas = array_length(_pl.piezas)
					for(i = 0; i < len_piezas; i++){
						e = _pl.piezas[i]
						p = ia_plantilla_celda(e[2], e[3], c[2], c[3])
						e = [e[0], e[1], p[0], p[1]]
						if i = _pl.boca
							_boca = e
						if i = _pl.toma
							_toma = e
						k = (_obra.producto < 0) ? _fuentes[0].rss : _obra.producto
						if e[0] = id_enrutador
							e[4] = k
						array_push(ia_build_queue, e)
						ia_marcar_celdas(get_size(p[0], p[1], e[1], edificio_size[e[0]]), _tiles_usados, ia_emite[e[0]] ? IA_USADO_EMISOR + k : 1)
					}
					for(i = array_length(_fuentes) - 1; i >= 0 and is_undefined(_obra.tomas); i--)
						_tiles_usados[# _fuentes[i].a, _fuentes[i].b] = true
					_prueba.boca = _boca
					_prueba.toma = _toma
					_prueba.fallidas = array_create(0, 0)
					_prueba.intentos = 0
					_prueba.bombas = _pl.bombas
					_prueba.puestas = 0
					_prueba.tubo = [_toma[0], _toma[1], _toma[2], _toma[3]]
				#endregion
			}
			_inicio = _prueba.inicio
			_boca = _prueba.boca
			_toma = _prueba.toma
			if _prueba.paso > array_length(_fuentes){
				#region Conectar la salida con el núcleo
					if _obra.producto >= 0{
						r = ia_salida_libre(_boca[2], _boca[3], _boca[1], _boca[0], _obra.producto, false, _tiles_usados)
						if not _prueba.activa
							array_push(ia_build_queue, [-1, _obra.producto])
						_ok = r.a >= 0 and ia_camino_nucleo(r.a, r.b, _obra.producto, _tiles_usados, _seguido ? undefined : _prueba)
						if _prueba.activa
							return false
						var len_extras = array_length(_obra.extras)
						for(i = 0; i < len_extras; i++)
							array_push(ia_build_queue, [-3, _obra.extras[i], r.a, r.b])
					}
					array_push(ia_build_queue, [-1, -1])
					_prueba.paso--
				#endregion
			}
			else if _prueba.paso > 0{
				#region Conectar cada fuente
					i = _prueba.paso - 1
					f = _fuentes[i]
					ia_cruces_plan(_inicio, _tiles_usados)
					if is_undefined(_obra.tomas){
						_tiles_usados[# f.a, f.b] = false
						r = ia_bfs(f.a, f.b, get_size(_boca[2], _boca[3], _boca[1], edificio_size[_boca[0]]), _tiles_usados, IA_BFS_MAX, f.rss,,,, _seguido ? undefined : _prueba)
						if is_undefined(r){
							_tiles_usados[# f.a, f.b] = true
							ds_grid_clear(ia_eje_plan, -1)
							return false
						}
						_ok = r.done and ia_camino_atob(f.a, f.b, _boca[2], _boca[3], r.bfs, _tiles_usados, f.rss)
						if _seguido
							ds_grid_destroy(r.bfs)
					}
					else{
						#region Abrir la toma más accesible
							var _copia = ds_grid_create(xsize, ysize), _largo = array_length(ia_build_queue), _tomas = _obra.tomas[i], _celdas = get_size(_boca[2], _boca[3], _boca[1], edificio_size[_boca[0]]), d, j, m, t
							ds_grid_copy(_copia, _tiles_usados)
							ds_grid_clear(ia_grid_contorno, 0)
							ia_version_destinos = -1
							_ok = false
							for(j = array_length(_tomas) - 1; j >= 0 and not _ok; j--){
								if array_contains(_prueba.fallidas, j)
									continue
								t = _tomas[j]
								if check_tile_usado(t.a, t.b, _celdas){
									_ok = ia_abrir_toma(t, f.rss, _celdas, _tiles_usados)
									if not _ok{
										array_push(_prueba.fallidas, j)
										array_resize(ia_build_queue, _largo)
										ds_grid_copy(_tiles_usados, _copia)
									}
								}
								else if not _tiles_usados[# t.a, t.b] and ia_distancia_celdas(_boca[2], _boca[3], t.a, t.b) <= IA_TOMA_DISTANCIA
									ia_grid_contorno[# t.a, t.b] = j + 1
							}
							d = infinity
							for(j = array_length(_tomas) - 1; j >= 0 and not _ok; j--){
								t = _tomas[j]
								if ia_grid_contorno[# t.a, t.b] > 0 and ia_distancia_celdas(_boca[2], _boca[3], t.a, t.b) < d{
									d = ia_distancia_celdas(_boca[2], _boca[3], t.a, t.b)
									p = t
								}
							}
							k = false
							if not is_infinity(d){
								ia_version_cruzables = -1
								r = ia_bfs(p.a, p.b, _celdas, _tiles_usados, IA_TOMA_CELDAS, f.rss,, IA_PUENTE_EDIFICIOS, true, _seguido ? undefined : _prueba)
								if is_undefined(r){
									ds_grid_destroy(_copia)
									ds_grid_clear(ia_eje_plan, -1)
									return false
								}
								e = r.bfs
								if r.done{
									m = ia_grid_contorno[# r.a, r.b] - 1
									t = _tomas[m]
									_ok = ia_abrir_toma(t, f.rss, _celdas, _tiles_usados)
									if _ok{
										ia_version_cruzables = -1
										r = ia_bfs(t.a, t.b, _celdas, _tiles_usados, IA_TOMA_CELDAS, f.rss,, IA_PUENTE_EDIFICIOS)
										_ok = r.done and ia_camino_atob(t.a, t.b, _boca[2], _boca[3], r.bfs, _tiles_usados, f.rss, IA_PUENTE_EDIFICIOS)
										ds_grid_destroy(r.bfs)
									}
									if not _ok{
										array_resize(ia_build_queue, _largo)
										ds_grid_copy(_tiles_usados, _copia)
										array_push(_prueba.fallidas, m)
										k = (++_prueba.intentos < IA_TOMA_INTENTOS)
									}
								}
								if _seguido
									ds_grid_destroy(e)
							}
							ia_version_cruzables = -1
							ds_grid_destroy(_copia)
							if k{
								ds_grid_clear(ia_eje_plan, -1)
								continue
							}
							_prueba.fallidas = array_create(0, 0)
							_prueba.intentos = 0
						#endregion
					}
					if not _ok
						ia_plan_culpa = i
					_prueba.paso--
					ds_grid_clear(ia_eje_plan, -1)
				#endregion
			}
			else{
				#region Llevar el líquido
					if _pl.liquido >= 0{
						e = _prueba.tubo
						if _prueba.bombas > 0 and ia_desbloqueado(id_bomba_hidraulica){
							#region Colocar una bomba
								_prueba.bombas--
								k = array_length(ia_build_queue)
								r = ia_buscar_liquido(e[0], e[1], e[2], e[3], _pl.liquido, true, _tiles_usados)
								if is_undefined(r)
									_prueba.bombas = 0
								else{
									ia_colocar_tuberia(r.ruta, _pl.liquido, _tiles_usados)
									array_push(ia_build_queue, [id_bomba_hidraulica, r.bombas[2], r.bombas[0], r.bombas[1]])
									ia_marcar_celdas(get_size(r.bombas[0], r.bombas[1], r.bombas[2], edificio_size[id_bomba_hidraulica]), _tiles_usados, true)
									if ia_plan_energia(id_bomba_hidraulica, r.bombas[2], r.bombas[0], r.bombas[1], _tiles_usados, true){
										_prueba.puestas++
										k = array_length(r.ruta) - 3
										e = [id_tuberia, 0, r.ruta[k], r.ruta[k + 1]]
										_prueba.tubo = e
									}
									else{
										var len_ia_build_queue = array_length(ia_build_queue)
										for(i = k; i < len_ia_build_queue; i++){
											q = ia_build_queue[i]
											if q[0] >= 0
												ia_marcar_celdas(get_size(q[2], q[3], q[1], edificio_size[q[0]]), _tiles_usados, false)
										}
										array_resize(ia_build_queue, k)
										_prueba.bombas = 0
									}
								}
								if _prueba.bombas > 0 or (not _seguido and _prueba.puestas = 0)
									continue
							#endregion
						}
						_ok = (_prueba.puestas > 0)
						if not _ok and _pl.evaporar and ia_desbloqueado(id_bomba_de_evaporacion){
							r = ia_buscar_liquido(e[0], e[1], e[2], e[3], _pl.liquido, false, _tiles_usados)
							if not is_undefined(r){
								ia_colocar_tuberia(r.ruta, _pl.liquido, _tiles_usados)
								var len_bombas = array_length(r.bombas)
								for(i = 0; i < len_bombas; i += 2)
									array_push(ia_build_queue, [id_bomba_de_evaporacion, 0, r.bombas[i], r.bombas[i + 1]])
								ia_marcar_celdas(r.bombas, _tiles_usados, true)
								_ok = true
							}
						}
						if not _ok
							ia_plan_culpa = -1
					}
				#endregion
				#region Limitar el largo de las cintas
					if _ok{
						k = 0
						for(i = array_length(ia_build_queue) - 1; i >= _inicio; i--)
							k += (ia_build_queue[i][0] >= 0 and tag_edificio_cinta[ia_build_queue[i][0]])
						if k > IA_PLAN_CINTAS{
							ia_plan_culpa = -1
							_ok = false
						}
					}
				#endregion
				_prueba.paso = -1
				if _ok
					return true
			}
			if not _ok{
				_prueba.paso = -1
				array_resize(ia_build_queue, _prueba.inicio)
				ds_grid_copy(_tiles_usados, ia_tiles_prueba)
				ia_centrales = _prueba.centrales
				return false
			}
		}
		until not _seguido
		return false
	}
}
