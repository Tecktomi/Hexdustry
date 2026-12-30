function ia_continuar_plan(){
	with control{
		var a = 0, b = 0, i = 0, m = 0, q = array_create(0, 0), v = array_create(0, 0), _lista = array_create(0, array_create(0, 0)), p = ia_plan
		var _size = 0, _quedan = 0, j = 0, k = 0, n = 0, s = 0, w = 0, _marca = 0, _libres = 0, len = 0, len_2 = 0, _distancia = -1, _fallo = false, _ok = false
		var _resultado = false, _cintas = array_create(0, null_edificio), _mask = array_create(0, 0), _frente = array_create(0, 0), _pie = array_create(0, 0)
		var _borde = array_create(0, 0), _salidas = array_create(0, 0), _q = array_create(0, 0), _lado = array_create(0, 0), _boca = array_create(0, 0)
		var _sitios = array_create(0, array_create(0, 0)), _cerca = array_create(0, 0), _tomas = array_create(0, null_toma)
		var _bombas = array_create(0, array_create(0, 0)), _receta = null_receta, e = null_edificio, _siguiente = null_edificio, _vecino = null_edificio
		var _fuente = null_fuente, _sitio = null_sitio, _plantilla = null_plantilla, _ruta = null_ruta, _mar = false, _tierra = false
		var _nuclear = (p.obra.pegado and ia_queue[0][0] = ia_queue_mejorar), _clave = p.obra.pegado ? IA_PEGADO + (_nuclear ? rss_max + p.receta.fabrica : p.receta.rss) : 0, _lejos = 0
		ia_zonas = p.receta.zonas
		ia_medir_bloqueo()
		ia_build_queue = p.cola
		if p.fase = IA_FASE_PEGAR{
			#region Buscar cintas donde pegar la fábrica
				_receta = p.receta
				_cintas = ia_cintas()
				_mask = [0, 0]
				_size = edificio_size[_receta.fabrica]
				_quedan = IA_PEGADO_PASO
				ia_red_destinos()
				ia_medir_lineas()
				for(k = 0; k < 2; k++){
					m = min(k, array_length(_receta.entradas) - 1)
					for(i = array_length(_receta.entradas[m]) - 1; i >= 0; i--)
						_mask[k] |= 1 << _receta.entradas[m][i]
				}
				len = array_length(_cintas)
				for(; p.pos < len and _quedan > 0; p.pos++){
					e = _cintas[p.pos]
					_marca = ia_grid_camino[# e.a, e.b]
					if tag_edificio_cinta_reforzada[e.index] or ia_mezclable[# e.a, e.b] <= 0 or ia_tiles_plan[# e.a, e.b] or (_marca & (_mask[0] | _mask[1])) = 0 or (_nuclear ? ia_mezclable[# e.a, e.b] != 1 : ia_linea_carga[ia_grid_linea[# e.a, e.b]] < IA_PEGADO_TALADROS)
						continue
					k = (_marca & _mask[0]) ? ((_marca & _mask[1]) ? 2 : 0) : 1
					_frente = next_to(e.a, e.b, e.dir)
					if _frente[0] < 0 or _frente[1] < 0 or _frente[0] >= xsize or _frente[1] >= ysize or not edificio_bool[# _frente[0], _frente[1]]
						continue
					_siguiente = edificio_id[# _frente[0], _frente[1]]
					if _siguiente.jugador != JUGADOR_IA or not tag_edificio_cinta[_siguiente.index] or not ia_acepta(_siguiente, e.dir) or _siguiente.dir = (e.dir + 3) mod 6
						continue
					if edificio_tras_cruces(e.a, e.b, (e.dir + 1) mod 6, JUGADOR_IA) != null_edificio or edificio_tras_cruces(e.a, e.b, (e.dir + 5) mod 6, JUGADOR_IA) != null_edificio
						continue
					_quedan--
					for(s = 1; s < 6; s += 4){
						_lado = next_to(e.a, e.b, e.dir + s)
						if _lado[0] < 0 or _lado[1] < 0 or _lado[0] >= xsize or _lado[1] >= ysize or edificio_bool[# _lado[0], _lado[1]] or ia_tiles_plan[# _lado[0], _lado[1]]
							continue
						v = get_size(_lado[0], _lado[1], 0, 5)
						for(j = array_length(v) - 2; j >= 0; j -= 2)
							for(m = 0; m < 2; m++){
								if v[j] < 0 or v[j + 1] < 0 or v[j] >= xsize or v[j + 1] >= ysize or not ia_solido_libre(v[j], v[j + 1], m, _size, ia_tiles_plan)
									continue
								_pie = get_size(v[j], v[j + 1], m, _size)
								if not check_tile_usado(_lado[0], _lado[1], _pie) or ia_fallo_horno(v[j], v[j + 1], _clave)
									continue
								#region Ver qué toca
									_borde = get_arround(v[j], v[j + 1], m, _size)
									_salidas = array_create(0, 0)
									_libres = 0
									_ok = true
									for(n = array_length(_borde) - 2; n >= 0 and _ok; n -= 2){
										a = _borde[n]
										b = _borde[n + 1]
										if a < 0 or b < 0 or a >= xsize or b >= ysize
											continue
										if not edificio_bool[# a, b]{
											_ok = not ia_tiles_plan[# a, b]
											_libres += (ia_bloqueo[# a, b] < IA_SUELO_AISLADO)
											continue
										}
										_vecino = edificio_id[# a, b]
										if _vecino = e or _vecino.jugador != JUGADOR_IA
											continue
										if tag_edificio_cinta[_vecino.index]{
											_boca = next_to(_vecino.a, _vecino.b, _vecino.dir)
											if check_tile_usado(_boca[0], _boca[1], _pie){
												_ok = false
												continue
											}
											if tag_edificio_cinta_reforzada[_vecino.index]{
												_boca = next_to(_vecino.a, _vecino.b, _vecino.dir + 3)
												if not check_tile_usado(_boca[0], _boca[1], _pie)
													continue
											}
											_ok = _nuclear ? ia_mezclable[# _vecino.a, _vecino.b] = 1 and (ia_grid_camino[# _vecino.a, _vecino.b] & _mask[0]) != 0 : ia_mezclable[# _vecino.a, _vecino.b] > 0
											array_push(_salidas, _vecino.a, _vecino.b)
										}
										else
											_ok = not (_vecino.index = id_cruce or _vecino.index = id_enrutador or _vecino.index = id_selector or _vecino.index = id_overflow or tag_edificio_tunel[_vecino.index] or ia_es_industria[_vecino.index])
									}
								#endregion
								if _ok and array_length(_salidas) > 0 and (k = 2 or _libres > 0)
									array_push(p.sitios[k], {a : v[j], b : v[j + 1], dir : m, ea : e.a, eb : e.b, edir : e.dir, salidas : _salidas})
							}
					}
				}
			#endregion
			if p.pos >= len{
				#region Elegir los sitios más cercanos a lo que falta
					k = (array_length(p.sitios[2]) > 0) ? 2 : ((array_length(p.sitios[0]) > 0) ? 0 : 1)
					_sitios = array_create(0, [0, 0, null_sitio])
					n = array_length(ia_build_queue)
					ds_grid_copy(ia_tiles_copia, ia_tiles_plan)
					_fuente = {flag : (k = 2)}
					_cerca = undefined
					repeat(array_length(p.sitios[k]) = 0 ? 0 : (k = 2 ? 1 : 2)){
						if k != 2{
							array_resize(ia_build_queue, n)
							ds_grid_copy(ia_tiles_plan, ia_tiles_copia)
							_fuente = ia_find_fuente(_receta.entradas[1 - k], ia_tiles_plan, _cerca)
							if not _fuente.flag
								break
							ia_tiles_plan[# _fuente.a, _fuente.b] = true
						}
						array_resize(_sitios, 0)
						for(i = array_length(p.sitios[k]) - 1; i >= 0; i--){
							_sitio = p.sitios[k][i]
							if _nuclear{
								_lejos = ia_grid_liquido(_receta.liquido, true)[# _sitio.a, _sitio.b]
								if _receta.liquido = idl_agua
									_lejos = min(_lejos, ia_grid_salada[# _sitio.a, _sitio.b])
								if not is_infinity(_lejos)
									array_push(_sitios, [_lejos + IA_NUCLEAR_PESO * max(0, IA_NUCLEAR_MARGEN - ia_grid_real[# _sitio.a, _sitio.b]), i, _sitio])
							}
							else if k = 2 or ia_solido_libre(_sitio.a, _sitio.b, _sitio.dir, _size, ia_tiles_plan)
								array_push(_sitios, [k = 2 ? ia_grid_real[# _sitio.a, _sitio.b] : ia_distancia_celdas(_sitio.a, _sitio.b, _fuente.a, _fuente.b), i, _sitio])
						}
						if array_length(_sitios) = 0
							break
						array_sort(_sitios, ia_comparar)
						_cerca = [_sitios[0][2].a, _sitios[0][2].b]
					}
					len = _fuente.flag ? array_length(_sitios) : 0
					for(i = 0; i < len and array_length(p.cands) < IA_PEGADO_SITIOS; i++){
						_sitio = _sitios[i][2]
						for(j = array_length(p.cands) - 1; j >= 0; j--)
							if ia_distancia_celdas(_sitio.a, _sitio.b, p.cands[j][4], p.cands[j][5]) < IA_PEGADO_SEPARACION
								break
						if j >= 0
							continue
						w = _sitio.eb - _sitio.b
						_plantilla = variable_clone(null_plantilla)
						_plantilla.piezas = [[_receta.fabrica, _sitio.dir, 0, 0], [_nuclear ? id_overflow : id_enrutador, _sitio.edir, _sitio.ea - _sitio.a - ((_sitio.b & 1) and (w & 1)), w]]
						if _nuclear{
							_plantilla.piezas[1][4] = true
							_plantilla.liquido = (_receta.liquido = idl_agua and ia_grid_salada[# _sitio.a, _sitio.b] < ia_grid_dulce[# _sitio.a, _sitio.b]) ? idl_agua_salada : _receta.liquido
							_plantilla.bombas = (_receta.liquido = idl_agua) ? IA_NUCLEAR_BOMBAS : 0
						}
						array_push(p.cands, [_sitios[i][0], _plantilla, _sitio.a, _sitio.b, _sitio.a, _sitio.b, _sitio.salidas])
					}
					if k != 2 and _fuente.flag
						p.obra.fuentes = [{a : _fuente.a, b : _fuente.b, rss : _fuente.sale, orig : _fuente.orig}]
					_fallo = (array_length(p.cands) = 0)
					p.pos = 0
					p.sitio = true
					p.fase = IA_FASE_PROBAR
				#endregion
			}
		}
		else if p.fase = IA_FASE_BUSCAR and not is_undefined(p.obra.tomas){
			#region Medir lo que falta desde cada celda hasta las tomas de un material
				if p.pos = 0 and not p.prueba.activa
					ds_grid_clear(ia_grid_tomas, 0)
				ds_grid_clear(ia_grid_contorno, 0)
				v = array_create(0, 0)
				_tomas = p.obra.tomas[p.pos]
				len = array_length(_tomas)
				for(i = 0; i < len; i++)
					if ia_distancia_celdas(p.ma, p.mb, _tomas[i].a, _tomas[i].b) <= p.obra.alcance * IA_TOMA_DISTANCIA
						array_push(v, _tomas[i].a, _tomas[i].b)
				_ruta = ia_bfs(p.ma, p.mb, v, ia_tiles_plan, p.obra.alcance * IA_TOMA_CELDAS, p.obra.fuentes[p.pos].rss,, IA_PUENTE_EDIFICIOS, IA_CONTORNO_ENTERO, p.prueba)
				if is_undefined(_ruta){
					p.cola = ia_build_queue
					ia_build_queue = array_create(0, array_create(0, 0))
					exit
				}
				ds_grid_add_grid_region(ia_grid_tomas, _ruta.bfs, 0, 0, xsize - 1, ysize - 1, 0, 0)
				if is_undefined(p.obra.hueco) and is_infinity(ds_grid_get_min(ia_grid_tomas, max(0, p.ma - IA_TOMA_DISTANCIA), max(0, p.mb - IA_TOMA_DISTANCIA), min(xsize - 1, p.ma + IA_TOMA_DISTANCIA), min(ysize - 1, p.mb + IA_TOMA_DISTANCIA))){
					ia_falta_toma(p.obra.fuentes[p.pos].rss)
					ia_fallar_receta(p.receta, p.recuerdos)
					exit
				}
			#endregion
			if ++p.pos = array_length(p.obra.tomas){
				#region Elegir los mejores sitios
					_lista = is_undefined(p.obra.hueco) ? array_create(0, array_create(4, 0)) : [p.obra.hueco]
					_q = p.obra.plantillas[0].piezas[0]
					_mar = (tag_edificio_fabrica_drones[_q[0]] and tag_dron_marino[_q[4]])
					_tierra = (tag_edificio_fabrica_drones[_q[0]] and not dron_aereo[_q[4]] and not _mar)
					_distancia = campo_de_equipo(JUGADOR_IA, _mar).dis
					len = is_undefined(p.obra.hueco) ? min(xsize - 1, p.ma + IA_TOMA_DISTANCIA) : -1
					len_2 = min(ysize - 1, p.mb + IA_TOMA_DISTANCIA)
					for(a = max(0, p.ma - IA_TOMA_DISTANCIA); a <= len; a++)
						for(b = max(0, p.mb - IA_TOMA_DISTANCIA); b <= len_2; b++)
							if not is_infinity(ia_grid_tomas[# a, b]) and (not _tierra or not is_infinity(_distancia[# a, b]))
								for(m = _mar ? 5 : 1; m >= 0; m--){
									#region Comprobar que los barcos salen a un agua que llega al enemigo
										_ok = not _mar
										for(j = 0; j < 8 and _mar; j += 2){
											n = a + next_to_cinta_grande[b & 1, m][j]
											k = b + next_to_cinta_grande[b & 1, m][j + 1]
											if n >= 0 and k >= 0 and n < xsize and k < ysize and tag_agua[terreno[# n, k]]
												_ok = not is_infinity(_distancia[# n, k])
										}
										if not _ok
											continue
									#endregion
									_lejos = p.obra.plantillas[0].liquido >= 0 ? ia_grid_liquido(p.obra.plantillas[0].liquido, true)[# a, b] : 0
									if array_length(p.obra.plantillas[0].reserva) > 0
										_lejos += min(ia_grid_dulce[# a, b], ia_grid_salada[# a, b])
									if not is_infinity(_lejos) and ia_solido_libre(a, b, m, edificio_size[_q[0]], ia_tiles_plan) and not ia_fallo_horno(a, b, IA_TOMA_SITIO + _q[0])
										array_push(_lista, [ia_grid_tomas[# a, b] + _lejos, a, b, m])
								}
					p.cands = is_undefined(p.obra.hueco) ? ia_evaluar_anclas(_lista, p.obra, ia_tiles_plan) : [[0, p.obra.plantillas[p.obra.hueco[2]], p.ma, p.mb, p.ma, p.mb]]
				#endregion
				p.pos = 0
				p.sitio = true
				p.fase = IA_FASE_PROBAR
				_fallo = (array_length(p.cands) = 0)
			}
		}
		else if p.fase = IA_FASE_BUSCAR{
			p.cands = p.sitio ? ia_buscar_sitio(p.obra, p.ma, p.mb, ia_tiles_plan) : ia_industria(p.obra, p.ma, p.mb, ia_tiles_plan)
			p.pos = 0
			if array_length(p.cands) > 0
				p.fase = IA_FASE_PROBAR
			else{
				_fallo = p.sitio
				p.sitio = true
			}
		}
		else if p.fase = IA_FASE_PROBAR{
			_resultado = ia_probar_candidato(p.cands[p.pos], p.obra, ia_tiles_plan, p.prueba)
			if _resultado{
				p.fase = IA_FASE_ENERGIA
				p.pos = array_length(ia_build_queue) - 1
			}
			else if p.prueba.paso < 0{
				if p.receta.ore >= 0
					array_push(ia_fallos_horno, p.receta.rss, p.cands[p.pos][4], p.cands[p.pos][5])
				if not is_undefined(p.obra.tomas)
					array_push(ia_fallos_horno, IA_TOMA_SITIO + p.obra.plantillas[0].piezas[0][0], p.cands[p.pos][4], p.cands[p.pos][5])
				if p.obra.pegado
					array_push(ia_fallos_horno, _clave, p.cands[p.pos][4], p.cands[p.pos][5])
				if ++p.pos >= array_length(p.cands){
					_fallo = p.sitio
					p.sitio = true
					p.fase = IA_FASE_BUSCAR
				}
			}
		}
		else{
			p.pos = ia_siguiente_consumo(p.pos)
			if p.pos >= 0{
				q = ia_build_queue[p.pos]
				_resultado = ia_plan_energia(q[0], q[1], q[2], q[3], ia_tiles_plan, false, p)
				if is_undefined(_resultado){
					p.cola = ia_build_queue
					ia_build_queue = array_create(0, array_create(0, 0))
					exit
				}
				p.pos--
				if not _resultado{
					ia_plan_culpa = -1
					_fallo = true
				}
			}
			if p.pos < 0 and not _fallo{
				ia_plan = undefined
				#region Comprar las bombas mientras hay materiales
					_bombas = array_filter(ia_build_queue, function(p){
						return p[0] = control.id_bomba_hidraulica
					})
					if array_length(_bombas) > 0
						ia_build_queue = array_concat(_bombas, array_filter(ia_build_queue, function(p){
							return p[0] != control.id_bomba_hidraulica
						}))
				#endregion
				exit
			}
		}
		if _fallo and p.obra.pegado{
			ia_pegado_fallo = ia_red_version
			ia_plan = undefined
			ia_build_queue = array_create(0, array_create(0, 0))
			exit
		}
		if _fallo{
			if not is_undefined(p.obra.tomas) and ia_plan_culpa >= 0 and (ia_orden_fallos[ia_queue[0][0] * 100 + ia_queue[0][1]] + 1) mod IA_TOMA_FALLOS = 0
				ia_falta_toma(p.obra.fuentes[ia_plan_culpa].rss)
			ia_recordar_fallo()
			ia_fallar_receta(p.receta, p.recuerdos)
			exit
		}
		p.cola = ia_build_queue
		ia_build_queue = array_create(0, array_create(0, 0))
	}
}
