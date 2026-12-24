function ia_step(){
	with control{
		var a, b, c, d, e, f, i, j, k, l, m, n, o, p, q, r, t, v, aa, bb, dir, index, _lista, _res, _ok, _tiles_usados = usable_grid_bool
		#region Medir ingresos
			for(i = 0; i < rss_max; i++)
				ia_ingreso[i] += max(0, jugador_recursos[JUGADOR_IA, i] - ia_stock[i])
			if timer mod IA_ESTRATEGIA_ESPERA = 0
				for(i = 0; i < rss_max; i++){
					ia_ritmo[i] = lerp(ia_ritmo[i], ia_ingreso[i] * 3600 / IA_ESTRATEGIA_ESPERA, IA_RITMO_PESO)
					ia_ingreso[i] = 0
				}
		#endregion
		if array_length(edificios_jugador_index[JUGADOR_IA, id_nucleo]) = 0{
			IA = false
			exit
		}
		#region Vender taladros agotados
			if timer mod IA_ESTRATEGIA_ESPERA = 0{
				_lista = array_concat(edificios_jugador_index[JUGADOR_IA, id_taladro], edificios_jugador_index[JUGADOR_IA, id_taladro_electrico])
				for(i = 0; i < array_length(_lista); i++){
					e = _lista[i]
					if ia_taladro_rss(e.a, e.b, e.dir, e.index) = -1
						ia_vender(e)
				}
			}
		#endregion
		#region Elegir las próximas órdenes
			var _activa = array_length(ia_queue) > 0 and ia_orden_activa
			if _activa and timer - ia_orden_tiempo > IA_ORDEN_PACIENCIA{
				ia_cancelar_proyecto()
				_activa = false
			}
			if array_length(ia_queue) = 0 or timer mod IA_ESTRATEGIA_ESPERA = 0{
				var _ordenes = [], _demanda = array_create(rss_max, 0), _libre, _parada, _listo = true, _alguno = false, _salud = 1
				array_resize(ia_queue, _activa ? 1 : 0)
				for(i = 0; i < array_length(ia_recetas); i++)
					if ia_recetas[i].fabrica < 0
						_salud = min(_salud, ia_ritmo[ia_recetas[i].rss] / (ia_recetas[i].meta * IA_SALUD_META))
				#region Proponer la fábrica de drones
					var _mejoras = ia_mejoras
					_libre = array_contains(ia_tacticas, id_fabrica_de_drones) and terreno_caminable[terreno[# spawn_x, spawn_y]] and not is_infinity(campo_de_equipo(JUGADOR_IA, false).dis[# spawn_x, spawn_y]) and array_length(edificios_jugador_index[JUGADOR_IA, id_fabrica_de_drones]) = 0
					_lista = repair_array[JUGADOR_IA]
					for(k = 0; k < array_length(_lista) and _libre; k += REPAIR_SIZE)
						_libre = (_lista[k + 2] != id_fabrica_de_drones)
					for(k = array_length(dron_precio_id[ia_dron]) - 1; k >= 0 and _libre; k--)
						_libre = (ia_ritmo[dron_precio_id[ia_dron, k]] >= dron_precio_num[ia_dron, k] * IA_EJERCITO_RITMO)
					if _libre{
						if not ia_desbloqueado(id_fabrica_de_drones) or not ia_desbloqueado(id_tunel)
							_mejoras = array_concat(ia_mejoras, [[id_tunel, IA_PUNTOS_EJERCITO], [id_fabrica_de_drones, IA_PUNTOS_EJERCITO]])
						else if not ia_demandar(_demanda, edificio_precio_id[id_fabrica_de_drones], edificio_precio_num[id_fabrica_de_drones])
							ia_proponer(_ordenes, ia_queue_mejorar, IA_MEJORAR_EJERCITO, IA_PUNTOS_EJERCITO * _salud)
					}
				#endregion
				for(i = array_length(ia_recetas) - 1; i >= 0; i--){
					r = ia_recetas[i]
					if not r.posible
						continue
					_libre = true
					for(j = 0; j < array_length(r.edificios) and _libre; j++)
						if not ia_desbloqueado(r.edificios[j]){
							_libre = false
							t = ia_tecnologia_siguiente(r.edificios[j])
						}
					if not _libre{
						_listo = _listo and r.etapa > ia_nivel + 1
						if not ia_demandar(_demanda, tecnologia_precio_id[t], ia_tecnologia_precio(t))
							ia_proponer(_ordenes, ia_queue_investigar, t, _salud * (r.peso + _demanda[r.rss]))
						continue
					}
					d = ia_falta(r)
					if d < IA_PUNTOS_MIN{
						_alguno = true
						continue
					}
					if r.etapa <= ia_nivel + 1 and ia_orden_fallos[ia_queue_producir * 100 + r.rss] < IA_FALLOS_RENDIRSE
						_listo = false
					#region Buscar una fábrica parada
						_parada = false
						if r.fabrica >= 0 and array_length(r.entradas) > 0{
							_lista = edificios_jugador_index[JUGADOR_IA, r.fabrica]
							for(j = 0; j < array_length(_lista) and not _parada; j++)
								_parada = not is_undefined(ia_fabrica_parada(_lista[j], r))
						}
					#endregion
					if _parada{
						ia_proponer(_ordenes, ia_queue_producir, r.rss, d * IA_PESO_REABASTECER * _salud)
						continue
					}
					if ia_demandar(_demanda, r.previo_id, r.previo_num)
						continue
					ia_proponer(_ordenes, ia_queue_producir, r.rss, d * (r.peso + _demanda[r.rss]) * (r.fabrica < 0 ? 1 : _salud))
				}
				for(i = 0; i < array_length(_mejoras); i++)
					if not ia_desbloqueado(_mejoras[i][0]){
						t = ia_tecnologia_siguiente(_mejoras[i][0])
						if is_comprable(tecnologia_precio_id[t], ia_tecnologia_precio(t), JUGADOR_IA, false)
							ia_proponer(_ordenes, ia_queue_investigar, t, _salud * _mejoras[i][1])
					}
				if ia_desbloqueado(id_cinta_rapida_reforzada) and _demanda[idr_bronce] = 0 and jugador_recursos[JUGADOR_IA, idr_bronce] >= IA_MEJORAR_BRONCE
					ia_proponer(_ordenes, ia_queue_mejorar, 0, 0.3)
				if timer mod IA_ESTRATEGIA_ESPERA = 0{
					t = ia_sin_energia
					ia_sin_energia = ia_red_floja().edificio
					if ia_sin_energia != null_edificio and not is_undefined(t) and ia_sin_energia = t
						ia_proponer(_ordenes, ia_queue_mejorar, IA_MEJORAR_ENERGIA, IA_PUNTOS_ENERGIA * _salud)
				}
				#region Proponer defensas
					if ia_ultimo_ataque > ia_ataque_visto + IA_ATAQUE_MEMORIA{
						ia_ataque_visto = ia_ultimo_ataque
						ds_grid_clear(ia_chunk_defendidos, false)
					}
					n = array_length(ia_chunk_construidos_array)
					k = 0
					for(i = 0; i < n; i++)
						if not ia_chunk_defendidos[# ia_chunk_construidos_array[i][0], ia_chunk_construidos_array[i][1]]
							k++
					if k > 0
						ia_proponer(_ordenes, ia_queue_defender, 0, 0.7 * _salud * k / n + ((timer - ia_ultimo_ataque < IA_ATAQUE_MEMORIA and ia_ataque_visto > 0) ? 0.5 : 0))
				#endregion
				if _listo and _alguno and ia_nivel < IA_NIVEL_MAX
					ia_nivel++
				array_sort(_ordenes, function(p, q){
					return p[2] = q[2] ? (p[0] * 100 + p[1]) - (q[0] * 100 + q[1]) : sign(q[2] - p[2])
				})
				for(i = 0; i < array_length(_ordenes) and array_length(ia_queue) < IA_ORDENES_MAX; i++)
					array_push(ia_queue, [_ordenes[i][0], _ordenes[i][1]])
			}
		#endregion
		ia_zonas = 0
		#region Reparar
			_lista = repair_array[JUGADOR_IA]
			n = array_length(_lista) div REPAIR_SIZE
			if n > 0 and timer - ia_ultimo_ataque >= IA_ATAQUE_ESPERA{
				ia_reparar_pos = (ia_reparar_pos + 1) mod n
				k = ia_reparar_pos * REPAIR_SIZE
				a = _lista[k]
				b = _lista[k + 1]
				index = _lista[k + 2]
				dir = _lista[k + 3]
				if (not tag_edificio_construible[index] and index != id_tunel_salida) or not check_colision(a, b, index, dir) or not ia_permitido(index, dir, a, b) or (edificio_bool[# a, b] and edificio_id[# a, b].jugador != JUGADOR_IA){
					array_delete(_lista, k, REPAIR_SIZE)
					exit
				}
				if is_comprable(edificio_precio_id[index], edificio_precio_num[index], JUGADOR_IA, false) and reconstruir(_lista, k, false, JUGADOR_IA, false) != null_edificio{
					ia_red_version++
					exit
				}
			}
		#endregion
		#region Relevar los taladros agotados
			if is_undefined(ia_plan){
				#region Quitar de las líneas los taladros perdidos
					for(i = 0; i < array_length(ia_lineas); i++){
						l = ia_lineas[i]
						for(j = array_length(l.activos) - 1; j >= 0; j--){
							a = l.activos[j][0]
							b = l.activos[j][1]
							e = edificio_id[# a, b]
							if e.index != id_taladro or e.jugador != JUGADOR_IA{
								_lista = repair_array[JUGADOR_IA]
								for(k = 0; k < array_length(_lista); k += REPAIR_SIZE)
									if _lista[k] = a and _lista[k + 1] = b and _lista[k + 2] = id_taladro
										break
								if k < array_length(_lista)
									continue
							}
							else{
								if ia_taladro_rss(e.a, e.b, e.dir) != -1
									continue
								ia_vender(e)
							}
							array_delete(l.activos, j, 1)
						}
					}
				#endregion
				#region Colocar la siguiente pieza de una línea
					for(i = 0; i < array_length(ia_lineas); i++){
						l = ia_lineas[i]
						if not l.abierta or l = ia_linea_activa or array_length(l.activos) >= l.pedidos
							continue
						for(; l.pos < array_length(l.cola); l.pos++){
							q = l.cola[l.pos]
							index = q[0]
							if index = id_taladro{
								if not ia_taladro_util(q, l.rss)
									continue
							}
							else if ia_pieza_hecha(q)
								continue
							else if not ia_pieza_posible(q){
								array_resize(l.cola, l.pos)
								break
							}
							if not is_comprable(edificio_precio_id[index], edificio_precio_num[index], JUGADOR_IA, false)
								break
							k = array_get_index(edificio_precio_id[index], idr_cobre)
							if k >= 0 and l.rss != idr_cobre and jugador_recursos[JUGADOR_IA, idr_cobre] - edificio_precio_num[index, k] < IA_RESERVA_COBRE
								break
							if ia_construir(index, q[1], q[2], q[3], idl_agua) = null_edificio
								break
							ia_red_version++
							if tag_edificio_cinta[index]
								ia_grid_camino[# q[2], q[3]] = l.suministro ? 0 : 1 << l.rss
							ia_marcar_construido(q[2], q[3])
							l.pos++
							if index = id_taladro
								array_push(l.activos, [q[2], q[3]])
							exit
						}
					}
				#endregion
				for(i = 0; i < array_length(ia_lineas); i++){
					l = ia_lineas[i]
					if not l.abierta or l = ia_linea_activa or array_length(l.activos) >= max(1, l.pedidos) or timer < l.espera or ia_taladros_quedan(l) > 0
						continue
					if l.suministro{
						#region Buscar otra mena para el suministro
							e = edificio_id[# l.sa, l.sb]
							if ++l.intentos > IA_SUMINISTRO_INTENTOS or e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index]{
								array_delete(ia_lineas, i, 1)
								exit
							}
							l.espera = timer + IA_SUMINISTRO_ESPERA
							if edificio_id[# l.fa, l.fb].jugador != JUGADOR_IA
								exit
							var _tramo = [], _min = IA_SUMINISTRO_RADIO + 1
							repeat(IA_SUMINISTRO_TRAMO){
								array_push(_tramo, e.a, e.b)
								p = ia_avanzar(e)
								if p[0] < 0 or p[1] < 0 or p[0] >= xsize or p[1] >= ysize
									break
								e = edificio_id[# p[0], p[1]]
								if e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index]
									break
							}
							o = array_get_index(ore_recurso, l.rss)
							aa = -1
							for(a = max(0, l.sa - IA_SUMINISTRO_RADIO); a <= min(xsize - 1, l.sa + IA_SUMINISTRO_RADIO); a++)
								for(b = max(0, l.sb - 2 * IA_SUMINISTRO_RADIO); b <= min(ysize - 1, l.sb + 2 * IA_SUMINISTRO_RADIO); b++){
									if ore[# a, b] != o or edificio_bool[# a, b] or ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA
										continue
									n = ia_distancia_celdas(a, b, l.sa, l.sb)
									if n < _min{
										_min = n
										aa = a
										bb = b
									}
								}
							if aa < 0
								exit
							ia_preparar_recalculo(_tiles_usados)
							_res = ia_trazar_lineas(ia_crear_yacimiento(o, ia_celdas_mena(aa, bb), true), _tiles_usados, 1, _tramo, [l.sa, l.sb])
							if array_length(_res) = 0
								exit
							p = _res[0]
							n = 0
							for(k = 0; k < array_length(p.cola) and n < IA_SUMINISTRO_RELEVOS * l.limite; k++)
								n += (p.cola[k][0] = id_taladro)
							array_resize(p.cola, k)
							l.cola = p.cola
							l.pos = 0
							l.tronco = p.tronco
							l.sa = p.sa
							l.sb = p.sb
							l.espera = 0
							l.intentos = 0
							exit
						#endregion
					}
					if array_length(l.activos) > 0
						continue
					#region Volver a trazar un yacimiento agotado
						d = l.yacimiento
						for(j = 0; j < array_length(ia_lineas); j++)
							if ia_lineas[j].yacimiento = d and (array_length(ia_lineas[j].activos) > 0 or ia_taladros_quedan(ia_lineas[j]) > 0)
								break
						if j < array_length(ia_lineas)
							continue
						n = 0
						for(j = array_length(ia_lineas) - 1; j >= 0; j--){
							l = ia_lineas[j]
							if l.yacimiento != d
								continue
							n += l.pedidos
							#region Quitar las cintas sin uso
								for(k = array_length(l.cola) - 1; k >= l.tronco; k--){
									q = l.cola[k]
									e = edificio_id[# q[2], q[3]]
									if not tag_edificio_cinta[q[0]] or e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index] or array_length(e.inputs) > 0
										continue
									ia_vender(e)
									ia_grid_camino[# q[2], q[3]] = 0
								}
							#endregion
							array_delete(ia_lineas, j, 1)
						}
						ia_preparar_recalculo(_tiles_usados)
						_res = ia_trazar_lineas(d, _tiles_usados)
						if array_length(_res) = 0
							array_delete(ia_yacimientos, array_get_index(ia_yacimientos, d), 1)
						for(j = 0; j < array_length(_res); j++){
							l = _res[j]
							l.pedidos = min(l.limite, n)
							l.abierta = l.pedidos > 0
							n -= l.pedidos
							array_push(ia_lineas, l)
						}
						exit
					#endregion
				}
			}
		#endregion
		if array_length(ia_build_queue) = 0{
			if array_length(ia_queue) = 0
				exit
			if not is_undefined(ia_plan) and ia_plan.version = ia_red_version{
				#region Continuar el plan de la fábrica
					p = ia_plan
					ia_zonas = p.receta.zonas
					ia_medir_bloqueo()
					ia_build_queue = p.cola
					var _fallo = false
					if p.fase = IA_FASE_BUSCAR and not is_undefined(p.obra.tomas){
						#region Medir lo que falta desde cada celda hasta las tomas de un material
							if p.pos = 0
								ds_grid_clear(ia_grid_tomas, 0)
							ds_grid_clear(ia_grid_contorno, 0)
							v = []
							_lista = p.obra.tomas[p.pos]
							for(i = 0; i < array_length(_lista); i++)
								if ia_distancia_celdas(p.ma, p.mb, _lista[i].a, _lista[i].b) <= IA_TOMA_DISTANCIA
									array_push(v, _lista[i].a, _lista[i].b)
							r = ia_bfs(p.ma, p.mb, v, ia_tiles_plan, IA_TOMA_CELDAS, p.obra.fuentes[p.pos].rss,, IA_PUENTE_EDIFICIOS, true)
							ds_grid_add_grid_region(ia_grid_tomas, r.bfs, 0, 0, xsize - 1, ysize - 1, 0, 0)
							ds_grid_destroy(r.bfs)
						#endregion
						if ++p.pos = array_length(p.obra.tomas){
							#region Elegir los mejores sitios
								_lista = []
								r = campo_de_equipo(JUGADOR_IA, false).dis
								for(a = max(0, p.ma - IA_TOMA_DISTANCIA); a <= min(xsize - 1, p.ma + IA_TOMA_DISTANCIA); a++)
									for(b = max(0, p.mb - IA_TOMA_DISTANCIA); b <= min(ysize - 1, p.mb + IA_TOMA_DISTANCIA); b++)
										if not is_infinity(ia_grid_tomas[# a, b]) and not is_infinity(r[# a, b])
											for(m = 0; m < 2; m++)
												if ia_solido_libre(a, b, m, edificio_size[id_fabrica_de_drones], ia_tiles_plan)
													array_push(_lista, [ia_grid_tomas[# a, b], a, b, m])
								p.cands = ia_evaluar_anclas(_lista, p.obra, ia_tiles_plan)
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
						if ia_probar_candidato(p.cands[p.pos], p.obra, ia_tiles_plan){
							p.fase = IA_FASE_ENERGIA
							p.pos = array_length(ia_build_queue) - 1
						}
						else if ++p.pos >= array_length(p.cands){
							_fallo = p.sitio
							p.sitio = true
							p.fase = IA_FASE_BUSCAR
						}
					}
					else{
						p.pos = ia_siguiente_consumo(p.pos)
						if p.pos >= 0{
							q = ia_build_queue[p.pos--]
							if not ia_plan_energia(q[0], q[1], q[2], q[3], ia_tiles_plan){
								ia_plan_culpa = -1
								_fallo = true
							}
						}
						if p.pos < 0 and not _fallo{
							ia_plan = undefined
							exit
						}
					}
					if _fallo{
						ia_recordar_fallo()
						ia_fallar_receta(p.receta, p.recuerdos)
						exit
					}
					p.cola = ia_build_queue
					ia_build_queue = []
					exit
				#endregion
			}
			ia_plan = undefined
			var instruction = ia_queue[0][0], _dato = ia_queue[0][1], _receta = undefined
			if not ia_orden_activa{
				ia_orden_activa = true
				ia_orden_tiempo = timer
			}
			if instruction = ia_queue_investigar{
				if ia_investigar(_dato)
					ia_cancelar_proyecto(true)
				exit
			}
			ds_grid_clear(_tiles_usados, false)
			ia_marcar_reparaciones(_tiles_usados)
			ia_reservar_lineas(_tiles_usados)
			ia_red_destinos()
			#region Marcar los chunks en uso
				ds_grid_clear(ia_chunk_extrae, 0)
				e = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
				a = floor(e.a / CHUNK_WIDTH)
				b = floor(e.b / CHUNK_HEIGHT)
				ds_grid_set_region(ia_chunk_extrae, max(0, a - 1), max(0, b - 1), min(chunk_xsize - 1, a + 1), min(chunk_ysize - 1, b + 1), -1)
				_lista = array_concat(edificios_jugador_index[JUGADOR_IA, id_taladro], edificios_jugador_index[JUGADOR_IA, id_taladro_electrico])
				for(i = 0; i < array_length(_lista); i++){
					e = _lista[i]
					k = ia_taladro_rss(e.a, e.b, e.dir, e.index)
					if k >= 0
						ia_reclamar_chunk(e.a, e.b, k + 1)
				}
				for(i = 0; i < array_length(ia_industrias); i++){
					_lista = edificios_jugador_index[JUGADOR_IA, ia_industrias[i]]
					for(j = 0; j < array_length(_lista); j++){
						e = _lista[j]
						k = ia_chunk_rss[# floor(e.a / CHUNK_WIDTH), floor(e.b / CHUNK_HEIGHT)]
						if k >= 0 and (k & ~IA_ZONA_ARENA) = 0
							ia_reclamar_chunk(e.a, e.b, IA_CHUNK_INDUSTRIA)
					}
				}
				ds_grid_clear(ia_chunk_vecinos, 0)
				for(a = 0; a < chunk_xsize; a++)
					for(b = 0; b < chunk_ysize; b++)
						if ia_chunk_extrae[# a, b] > 0{
							ds_grid_add_region(ia_chunk_vecinos, max(0, a - 1), max(0, b - 1), min(chunk_xsize - 1, a + 1), min(chunk_ysize - 1, b + 1), 1)
							ia_chunk_vecinos[# a, b]--
						}
			#endregion
			#region Medir las redes eléctricas con energía de sobra
				ia_centrales = []
				for(i = 0; i < array_length(redes); i++){
					r = redes[i]
					if array_length(r.edificios) = 0 or r.edificios[0].jugador != JUGADOR_IA or r.generacion <= 0
						continue
					c = {fuentes : [], sobra : r.generacion}
					for(j = 0; j < array_length(r.edificios); j++){
						e = r.edificios[j]
						c.sobra -= max(0, edificio_energia_consumo[e.index])
						if e.index = id_cable or tag_edificio_generador[e.index]
							array_push(c.fuentes, e.a, e.b, e.center_x, e.center_y, e.index = id_cable)
					}
					if c.sobra > 0
						array_push(ia_centrales, c)
				}
			#endregion
			if instruction = ia_queue_producir{
				_receta = ia_receta(_dato)
				ia_zonas = _receta.zonas
			}
			ia_medir_bloqueo()
			if instruction = ia_queue_producir and _receta.fabrica < 0{
				ia_build_rss = _dato
				#region Ampliar una línea o abrir otra
					ia_linea_activa = undefined
					for(i = 0; i < array_length(ia_lineas); i++){
						l = ia_lineas[i]
						if l.abierta and not l.suministro and l.rss = _receta.rss and l.pedidos < l.limite and array_length(l.activos) >= l.pedidos and ia_tomar_piezas(l)
							exit
					}
					repeat(IA_LINEA_INTENTOS){
						#region Elegir la más barata
							_lista = []
							for(i = 0; i < array_length(ia_lineas); i++){
								l = ia_lineas[i]
								if l.abierta or l.rss != _receta.rss
									continue
								n = ia_taladros_quedan(l)
								if n > 0
									array_push(_lista, [ia_coste_taladro(l.tronco, n), i, l.tronco, l])
							}
							for(i = 0; i < array_length(ia_yacimientos); i++){
								d = ia_yacimientos[i]
								if d.ore = _receta.ore and not d.trazado
									array_push(_lista, [d.valor, IA_YACIMIENTO + i, d.dis, d])
							}
							array_sort(_lista, ia_comparar)
							l = undefined
							n = jugador_recursos[JUGADOR_IA, idr_cobre] - edificio_precio_num[id_taladro, 0] - (_receta.rss = idr_cobre ? 0 : IA_RESERVA_COBRE)
							for(i = 0; i < min(IA_YACIMIENTO_INTENTOS, array_length(_lista)); i++){
								if _lista[i][2] > n
									continue
								d = _lista[i][3]
								if _lista[i][1] < IA_YACIMIENTO{
									l = d
									break
								}
								ds_grid_copy(ia_tiles_copia, _tiles_usados)
								_res = ia_trazar_lineas(d, _tiles_usados)
								if array_length(_res) > 0{
									d.trazado = true
									ia_lineas = array_concat(ia_lineas, _res)
									l = _res[0]
									break
								}
								array_delete(ia_yacimientos, array_get_index(ia_yacimientos, d), 1)
								ds_grid_copy(_tiles_usados, ia_tiles_copia)
							}
						#endregion
						if is_undefined(l)
							break
						l.abierta = true
						if ia_tomar_piezas(l)
							exit
					}
				#endregion
				#region Colocar un taladro suelto
					var _struct_find_rss = ia_find_rss(_receta.ore, _tiles_usados)
					if not _struct_find_rss.flag{
						if _struct_find_rss.espera and jugador_recursos[JUGADOR_IA, idr_hierro] > 0 and ++ia_temporizador <= IA_TEMPORIZADOR
							exit
						ia_temporizador = 0
						ia_cancelar_proyecto()
						exit
					}
					if _struct_find_rss.dis > 0{
						array_push(ia_build_queue, [-2, ia_build_rss, _struct_find_rss.ta, _struct_find_rss.tb])
						if not ia_camino_nucleo(_struct_find_rss.a, _struct_find_rss.b, ia_build_rss, _tiles_usados){
							if ia_puente_espera and not _struct_find_rss.conectado and ++ia_temporizador <= IA_TEMPORIZADOR{
								array_resize(ia_build_queue, 0)
								exit
							}
							if _struct_find_rss.conectado
								array_resize(ia_build_queue, 1)
							else{
								array_push(ia_fallos, ia_build_rss, _struct_find_rss.ta, _struct_find_rss.tb, ia_isla_cerrada)
								ia_reintentar()
							}
						}
					}
					ia_temporizador = 0
				#endregion
			}
			else if instruction = ia_queue_defender{
				ia_build_rss = -1
				#region Medir la munición cerca de cada chunk
					var _marcas = array_create(chunk_xsize * chunk_ysize, 0)
					_lista = ia_cintas()
					for(i = array_length(_lista) - 1; i >= 0; i--){
						e = _lista[i]
						c = e.a div CHUNK_WIDTH + (e.b div CHUNK_HEIGHT) * chunk_xsize
						_marcas[c] |= ia_grid_camino[# e.a, e.b]
					}
					m = ceil(IA_TORRE_DISTANCIA / CHUNK_WIDTH)
					n = ceil(IA_TORRE_DISTANCIA / CHUNK_HEIGHT)
					ds_grid_clear(ia_chunk_municion, 0)
					for(k = 0; k < array_length(ia_torres); k++){
						v = ia_torres[k].procesos[0].usa[0]
						t = 0
						for(i = array_length(v) - 1; i >= 0; i--)
							t |= 1 << v[i]
						ds_grid_clear(ia_grid_municion, 0)
						for(c = array_length(_marcas) - 1; c >= 0; c--)
							if (_marcas[c] & t) != 0{
								a = c mod chunk_xsize
								b = c div chunk_xsize
								ds_grid_set_region(ia_grid_municion, max(0, a - m), max(0, b - n), min(chunk_xsize - 1, a + m), min(chunk_ysize - 1, b + n), 1 << k)
							}
						ds_grid_add_grid_region(ia_chunk_municion, ia_grid_municion, 0, 0, chunk_xsize - 1, chunk_ysize - 1, 0, 0)
					}
				#endregion
				#region Colocar una torre
					var _fallos = 0, _chunks = array_barajar(ia_chunk_construidos_array), _celdas, _huella, _intentos
					for(i = 0; i < array_length(_chunks) and _fallos < IA_TORRE_INTENTOS; i++){
						a = _chunks[i, 0]
						b = _chunks[i, 1]
						if ia_chunk_defendidos[# a, b]
							continue
						_celdas = []
						for(aa = a * CHUNK_WIDTH; aa < min(xsize, (a + 1) * CHUNK_WIDTH); aa++)
							for(bb = b * CHUNK_HEIGHT; bb < min(ysize, (b + 1) * CHUNK_HEIGHT); bb++)
								array_push(_celdas, [aa, bb])
						_celdas = array_barajar(_celdas)
						for(k = 0; k < array_length(ia_torres) and _fallos < IA_TORRE_INTENTOS; k++){
							t = ia_torres[k]
							if (ia_chunk_municion[# a, b] & (1 << k)) = 0 or (t.index != id_torre_basica and (not ia_desbloqueado(t.index) or not is_comprable(t.construir_id, t.construir_num, JUGADOR_IA, false)))
								continue
							_intentos = 0
							for(j = array_length(_celdas) - 1; j >= 0 and _intentos < IA_TORRE_INTENTOS; j--){
								aa = _celdas[j, 0]
								bb = _celdas[j, 1]
								if ia_grid_real[# aa, bb] >= IA_PUENTE_DISTANCIA or not ia_permitido(t.index, 0, aa, bb) or not check_colision(aa, bb, t.index, 0)
									continue
								_huella = get_size(aa, bb, 0, edificio_size[t.index])
								for(m = 0; m < array_length(_huella); m += 2)
									if _tiles_usados[# _huella[m], _huella[m + 1]]
										break
								if m < array_length(_huella)
									continue
								array_push(ia_build_queue, [t.index, 0, aa, bb])
								ia_marcar_celdas(_huella, _tiles_usados, true)
								ds_grid_clear(usable_grid_real, infinity)
								if edificio_size[t.index] = 1{
									r = ia_camino_recurso(aa, bb, t.procesos[0].usa[0], usable_grid_real, IA_TORRE_DISTANCIA, _tiles_usados)
									if r.done and ia_camino_atob(r.a, r.b, aa, bb, usable_grid_real, _tiles_usados, r.rss)
										exit
								}
								else{
									#region Entrar por una celda vecina libre
										v = get_arround(aa, bb, 0, edificio_size[t.index])
										for(m = 0; m < array_length(v); m += 2){
											aa = v[m]
											bb = v[m + 1]
											if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and not _tiles_usados[# aa, bb] and not edificio_bool[# aa, bb] and not ia_contacto_ajeno(aa, bb, -1, _tiles_usados) and terreno_cinta[terreno[# aa, bb]]
												break
										}
										if m < array_length(v){
											ds_grid_copy(ia_tiles_copia, _tiles_usados)
											r = ia_camino_recurso(aa, bb, t.procesos[0].usa[0], usable_grid_real, IA_TORRE_DISTANCIA, _tiles_usados)
											if r.done and ia_camino_atob(r.a, r.b, aa, bb, usable_grid_real, _tiles_usados, r.rss){
												for(n = 0; n < 6; n++){
													q = next_to(aa, bb, n)
													if check_tile_usado(q[0], q[1], _huella)
														dir = n
												}
												array_push(ia_build_queue, [id_cinta_transportadora, dir, aa, bb])
												exit
											}
											ds_grid_copy(_tiles_usados, ia_tiles_copia)
										}
									#endregion
								}
								array_resize(ia_build_queue, 0)
								ia_marcar_celdas(_huella, _tiles_usados, false)
								if t.index = id_torre_basica{
									_fallos++
									break
								}
								_intentos++
							}
						}
					}
					ia_cancelar_proyecto()
				#endregion
			}
			else if instruction = ia_queue_producir{
				if _receta.espera >= 0 and not is_comprable(edificio_precio_id[_receta.espera], edificio_precio_num[_receta.espera], JUGADOR_IA, false){
					#region Esperar los materiales
						if ia_temporizador = 0
							ia_espera = ia_avance_precio(_receta.espera)
						if ++ia_temporizador <= IA_TEMPORIZADOR
							exit
						ia_temporizador = 0
						if ia_avance_precio(_receta.espera) <= ia_espera
							ia_cancelar_proyecto()
						exit
					#endregion
				}
				var _recuerdos = array_length(ia_fallos_horno)
				ia_temporizador = 0
				ia_plan_culpa = -1
				#region Reabastecer una fábrica parada
					var _intentos = 0, _centrales, _linea
					_lista = edificios_jugador_index[JUGADOR_IA, _receta.fabrica]
					for(i = 0; i < array_length(_lista) and _intentos < IA_REABASTECER_INTENTOS; i++){
						p = ia_fabrica_parada(_lista[i], _receta)
						if is_undefined(p)
							continue
						if _intentos++ = 0{
							_centrales = variable_clone(ia_centrales)
							ds_grid_copy(ia_tiles_copia, _tiles_usados)
						}
						ia_plan_fuentes = [[], []]
						array_push(ia_build_queue, [-1, -1])
						_ok = true
						for(j = 0; j < array_length(p.faltan) and _ok; j++){
							k = p.faltan[j]
							_linea = p.lineas[j]
							m = 2 * (array_length(_linea) div 4)
							f = ia_find_fuente(_receta.entradas[k], _tiles_usados, [_linea[m], _linea[m + 1]])
							_ok = f.flag
							if not _ok
								break
							ia_plan_fuentes[k] = [f.rss, f.ta, f.tb]
							ia_plan_culpa = k
							_ok = (ia_distancia_celdas(f.a, f.b, _linea[m], _linea[m + 1]) <= IA_REABASTECER_DISTANCIA)
							if _ok{
								#region Unir la fuente con la línea seca
									r = ia_bfs(f.a, f.b, _linea, _tiles_usados, IA_BFS_MAX, f.sale)
									_ok = r.done and ia_camino_atob(f.a, f.b, _linea[0], _linea[1], r.bfs, _tiles_usados, f.sale)
									ds_grid_destroy(r.bfs)
								#endregion
							}
							if not _ok
								ia_recordar_fallo()
						}
						if _ok{
							#region Dar energía a lo planeado
								for(j = ia_siguiente_consumo(array_length(ia_build_queue) - 1); j >= 0; j = ia_siguiente_consumo(j - 1)){
									q = ia_build_queue[j]
									if not ia_plan_energia(q[0], q[1], q[2], q[3], _tiles_usados){
										ia_plan_culpa = -1
										ia_recordar_fallo()
										_ok = false
										break
									}
								}
							#endregion
						}
						if _ok
							exit
						array_resize(ia_build_queue, 0)
						ds_grid_copy(_tiles_usados, ia_tiles_copia)
						ia_centrales = variable_clone(_centrales)
						array_push(ia_fallos_horno, IA_FABRICA + _receta.fabrica, p.fabrica.a, p.fabrica.b)
					}
					ia_plan_culpa = -1
				#endregion
				_ok = is_comprable(_receta.previo_id, _receta.previo_num, JUGADOR_IA, false)
				if _ok and array_length(_receta.entradas) = 0{
					#region Planear junto a un depósito
						v = ia_orillas[_receta.liquido]
						for(i = 0; i < array_length(v); i++){
							a = v[i][1]
							b = v[i][2]
							if ia_fallo_horno(a, b, IA_DEPOSITO + _receta.liquido)
								continue
							ia_plan_fuentes = [[IA_DEPOSITO + _receta.liquido, a, b], []]
							ia_iniciar_plan(_receta, ia_crear_obra(_receta.plantillas, [], _receta.rss, _receta.extras,, [{a : a, b : b}]), a, b, _tiles_usados)
							exit
						}
					#endregion
				}
				else if _ok{
					#region Planear entre dos fuentes
						var _primero = _receta.primero, _desviar = _receta.desviar
						v = [undefined, undefined]
						for(k = 0; k < 2; k++)
							if ia_en_linea(_receta.entradas[k]){
								_primero = 1 - k
								_desviar = true
							}
						k = _primero
						repeat(2){
							_ok = false
							if _desviar and k != _primero{
								p = v[_primero]
								ds_grid_clear(usable_grid_real, infinity)
								f = ia_camino_recurso(p.a, p.b, _receta.entradas[k], usable_grid_real, IA_HORNO_DISTANCIA, _tiles_usados, get_arround(p.ta, p.tb, p.dir, edificio_size[p.index]))
								_ok = f.done
							}
							if _ok{
								f.sale = f.rss
								f.index = -1
								ia_plan_fuentes[k] = []
							}
							else{
								f = ia_find_fuente(_receta.entradas[k], _tiles_usados)
								_ok = f.flag
								if not _ok
									break
								ia_plan_fuentes[k] = [f.rss, f.ta, f.tb]
							}
							if k = _primero
								_tiles_usados[# f.a, f.b] = true
							v[k] = f
							k = 1 - k
						}
						if _ok{
							p = v[0]
							q = v[1]
							_tiles_usados[# p.a, p.b] = true
							_tiles_usados[# q.a, q.b] = true
							a = p.a
							b = p.b
							if p.index != id_taladro_electrico{
								aa = floor((pre_abtox[# p.a + 1, p.b + 1] + pre_abtox[# q.a + 1, q.b + 1]) / 2)
								bb = floor((pre_abtoy[# p.a + 1, p.b + 1] + pre_abtoy[# q.a + 1, q.b + 1]) / 2)
								a = clamp(xytoa(aa, bb), 0, xsize - 1)
								b = clamp(xytob(aa, bb), 0, ysize - 1)
							}
							ia_iniciar_plan(_receta, ia_crear_obra(_receta.plantillas, [{a : p.a, b : p.b, rss : p.sale}, {a : q.a, b : q.b, rss : q.sale}], _receta.rss, _receta.extras), a, b, _tiles_usados)
							exit
						}
					#endregion
				}
				ia_fallar_receta(_receta, _recuerdos)
			}
			else if instruction = ia_queue_mejorar{
				if _dato = IA_MEJORAR_ENERGIA{
					#region Reforzar la red eléctrica más floja
						r = ia_red_floja()
						e = r.edificio
						_ok = false
						if e != null_edificio{
							if r.falta >= -edificio_energia_consumo[id_turbina] / 2 and ia_plan_central(r.falta, e.a, e.b, _tiles_usados)
								_ok = ia_cables(ia_centrales[array_length(ia_centrales) - 1].fuentes, e.index, e.dir, e.a, e.b, _tiles_usados)
							else
								_ok = ia_plan_generadores(min(r.falta, -IA_REFUERZO_MAX * edificio_energia_consumo[id_generador]), e.index, e.dir, e.a, e.b, _tiles_usados)
						}
						if not _ok
							ia_cancelar_proyecto()
					#endregion
				}
				else if _dato = IA_MEJORAR_EJERCITO{
					#region Planear la fábrica de drones
						var _pide = variable_clone(dron_precio_id[ia_dron]), _tomas = array_create(array_length(_pide)), _centros = [], _fuentes = [], _min, _marca
						m = 0
						#region Reunir las celdas donde se puede abrir una toma de cada material
							_lista = ia_cintas()
							ia_version_destinos = -1
							ds_grid_copy(ia_tiles_copia, _tiles_usados)
							ds_grid_clear(usable_grid_real, infinity)
							for(k = 0; k < array_length(_pide); k++){
								_tomas[k] = []
								_marca = ia_nueva_marca()
								for(i = 0; i < array_length(_lista); i++){
									e = _lista[i]
									for(j = 0; j < 6 and ia_grid_camino[# e.a, e.b] & (1 << _pide[k]); j++){
										p = next_to(e.a, e.b, j)
										if p[0] < 0 or p[1] < 0 or p[0] >= xsize or p[1] >= ysize or ia_visitas[# p[0], p[1]] = _marca or _tiles_usados[# p[0], p[1]] or edificio_bool[# p[0], p[1]] or not terreno_cinta[terreno[# p[0], p[1]]]
											continue
										ia_visitas[# p[0], p[1]] = _marca
										if ia_contacto_ajeno(p[0], p[1], _pide[k], _tiles_usados)
											continue
										r = ia_camino_recurso(p[0], p[1], [_pide[k]], usable_grid_real, 3, _tiles_usados)
										if r.done{
											array_push(_tomas[k], {a : r.a, b : r.b, oa : p[0], ob : p[1], ca : e.a, cb : e.b})
											array_resize(ia_build_queue, 0)
											ds_grid_copy(_tiles_usados, ia_tiles_copia)
										}
										ds_grid_set_region(usable_grid_real, max(0, p[0] - 4), max(0, p[1] - 4), min(xsize - 1, p[0] + 4), min(ysize - 1, p[1] + 4), infinity)
									}
								}
								if array_length(_tomas[k]) < array_length(_tomas[m])
									m = k
							}
						#endregion
						#region Buscar dónde pasan más juntas
							_lista = []
							n = array_length(_tomas[m])
							for(i = 0; i < n; i += max(1, n div IA_EJERCITO_MUESTRAS)){
								e = _tomas[m][i]
								d = 0
								for(k = 0; k < array_length(_pide); k++){
									_min = infinity
									for(j = array_length(_tomas[k]) - 1; j >= 0 and k != m; j--)
										_min = min(_min, ia_distancia_celdas(e.a, e.b, _tomas[k][j].a, _tomas[k][j].b))
									if k != m
										d += _min
								}
								array_push(_lista, [d, e.ca, e.cb])
							}
							array_sort(_lista, ia_comparar)
							for(i = 0; i < array_length(_lista); i++){
								for(j = 0; j < array_length(_centros); j++)
									if ia_distancia_celdas(_lista[i][1], _lista[i][2], _centros[j][1], _centros[j][2]) < IA_EJERCITO_SEPARACION
										break
								if j = array_length(_centros)
									array_push(_centros, _lista[i])
							}
						#endregion
						if array_length(_centros) > 0{
							c = _centros[ia_orden_fallos[ia_queue_mejorar * 100 + IA_MEJORAR_EJERCITO] mod array_length(_centros)]
							array_push(_tomas, _tomas[m])
							array_push(_pide, _pide[m])
							array_delete(_tomas, m, 1)
							array_delete(_pide, m, 1)
							for(k = 0; k < array_length(_pide); k++)
								array_push(_fuentes, {a : c[1], b : c[2], rss : _pide[k]})
							ia_plan_culpa = -1
							ia_plan_fuentes = [[], []]
							ia_iniciar_plan({zonas : IA_ZONA_CARBON, liquido : -1}, ia_crear_obra(ia_plantillas_ejercito, _fuentes, -1,,,, _tomas), c[1], c[2], _tiles_usados)
							exit
						}
						ia_cancelar_proyecto()
					#endregion
				}
				else{
					#region Mejorar las cintas más cargadas
						if ia_temporizador = 0{
							if jugador_recursos[JUGADOR_IA, idr_bronce] < 1{
								ia_cancelar_proyecto()
								exit
							}
							#region Elegir la línea
								ia_mejorar_camino = []
								k = 0
								_lista = edificios_jugador_index[JUGADOR_IA, id_taladro]
								for(i = array_length(_lista) - 1; i >= 0; i--){
									e = _lista[i]
									for(j = array_length(e.outputs) - 1; j >= 0; j--){
										o = e.outputs[j]
										if o.jugador != JUGADOR_IA or not tag_edificio_cinta[o.index] or _tiles_usados[# o.a, o.b]
											continue
										p = ia_seguir_linea(o.a, o.b, IA_ENRUTADORES_MAX)
										ia_marcar_celdas(p, _tiles_usados, true)
										v = ia_evaluar_linea(p)
										if v[0] >= 0 and v[1] >= IA_SATURACION_MIN and v[1] > k{
											ia_mejorar_camino = p
											k = v[1]
										}
									}
								}
							#endregion
						}
						if ++ia_temporizador <= IA_TEMPORIZADOR{
							v = ia_evaluar_linea(ia_mejorar_camino)
							if v[0] >= 0 and v[1] >= IA_SATURACION_MIN{
								e = edificio_id[# ia_mejorar_camino[v[0]], ia_mejorar_camino[v[0] + 1]]
								n = ia_red_version
								construir(e.index = id_cinta_transportadora ? id_cinta_rapida : id_cinta_rapida_reforzada, e.dir, e.a, e.b, false, false, JUGADOR_IA)
								ia_red_version = n
								ia_orden_tiempo = timer
								exit
							}
						}
						ia_cancelar_proyecto()
					#endregion
				}
			}
		}
		else{
			var temp_complex = ia_build_queue[ia_build_pos]
			index = temp_complex[0]
			if index < 0{
				if index = -1
					ia_build_rss = temp_complex[1]
				else if index = -2{
					#region Terminar si el taladro ya quedó conectado
						a = temp_complex[2]
						b = temp_complex[3]
						if a >= 0 and b >= 0 and a < xsize and b < ysize and edificio_bool[# a, b]{
							e = edificio_id[# a, b]
							if e.jugador = JUGADOR_IA and e.index = id_taladro
								for(i = array_length(e.outputs) - 1; i >= 0; i--){
									o = e.outputs[i]
									if o.jugador != JUGADOR_IA
										continue
									if o.index = id_nucleo or ((tag_edificio_cinta[o.index] or o.index = id_enrutador) and ia_grid_camino[# o.a, o.b] & (1 << temp_complex[1]) and o.carga_total < edificio_carga_max[o.index] and array_length(ia_seguir_linea(o.a, o.b, IA_ENRUTADORES_MAX)) > 0){
										ia_cancelar_proyecto(true)
										exit
									}
								}
						}
					#endregion
				}
				else if index = -3{
					#region Marcar que la línea lleva otro recurso
						a = temp_complex[2]
						b = temp_complex[3]
						repeat(xsize * ysize){
							if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
								break
							e = edificio_id[# a, b]
							if e.jugador != JUGADOR_IA or (not tag_edificio_cinta[e.index] and e.index != id_selector and not tag_edificio_tunel[e.index]) or ia_grid_camino[# a, b] & (1 << temp_complex[1])
								break
							ia_grid_camino[# a, b] += 1 << temp_complex[1]
							p = ia_avanzar(e)
							a = p[0]
							b = p[1]
						}
					#endregion
				}
				if ++ia_build_pos = array_length(ia_build_queue)
					ia_cancelar_proyecto(true)
				exit
			}
			a = temp_complex[2]
			b = temp_complex[3]
			if not ia_pieza_posible(temp_complex){
				ia_cancelar_proyecto()
				exit
			}
			if not ia_desbloqueado(index) and not ia_investigar(index)
				exit
			#region Guardar la reserva de cobre
				i = array_get_index(edificio_precio_id[index], idr_cobre)
				if i >= 0 and (array_length(ia_queue) = 0 or ia_queue[0][0] != ia_queue_producir or ia_queue[0][1] != idr_cobre) and jugador_recursos[JUGADOR_IA, idr_cobre] - edificio_precio_num[index, i] < IA_RESERVA_COBRE
					exit
			#endregion
			if is_comprable(edificio_precio_id[index], edificio_precio_num[index], JUGADOR_IA, false){
				var edificio = ia_construir(index, temp_complex[1], a, b, (tag_edificio_tuberia[index] and array_length(temp_complex) > 4) ? temp_complex[4] : idl_agua)
				if edificio != null_edificio{
					ia_red_version++
					if index = id_selector
						set_edificio(true, temp_complex[4], edificio)
					else if index = id_enrutador and array_length(temp_complex) > 4
						ia_grid_camino[# a, b] = 1 << temp_complex[4]
					else if (tag_edificio_cinta[index] or tag_edificio_tunel[index]) and array_length(temp_complex) = 4
						ia_grid_camino[# a, b] = (ia_build_rss < 0) ? 0 : 1 << ia_build_rss
					else if tag_edificio_fabrica_drones[index]{
						set_edificio(true, ia_dron, edificio)
						#region Reservar la salida hasta el spawn
							var _campo = campo_orden(JUGADOR_IA, false, spawn_x, spawn_y), _borde = get_arround(a, b, temp_complex[1], edificio_size[index]), _dis = infinity, _salida = undefined
							for(i = 0; i < array_length(_borde); i += 2){
								aa = _borde[i]
								bb = _borde[i + 1]
								if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and _campo.dis[# aa, bb] < _dis{
									_dis = _campo.dis[# aa, bb]
									_salida = [aa, bb]
								}
							}
							if not is_undefined(_salida){
								ds_grid_clear(_tiles_usados, false)
								ia_reservar_camino(_campo, _salida[0], _salida[1], _tiles_usados)
							}
							campo_soltar(_campo)
						#endregion
					}
					ia_orden_tiempo = timer
					if ++ia_build_pos = array_length(ia_build_queue)
						ia_cancelar_proyecto(true)
					ia_marcar_construido(a, b)
					if not is_undefined(ia_nodos[index]) and ia_nodos[index].grupo = IA_GRUPO_DEFENSA{
						var chunk_a = floor(a / CHUNK_WIDTH), chunk_b = floor(b / CHUNK_HEIGHT)
						j = max(1, round(edificio_alcance[index] / (CHUNK_WIDTH * 48)))
						ds_grid_set_region(ia_chunk_defendidos, max(chunk_a - j, 0), max(chunk_b - j, 0), min(chunk_a + j, chunk_xsize - 1), min(chunk_b + j, chunk_ysize - 1), true)
					}
				}
			}
		}
	}
}