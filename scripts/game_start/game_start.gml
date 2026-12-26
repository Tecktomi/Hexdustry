function game_start(_nucleo = true){
	with control{
		if GRABANDO{
			grabacion_end($"Grabaciones/grabacion_{day_format()}.rec")
			buffer_write(buffer_grabacion, buffer_u32, GRABACION_VERSION)
			buffer_write(buffer_grabacion, buffer_u32, sim_seed[0])
			buffer_write(buffer_grabacion, buffer_s8, mapa)
		}
		var a, b, temp_complex
		if _nucleo and array_length(edificios_index[id_nucleo]) = 0{
			if mapa >= 0
			    load_escenario_buffer($"{DEFAULT_MAPS[mapa]}.txt", false)
			else{
				if not REPRODUCIENDO{
				    biome_seed = irandom(array_length(bioma_receta) - 1)
				    seed = random_get_seed()
					mapa_recursos = RECURSOS_NORMAL
				}
			    while not generar_mapa(seed, receta_recursos(bioma_receta[biome_seed], mapa_recursos)){}
			    bioma = biome_seed
			}
		}
		if _nucleo and mapa = -1
			mapa_empaquetar()
		clima_change = irandom_range(6_000, 12_000)
		if territorio_actual != -1
			aplicar_tecnologia_campanna()
		if GRABANDO{
			if mapa < 0{
				buffer_write(buffer_grabacion, buffer_u32, seed)
				buffer_write(buffer_grabacion, buffer_s8, biome_seed)
				buffer_write(buffer_grabacion, buffer_u16, mapa_recursos)
			}
			buffer_write(buffer_grabacion, buffer_u8, tutorial)
			buffer_write(buffer_grabacion, buffer_u8, oleadas)
			buffer_write(buffer_grabacion, buffer_u32, oleadas_tiempo)
			buffer_write(buffer_grabacion, buffer_u32, oleadas_tiempo_primera)
			buffer_write(buffer_grabacion, buffer_f64, multiplicador_vida_enemigos)
			buffer_write(buffer_grabacion, buffer_s8, dificultad)
			buffer_write(buffer_grabacion, buffer_bool, tecnologia)
			buffer_write(buffer_grabacion, buffer_u64, clima_change)
		}
		clima_vision = 1
		if bioma = bioma_cueva
			energia_solar = 0
		campos_iniciar()
		if array_length(misiones) > 0{
			mision_actual = -1
			pasar_mision()
		}
		pausa = 0
		guardado = false
		herramienta = HERRAMIENTA_CERRADA
		array_resize(demoler_marcados, 0)
		input_layer = 0
		get_file = 0
		win_step = 0
		menu = MENU_JUEGO
		image_index = 0
		mision_counter = array_create(EQUIPOS, 0)
		mision_continuar = -1
		accion_activa = array_create(accion_max, false)
		oleadas_timer = 0
		timer = 0
		clima = 0
		clima_step = 0
		audio_stop_sound(snd_rain)
		audio_stop_sound(snd_wind)
		win = 0
		oleada_count = 0
		edificios_construidos = 0
		drones_construidos = 0
		enemigos_eliminados = 0
		tecnologias_estudiadas = 0
		recursos_obtenidos = array_create(rss_max, 0)
		recursos_obtenidos_time_temp = array_create(rss_max, 0)
		recursos_obtenidos_time = array_create(0, array_create(rss_max, 0))
		energia_producida = array_create(0, 0)
		energia_producida_time = 0
		energia_consumida = array_create(0, 0)
		energia_consumida_time = 0
		energia_perdida = array_create(0, 0)
		energia_perdida_time = 0
		luces = array_create(0, {a : 0, b : 0, x : 0, y : 0, r : 0})
		clic_sound = false
		for(a = 0; a < xsize; a++)
			for(b = 0; b < ysize; b++)
				if terreno[# a, b] = idt_lava{
					temp_complex = abtoxy(a, b)
					array_push(luces, {a : a, b : b, x : temp_complex[0], y : temp_complex[1], r : 10, source : null_edificio})
				}
		for(a = array_length(drones) - 1; a >= 0; a--)
			delete_dron(drones[a])
		for(a = 0; a < rss_max; a++)
			for(b = 0; b < EQUIPOS; b++)
				array_set(jugador_recursos[b], a, carga_inicial[a])
		for(a = 0; a < chunk_xsize; a++)
			for(b = 0; b < chunk_ysize; b++){
				array_resize(chunk_explosion[# a, b], 0)
				update_background(a * CHUNK_WIDTH, b * CHUNK_HEIGHT)
			}
		grafic_hideui = false
		detect_features()
		EQUIPO_LIMIT = 3
		ia_spawn_preparado = false
		ds_grid_clear(ia_reservado, false)
		pvp_rivales = false
		array_resize(equipos_derrotados, 0)
		if game_mode = GAMEMODE_IA and _nucleo{
			var aa, bb, d, e, i, j, k, n, o
			#region Reservar el camino del spawn
				var _campo = campo_de_equipo(JUGADOR_IA, false), _camino = usable_grid_bool, _area = get_size(spawn_x, spawn_y, 0, 7)
				ds_grid_clear(ia_reservado, false)
				ds_grid_clear(_camino, false)
				ia_marcar_celdas(_area, ia_reservado, true)
				var len_area = array_length(_area)
				for(i = 0; i < len_area; i += 2){
					a = _area[i]
					b = _area[i + 1]
					if a < 0 or b < 0 or a >= xsize or b >= ysize or is_infinity(_campo.dis[# a, b])
						continue
					ia_reservar_camino(_campo, a, b, _camino)
				}
			#endregion
			if array_length(edificios_jugador_index[JUGADOR_IA, id_nucleo]) = 0{
				#region Elegir el sitio del núcleo de la IA
					ia_despejar_spawn()
					#region Buscar el sitio más cercano al spawn
						var _visto = usable_grid_bool, _comp = usable_grid_real, _cola = [spawn_x, spawn_y], _limite = max(IA_ESPACIO_MIN, floor(xsize * ysize / IA_ESPACIO_DIVISOR)), _bmod, _dentro, _pos = [spawn_x, spawn_y]
						ds_grid_clear(_visto, false)
						ds_grid_clear(_comp, 0)
						_visto[# spawn_x, spawn_y] = true
						for(k = 0; k < array_length(_cola); k += 2){
							a = _cola[k]
							b = _cola[k + 1]
							if _comp[# a, b] = 0 and terreno_cinta[terreno[# a, b]]{
								_area = get_size(a, b, 0, 7)
								_dentro = true
								len_area = array_length(_area)
								for(i = 0; i < len_area and _dentro; i += 2)
									if _area[i] < 0 or _area[i + 1] < 0 or _area[i] >= xsize or _area[i + 1] >= ysize or ia_reservado[# _area[i], _area[i + 1]]
										_dentro = false
								_area = get_size(a, b, 0, edificio_size[id_nucleo])
								len_area = array_length(_area)
								for(i = 0; i < len_area and _dentro; i += 2)
									if terreno[# _area[i], _area[i + 1]] = idt_hielo
										_dentro = false
								if _dentro{
									#region Medir el espacio libre
										var _lista = [a, b]
										_comp[# a, b] = 2
										for(i = 0; i < array_length(_lista) and array_length(_lista) < 2 * _limite; i += 2){
											_bmod = _lista[i + 1] & 1
											for(j = 0; j < 6; j++){
												aa = _lista[i] + DESFACE_A[_bmod, j]
												bb = _lista[i + 1] + DESFACE_B[_bmod, j]
												if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _comp[# aa, bb] != 0 or not terreno_cinta[terreno[# aa, bb]]
													continue
												_comp[# aa, bb] = 2
												array_push(_lista, aa, bb)
											}
										}
										if array_length(_lista) >= 2 * _limite{
											_pos = [a, b]
											break
										}
										var len_lista = array_length(_lista)
										for(i = 0; i < len_lista; i += 2)
											_comp[# _lista[i], _lista[i + 1]] = -1
									#endregion
								}
							}
							_bmod = b & 1
							for(j = 0; j < 6; j++){
								aa = a + DESFACE_A[_bmod, j]
								bb = b + DESFACE_B[_bmod, j]
								if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _visto[# aa, bb]
									continue
								_visto[# aa, bb] = true
								array_push(_cola, aa, bb)
							}
						}
					#endregion
					ia_despeje_a = _pos[0]
					ia_despeje_b = _pos[1]
					despejar_nucleo(ia_despeje_a, ia_despeje_b, true)
					campos_recalcular()
					ia_spawn_preparado = true
				#endregion
				add_edificio(id_nucleo, 0, ia_despeje_a, ia_despeje_b, JUGADOR_IA)
			}
			#region Iniciar la IA
				if array_length(edificios_jugador_index[JUGADOR_IA, id_nucleo]) > 0{
					IA = true
					ia_build_queue = array_create(0, array_create(0, 0))
					ia_build_pos = 0
					ia_queue = array_create(0, array_create(2, 0))
					ia_orden_activa = false
					ia_orden_tiempo = timer
					ia_nivel = 0
					ia_sin_energia = null_edificio
					ia_ritmo = array_create(rss_max, 0)
					ia_ingreso = array_create(rss_max, 0)
					ia_orden_espera = array_create(400, 0)
					ia_orden_fallos = array_create(400, 0)
					ia_stock = array_create(rss_max, 0)
					array_copy(ia_stock, 0, jugador_recursos[JUGADOR_IA], 0, rss_max)
					#region Tecnología inicial
						var _listo
						for(a = 0; a < edificio_max; a++){
							_listo = tag_edificio_construible[a] and not edificio_tecnologia[JUGADOR_IA, a]
							var len_tecnologia_prev = array_length(tecnologia_prev[a])
							for(i = 0; i < len_tecnologia_prev and _listo; i++)
								_listo = edificio_tecnologia[JUGADOR_IA, tecnologia_prev[a, i]]
							array_set(edificio_tecnologia_desbloqueable[JUGADOR_IA], a, _listo)
						}
					#endregion
					ia_plan = undefined
					ia_reintentos = 0
					ia_build_rss = 0
					ia_temporizador = 0
					ia_ultimo_ataque = timer - IA_ATAQUE_ESPERA
					ia_ataque_visto = ia_ultimo_ataque
					ia_reparar_pos = 0
					ia_red_version++
					ia_fallos = array_create(0, 0)
					ia_fallos_horno = array_create(0, 0)
					ia_mejorar_camino = array_create(0, 0)
					ia_yacimientos = array_create(0, null_yacimiento)
					ia_lineas = array_create(0, null_linea)
					ia_linea_activa = undefined
					ds_grid_clear(ia_chunk_construidos, false)
					ds_grid_clear(ia_chunk_defendidos, false)
					ds_grid_clear(ia_grid_camino, 0)
					ds_grid_clear(ia_grid_real, infinity)
					var nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
					ia_chunk_construidos_array = [[floor(nucleo.a / CHUNK_WIDTH), floor(nucleo.b / CHUNK_HEIGHT)]]
					ia_chunk_construidos[# floor(nucleo.a / CHUNK_WIDTH), floor(nucleo.b / CHUNK_HEIGHT)] = true
					var len = array_length(nucleo.coordenadas)
					array_resize(ia_tiles_nucleo, 0)
					for(i = 0; i < len;){
						a = nucleo.coordenadas[i++]
						b = nucleo.coordenadas[i++]
						array_push(ia_tiles_nucleo, a, b)
					}
					var visitado = usable_grid_bool, temp_queue = array_create(0, 0), counter = 0, temp_list = get_size(nucleo.a, nucleo.b, 0, edificio_size[id_nucleo]), maxi = 6
					len = array_length(temp_list)
					ds_grid_clear(visitado, false)
					var dis, desj, bmod, aaa, bbb
					for(a = 0; a < ore_max; a++)
						array_resize(ia_ores[a], 0)
					for(a = 0; a < len;){
						aa = temp_list[a++]
						bb = temp_list[a++]
						ds_grid_set(visitado, aa, bb, true)
						array_push(temp_queue, aa, bb, 0, 0)//a, b, dis, dir
						ia_grid_real[# aa, bb] = 0
					}
					for(counter = 0; array_length(temp_queue) > counter;){
						aaa = temp_queue[counter++]
						bbb = temp_queue[counter++]
						dis = temp_queue[counter++] + 1
						desj = temp_queue[counter++] + 5
						bmod = bbb & 1
						for(i = 0; i < maxi; i++){
							j = (i + desj) mod 6
							aa = aaa + DESFACE_A[bmod, j]
							bb = bbb + DESFACE_B[bmod, j]
							if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
								continue
							if not visitado[# aa, bb] and not edificio_bool[# aa, bb]{
								visitado[# aa, bb] = true
								if terreno_cinta[terreno[# aa, bb]]{
									ia_grid_real[# aa, bb] = dis
									a = ore[# aa, bb]
									if a >= 0
										array_push(ia_ores[a], [aa, bb])
									array_push(temp_queue, aa, bb, dis, j)
								}
							}
						}
						if dis > 1
							maxi = 3
					}
				}
				else
					IA = false
			#endregion
			if IA{
				#region Generar menas cercanas
					var _cubetas = array_create(IA_MENAS_DIS_MAX - IA_MENAS_DIS_MIN + 1), _ok
					var len_cubetas = array_length(_cubetas)
					for(i = 0; i < len_cubetas; i++)
						_cubetas[i] = array_create(0, 0)
					for(b = 0; b < ysize; b++)
						for(a = 0; a < xsize; a++){
							d = ia_grid_real[# a, b]
							if d >= IA_MENAS_DIS_MIN and d <= IA_MENAS_DIS_MAX
								array_push(_cubetas[d - IA_MENAS_DIS_MIN], a, b)
						}
					var len_nucleo_ores = array_length(nucleo_ores)
					for(i = 0; i < len_nucleo_ores; i++){
						o = nucleo_ores[i]
						n = 0
						var len_ia_ores = array_length(ia_ores[o])
						for(k = 0; k < len_ia_ores; k++)
							if ia_grid_real[# ia_ores[o][k][0], ia_ores[o][k][1]] <= IA_MENAS_DISTANCIA
								n++
						if n >= IA_MENAS_MIN
							continue
						_ok = false
						var len_cubetas_2 = array_length(_cubetas)
						for(d = 0; d < len_cubetas_2 and not _ok; d++){
							len_cubetas = array_length(_cubetas[d])
							for(k = 0; k < len_cubetas and not _ok; k += 2){
								a = _cubetas[d][k]
								b = _cubetas[d][k + 1]
								_ok = true
								_area = get_size(a, b, 0, 7)
								len_area = array_length(_area)
								for(j = 0; j < len_area and _ok; j += 2){
									aa = _area[j]
									bb = _area[j + 1]
									if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or ore[# aa, bb] >= 0
										_ok = false
								}
								_area = get_size(a, b, 0, 5)
								len_area = array_length(_area)
								for(j = 0; j < len_area and _ok; j += 2){
									aa = _area[j]
									bb = _area[j + 1]
									if edificio_bool[# aa, bb] or not terreno_cinta[terreno[# aa, bb]] or terreno[# aa, bb] = idt_hielo or ia_reservado[# aa, bb] or is_infinity(ia_grid_real[# aa, bb])
										_ok = false
								}
							}
						}
						if not _ok
							continue
						len_area = array_length(_area)
						for(j = 0; j < len_area; j += 2){
							aa = _area[j]
							bb = _area[j + 1]
							ore[# aa, bb] = o
							ore_amount[# aa, bb] = ore_size[o]
							array_push(ia_ores[o], [aa, bb])
							update_background(aa, bb)
						}
					}
				#endregion
				#region Extender las distancias con puentes
					var _lista, _pasos, _agua = usable_grid_real, _dis
					_cubetas = array_create(0, array_create(0, 0))
					ia_borrar_pasos()
					ia_marcar_agua(_agua)
					ia_indexar_pasos(_agua)
					var len_ia_pasos_celdas = array_length(ia_pasos_celdas)
					for(i = 0; i < len_ia_pasos_celdas; i += 2){
						a = ia_pasos_celdas[i]
						b = ia_pasos_celdas[i + 1]
						if edificio_bool[# a, b]
							continue
						_pasos = ia_pasos[# a, b]
						_dis = infinity
						var len_pasos = array_length(_pasos)
						for(j = 0; j < len_pasos; j++)
							_dis = min(_dis, ia_grid_real[# _pasos[j].a, _pasos[j].b] + _pasos[j].largo)
						if not is_infinity(_dis)
							ia_cubeta_agregar(_cubetas, _dis, a, b)
					}
					if array_length(_cubetas) = 0
						ia_borrar_pasos()
					else{
						ia_indexar_islas()
						for(_dis = 0; _dis < array_length(_cubetas); _dis++){
							_lista = _cubetas[_dis]
							if not is_array(_lista)
								continue
							len_lista = array_length(_lista)
							for(i = 0; i < len_lista; i += 2){
								a = _lista[i]
								b = _lista[i + 1]
								if not is_infinity(ia_grid_real[# a, b])
									continue
								ia_grid_real[# a, b] = _dis + IA_PUENTE_DISTANCIA
								o = ore[# a, b]
								if o >= 0
									array_push(ia_ores[o], [a, b])
								for(j = 0; j < 6; j++){
									aa = a + DESFACE_A[b & 1, j]
									bb = b + DESFACE_B[b & 1, j]
									if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and not _agua[# aa, bb] and is_infinity(ia_grid_real[# aa, bb]) and not edificio_bool[# aa, bb]
										ia_cubeta_agregar(_cubetas, _dis + 1, aa, bb)
								}
								_pasos = ia_pasos[# a, b]
								if not is_array(_pasos)
									continue
								len_pasos = array_length(_pasos)
								for(j = 0; j < len_pasos; j++)
									if is_infinity(ia_grid_real[# _pasos[j].a, _pasos[j].b]) and not edificio_bool[# _pasos[j].a, _pasos[j].b]
										ia_cubeta_agregar(_cubetas, _dis + _pasos[j].largo, _pasos[j].a, _pasos[j].b)
							}
							_cubetas[_dis] = 0
						}
					}
				#endregion
				ia_medir_agua()
				ia_analizar_mapa()
				#region Medir yacimientos
					var _marca = ia_nueva_marca(), _tiles_usados = usable_grid_bool
					ia_yacimientos = array_create(0, null_yacimiento)
					for(b = 0; b < ysize; b++)
						for(a = 0; a < xsize; a++){
							o = ore[# a, b]
							if (o != ido_cobre and o != ido_hierro) or ia_visitas[# a, b] = _marca or ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA
								continue
							d = ia_crear_yacimiento(o, ia_celdas_mena(a, b, _marca))
							if array_length(d.celdas) >= 2 * IA_YACIMIENTO_CELDAS
								array_push(ia_yacimientos, d)
						}
					ds_grid_clear(_tiles_usados, false)
					ia_zonas = 0
					ia_medir_bloqueo()
					for(i = array_length(ia_yacimientos) - 1; i >= 0; i--){
						d = ia_yacimientos[i]
						e = ia_contorno(d, _tiles_usados)
						n = is_undefined(e) ? 0 : array_length(e.taladros)
						if n < IA_YACIMIENTO_TALADROS{
							swap_pop(ia_yacimientos, i)
							continue
						}
						d.dis = ia_grid_real[# e.cadena[2 * e.cero], e.cadena[2 * e.cero + 1]]
						d.valor = ia_coste_taladro(d.dis, n)
					}
				#endregion
			}
		}
		if _nucleo{
			edificio_count = array_length(edificios_totales)
			for(a = 0; a < edificio_count; a++)
				edificios_totales[a].edificio_index = a
		}
		tip_actual = -1
		tip_edificio = null_edificio
		tip_inicio = edificio_count
		clear_edit()
		centrar_camara()
	}
}
