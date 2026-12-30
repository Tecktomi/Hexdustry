function ia_probar_candidato(c, _obra, _tiles_usados, _prueba = undefined){
	with control{
		var _pl = c[1], _fuentes = _obra.fuentes, _ok = true, _seguido = is_undefined(_prueba), _inicio = 0, _boca = array_create(0, 0), _toma = array_create(0, 0), e = array_create(0, 0), f = null_fuente, i = 0, k = 0, p = array_create(0, 0), q = array_create(0, 0)
		var len = 0, _copia_mula = -1, _corte = 0, _min = 0, len_2 = 0, a = 0, b = 0, m = 0, d = 0, j = 0, _mula = false, _prioritaria = false, _fallo = false, _evitar = false
		var _extras = array_create(0, 0), _tomas = array_create(0, null_toma), _celdas = array_create(0, 0), t = null_toma, _nucleo = null_edificio
		var _salida = {a : -1, b : -1, dis : 0, vecinos : 0}, _ruta = null_ruta, _elegida = null_toma
		var _tuberia = {ruta : array_create(0, 0), bombas : array_create(0, 0)}, _almacen = undefined, _carbon = undefined, _bomba = array_create(0, 0), _lista = array_create(0, null_edificio)
		if _seguido
			_prueba = {paso : -1, activa : false}
		do{
			if _prueba.paso < 0{
				#region Colocar el edificio
					_prueba.inicio = array_length(ia_build_queue)
					_prueba.centrales = variable_clone(ia_centrales)
					_prueba.paso = array_length(_fuentes) + 1
					ds_grid_copy(ia_tiles_prueba, _tiles_usados)
					len = array_length(_pl.piezas)
					for(i = 0; i < len; i++){
						e = _pl.piezas[i]
						p = ia_plantilla_celda(e[2], e[3], c[2], c[3])
						e = [e[0], e[1], p[0], p[1]]
						if array_length(_pl.piezas[i]) > 4 and _pl.piezas[i][4] >= 0
							e[4] = _pl.piezas[i][4]
						if i = _pl.boca
							_boca = e
						if i = _pl.toma
							_toma = e
						k = (_obra.producto < 0) ? _fuentes[0].rss : _obra.producto
						if _obra.pegado and (e[0] = id_enrutador or e[0] = id_overflow)
							k = rss_max
						else if e[0] = id_enrutador
							e[4] = k
						else if e[0] = id_tuberia and _pl.desecho >= 0
							e[4] = edificio_flujo_liquido[_boca[0], 0]
						array_push(ia_build_queue, e)
						ia_marcar_celdas(get_size(p[0], p[1], e[1], edificio_size[e[0]]), _tiles_usados, ia_emite[e[0]] ? IA_USADO_EMISOR + k : 1)
					}
					for(i = array_length(_pl.reserva) - 1; i >= 0; i--){
						p = ia_plantilla_celda(_pl.reserva[i][1], _pl.reserva[i][2], c[2], c[3])
						array_push(ia_build_queue, [-6, _pl.reserva[i][0], p[0], p[1]])
						ia_marcar_celdas(get_size(p[0], p[1], _pl.reserva[i][0], edificio_size[id_planta_de_enriquecimiento]), _tiles_usados, IA_USADO_EMISOR + _obra.producto)
					}
					for(i = array_length(_fuentes) - 1; i >= 0 and is_undefined(_obra.tomas); i--)
						_tiles_usados[# _fuentes[i].a, _fuentes[i].b] = true
					_prueba.boca = _boca
					_prueba.toma = _toma
					_prueba.fallidas = array_create(0, 0)
					_prueba.aguas = array_create(0, 0)
					_prueba.intentos = 0
					_prueba.abierta = -1
					_prueba.bombas = _pl.bombas
					_prueba.puestas = 0
					_prueba.carbon = undefined
					_prueba.tubo = [_toma[0], _toma[1], _toma[2], _toma[3]]
				#endregion
			}
			_inicio = _prueba.inicio
			_boca = _prueba.boca
			_toma = _prueba.toma
			if _prueba.paso > array_length(_fuentes){
				#region Conectar la salida con el núcleo
					_nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
					if _obra.pegado{
						_extras = array_concat([_obra.producto], _obra.extras)
						for(i = array_length(c[6]) - 2; i >= 0; i -= 2)
							for(j = array_length(_extras) - 1; j >= 0; j--)
								array_push(ia_build_queue, [-3, _extras[j], c[6][i], c[6][i + 1]])
					}
					else if _obra.producto >= 0 and not _prueba.activa and ia_subproducto[_obra.producto] < 0 and _pl.desecho < 0 and ia_ruta_mula(array_concat([_obra.producto], _boca[0] = id_taladro_de_explosion ? ia_arranca(_boca, _obra.producto) : _obra.extras), _boca, [id_nucleo, 0, _nucleo.a, _nucleo.b], _tiles_usados)
						_ok = true
					else if _obra.producto >= 0{
						if array_length(_pl.salida) > 0{
							p = ia_plantilla_celda(_pl.salida[0], _pl.salida[1], c[2], c[3])
							_salida = {a : p[0], b : p[1]}
						}
						else
							_salida = ia_salida_libre(_boca[2], _boca[3], _boca[1], _boca[0], _obra.producto, false, _tiles_usados)
						if not _prueba.activa
							array_push(ia_build_queue, [-1, _obra.producto])
						_ok = _salida.a >= 0 and ia_camino_nucleo(_salida.a, _salida.b, _obra.producto, _tiles_usados, _seguido ? undefined : _prueba)
						if _prueba.activa
							return false
						#region Anotar por dónde sigue la línea a la que se une
							_prueba.aguas = array_create(0, 0)
							a = ia_atob_fin_a
							b = ia_atob_fin_b
							for(i = xsize * ysize; i > 0 and _ok and _obra.producto = idr_uranio_enriquecido; i--){
								if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b] or not tag_camino_o_tunel[edificio_id[# a, b].index]
									break
								array_push(_prueba.aguas, a, b)
								p = ia_avanzar(edificio_id[# a, b])
								a = p[0]
								b = p[1]
							}
						#endregion
						_extras = (_boca[0] = id_taladro_de_explosion) ? ia_arranca(_boca, _obra.producto) : _obra.extras
						if array_length(_pl.reserva) > 0{
							_extras = array_concat([_obra.producto], _extras)
							p = ia_plantilla_celda(_pl.piezas[1][2], _pl.piezas[1][3], c[2], c[3])
							_salida = {a : p[0], b : p[1]}
						}
						len = array_length(_extras)
						for(i = 0; i < len; i++)
							array_push(ia_build_queue, [-3, _extras[i], _salida.a, _salida.b])
						if _pl.desecho >= 0{
							e = ia_build_queue[_inicio + _pl.desecho]
							ia_marcar_celdas(get_size(e[2], e[3], e[1], edificio_size[e[0]]), _tiles_usados, IA_USADO_EMISOR + ia_edificio_sale[e[0]])
						}
					}
					array_push(ia_build_queue, [-1, -1])
					_prueba.paso--
				#endregion
			}
			else if _prueba.paso > 0{
				#region Conectar cada fuente
					i = _prueba.paso - 1
					f = _fuentes[i]
					_mula = false
					if is_undefined(_obra.tomas) and is_undefined(_obra.destino) and not _prueba.activa{
						#region Llevarla con Mulas
							if not is_undefined(f.orig)
								_mula = ia_ruta_mula([f.rss], f.orig, _boca, _tiles_usados)
							else if array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) > 0 and ia_distancia_celdas(f.a, f.b, _boca[2], _boca[3]) >= IA_MULA_CELDAS{
								#region Juntar en un almacén lo que sale de la línea
									_copia_mula = ds_grid_create(xsize, ysize)
									_corte = array_length(ia_build_queue)
									_min = infinity
									_almacen = undefined
									len = min(xsize - 1, f.a + IA_ALMACEN_RADIO)
									len_2 = min(ysize - 1, f.b + 2 * IA_ALMACEN_RADIO)
									ds_grid_copy(_copia_mula, _tiles_usados)
									for(a = max(0, f.a - IA_ALMACEN_RADIO); a <= len; a++)
										for(b = max(0, f.b - 2 * IA_ALMACEN_RADIO); b <= len_2; b++){
											k = ia_distancia_celdas(a, b, f.a, f.b)
											if k >= _min or k > IA_ALMACEN_RADIO
												continue
											for(m = 0; m < 2; m++)
												if ia_solido_libre(a, b, m, edificio_size[id_almacen], _tiles_usados) and not ia_salida_libre(a, b, m, id_almacen, f.rss, false, _tiles_usados).vecinos{
													_min = k
													_almacen = [id_almacen, m, a, b]
												}
										}
									if not is_undefined(_almacen){
										q = get_size(_almacen[2], _almacen[3], _almacen[1], edificio_size[id_almacen])
										array_push(ia_build_queue, _almacen)
										ia_marcar_celdas(q, _tiles_usados, IA_USADO_EMISOR + f.rss)
										_mula = ia_ruta_mula([f.rss], _almacen, _boca, _tiles_usados)
										if _mula{
											ia_cruces_plan(_inicio, _tiles_usados)
											_tiles_usados[# f.a, f.b] = false
											_ruta = ia_bfs(f.a, f.b, q, _tiles_usados, IA_BFS_MAX, f.rss)
											_mula = _ruta.done and ia_camino_atob(f.a, f.b, _almacen[2], _almacen[3], _ruta.bfs, _tiles_usados, f.rss)
											ds_grid_destroy(_ruta.bfs)
										}
									}
									if not _mula{
										array_resize(ia_build_queue, _corte)
										ds_grid_copy(_tiles_usados, _copia_mula)
									}
									ds_grid_destroy(_copia_mula)
								#endregion
							}
						#endregion
					}
					if not _mula
						ia_cruces_plan(_inicio, _tiles_usados)
					if _mula
						_ok = true
					else if is_undefined(_obra.tomas){
						_prioritaria = (_obra.pegado or _obra.producto >= 0 and ia_receta(_obra.producto).opcional and ia_orden_fallos[ia_queue_producir * 100 + _obra.producto] > 0) ? IA_PUENTE_EDIFICIOS : false
						_tiles_usados[# f.a, f.b] = false
						_ruta = ia_bfs(f.a, f.b, get_size(_boca[2], _boca[3], _boca[1], edificio_size[_boca[0]]), _tiles_usados, _boca[0] = id_taladro_de_explosion ? IA_BFS_TOPE : IA_BFS_MAX, f.rss,, _prioritaria,, _seguido ? undefined : _prueba)
						if is_undefined(_ruta){
							_tiles_usados[# f.a, f.b] = true
							ds_grid_clear(ia_eje_plan, -1)
							return false
						}
						_ok = _ruta.done and ia_camino_atob(f.a, f.b, _boca[2], _boca[3], _ruta.bfs, _tiles_usados, f.rss, _prioritaria)
						if _seguido
							ds_grid_destroy(_ruta.bfs)
					}
					else{
						#region Abrir la toma más accesible
							_tomas = _obra.tomas[i]
							_celdas = get_size(_boca[2], _boca[3], _boca[1], edificio_size[_boca[0]])
							_ok = false
							_fallo = false
							_evitar = false
							if _prueba.abierta < 0{
								_prueba.largo = array_length(ia_build_queue)
								ds_grid_copy(ia_tiles_toma, _tiles_usados)
								ds_grid_clear(ia_grid_contorno, 0)
								ia_version_destinos = -1
								for(j = array_length(_tomas) - 1; j >= 0 and not _ok; j--){
									t = _tomas[j]
									if array_contains(_prueba.fallidas, j) or check_tile_usado(t.ca, t.cb, _prueba.aguas)
										continue
									if check_tile_usado(t.a, t.b, _celdas){
										_ok = ia_abrir_toma(t, f.rss, _celdas, _tiles_usados)
										if not _ok{
											array_push(_prueba.fallidas, j)
											array_resize(ia_build_queue, _prueba.largo)
											ds_grid_copy(_tiles_usados, ia_tiles_toma)
										}
									}
									else if not _tiles_usados[# t.a, t.b] and ia_distancia_celdas(_boca[2], _boca[3], t.a, t.b) <= _obra.alcance * IA_TOMA_DISTANCIA
										ia_grid_contorno[# t.a, t.b] = j + 1
								}
								d = infinity
								for(j = array_length(_tomas) - 1; j >= 0 and not _ok; j--){
									t = _tomas[j]
									if ia_grid_contorno[# t.a, t.b] > 0 and ia_distancia_celdas(_boca[2], _boca[3], t.a, t.b) < d{
										d = ia_distancia_celdas(_boca[2], _boca[3], t.a, t.b)
										_elegida = t
									}
								}
								if not is_infinity(d){
									ia_version_cruzables = -1
									_ruta = ia_bfs(_elegida.a, _elegida.b, _celdas, _tiles_usados, _obra.alcance * IA_TOMA_CELDAS, f.rss,, IA_PUENTE_EDIFICIOS, true, _seguido ? undefined : _prueba)
									if is_undefined(_ruta){
										ds_grid_clear(ia_eje_plan, -1)
										return false
									}
									if _ruta.done{
										m = ia_grid_contorno[# _ruta.a, _ruta.b] - 1
										if ia_abrir_toma(_tomas[m], f.rss, _celdas, _tiles_usados)
											_prueba.abierta = m
										else
											_fallo = true
									}
									if _seguido
										ds_grid_destroy(_ruta.bfs)
								}
							}
							else{
								#region Llevarla hasta el edificio
									m = _prueba.abierta
									t = _tomas[m]
									if not _prueba.activa
										ia_version_cruzables = -1
									_ruta = ia_bfs(t.a, t.b, _celdas, _tiles_usados, _obra.alcance * IA_TOMA_CELDAS, f.rss,, IA_PUENTE_EDIFICIOS,, _seguido ? undefined : _prueba)
									if is_undefined(_ruta){
										ds_grid_clear(ia_eje_plan, -1)
										return false
									}
									_prueba.abierta = -1
									_ok = _ruta.done and ia_camino_atob(t.a, t.b, _boca[2], _boca[3], _ruta.bfs, _tiles_usados, f.rss, IA_PUENTE_EDIFICIOS)
									_fallo = not _ok
									_evitar = _fallo and _ruta.done and (ia_atob_fin_a != t.a or ia_atob_fin_b != t.b)
									if _seguido
										ds_grid_destroy(_ruta.bfs)
								#endregion
							}
							if _fallo{
								array_resize(ia_build_queue, _prueba.largo)
								ds_grid_copy(_tiles_usados, ia_tiles_toma)
								if _evitar
									_tiles_usados[# ia_atob_fin_a, ia_atob_fin_b] = true
								else
									array_push(_prueba.fallidas, m)
								_fallo = (++_prueba.intentos < IA_TOMA_INTENTOS * _obra.alcance)
							}
							ia_version_cruzables = -1
							if _fallo or _prueba.abierta >= 0{
								ds_grid_clear(ia_eje_plan, -1)
								continue
							}
							_prueba.fallidas = array_create(0, 0)
							_prueba.intentos = 0
							if _boca[0] = id_silo_de_misiles and not _ok{
								#region Traerlo con Mulas desde donde se produce
									_lista = array_create(0, null_edificio)
									for(j = array_length(ia_industrias) - 1; j >= 0; j--)
										_lista = array_concat(_lista, edificios_jugador_index[JUGADOR_IA, ia_industrias[j]])
									for(j = array_length(_lista) - 1; j >= 0 and not _ok; j--)
										_ok = (ia_sale(_lista[j]) = f.rss and _lista[j].carga[f.rss] >= IA_RUTA_SOBRA and ia_ruta_mula([f.rss], [_lista[j].index, _lista[j].dir, _lista[j].a, _lista[j].b], _boca, _tiles_usados))
								#endregion
							}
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
						if (_prueba.bombas > 0 or not is_undefined(_prueba.carbon)) and ia_desbloqueado(id_bomba_hidraulica){
							#region Colocar una bomba
								if is_undefined(_prueba.carbon){
									_prueba.bombas--
									_prueba.corte = array_length(ia_build_queue)
									ds_grid_copy(ia_tiles_toma, _tiles_usados)
									_tuberia = ia_buscar_liquido(e[0], e[1], e[2], e[3], _pl.liquido, true, _tiles_usados)
									_ok = not is_undefined(_tuberia)
									if _ok{
										ia_colocar_tuberia(_tuberia.ruta, _pl.liquido, _tiles_usados)
										_bomba = [id_bomba_hidraulica, _tuberia.bombas[2], _tuberia.bombas[0], _tuberia.bombas[1]]
										array_push(ia_build_queue, _bomba)
										ia_marcar_celdas(get_size(_bomba[2], _bomba[3], _bomba[1], edificio_size[id_bomba_hidraulica]), _tiles_usados, true)
										k = array_length(_tuberia.ruta) - 3
										_prueba.tramo = [id_tuberia, 0, _tuberia.ruta[k], _tuberia.ruta[k + 1]]
										_ok = ia_plan_energia(id_bomba_hidraulica, _bomba[1], _bomba[2], _bomba[3], _tiles_usados, true)
									}
									if _ok and ia_hielo and _pl.liquido = idl_agua{
										_carbon = ia_find_rss(ido_carbon, _tiles_usados, false, [_bomba[2], _bomba[3]])
										_ok = _carbon.flag
										if _ok{
											_prueba.bomba = _bomba
											_prueba.carbon = _carbon
											continue
										}
									}
								}
								else{
									#region Llevar carbón a la bomba que está sobre hielo
										_carbon = _prueba.carbon
										_bomba = _prueba.bomba
										ia_cruces_plan(_inicio, _tiles_usados)
										_ruta = ia_bfs(_carbon.a, _carbon.b, get_size(_bomba[2], _bomba[3], _bomba[1], edificio_size[id_bomba_hidraulica]), _tiles_usados, IA_BFS_MAX, idr_carbon,,,, _seguido ? undefined : _prueba)
										if is_undefined(_ruta){
											ds_grid_clear(ia_eje_plan, -1)
											return false
										}
										_prueba.carbon = undefined
										_ok = _ruta.done and ia_camino_atob(_carbon.a, _carbon.b, _bomba[2], _bomba[3], _ruta.bfs, _tiles_usados, idr_carbon)
										ds_grid_clear(ia_eje_plan, -1)
										if _seguido
											ds_grid_destroy(_ruta.bfs)
									#endregion
								}
								if _ok{
									_prueba.puestas++
									_prueba.tubo = _prueba.tramo
									e = _prueba.tubo
								}
								else{
									array_resize(ia_build_queue, _prueba.corte)
									ds_grid_copy(_tiles_usados, ia_tiles_toma)
									_prueba.bombas = 0
								}
								if _prueba.bombas > 0 or (not _seguido and _prueba.puestas = 0)
									continue
							#endregion
						}
						_ok = (_prueba.puestas > 0)
						if _pl.liquido = idl_acido{
							_tuberia = ia_buscar_liquido(e[0], e[1], e[2], e[3], _pl.liquido, true, _tiles_usados)
							if not is_undefined(_tuberia){
								ia_colocar_tuberia(_tuberia.ruta, _pl.liquido, _tiles_usados)
								_ok = true
							}
						}
						if not _ok and _pl.evaporar and not ia_hielo and ia_desbloqueado(id_bomba_de_evaporacion){
							_tuberia = ia_buscar_liquido(e[0], e[1], e[2], e[3], _pl.liquido, false, _tiles_usados)
							if not is_undefined(_tuberia){
								ia_colocar_tuberia(_tuberia.ruta, _pl.liquido, _tiles_usados)
								len = array_length(_tuberia.bombas)
								for(i = 0; i < len; i += 2)
									array_push(ia_build_queue, [id_bomba_de_evaporacion, 0, _tuberia.bombas[i], _tuberia.bombas[i + 1]])
								ia_marcar_celdas(_tuberia.bombas, _tiles_usados, true)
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
						if k > IA_PLAN_CINTAS * ((_boca[0] = id_taladro_de_explosion or _boca[0] = id_silo_de_misiles) ? IA_URANIO_CINTAS : 1){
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
