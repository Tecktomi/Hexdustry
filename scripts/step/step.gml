function step(){
	with control{
		var _seed_vista = 0, a = 0, b = 0, buffer = -1, _jugador = 0, _tipo = 0, _dmg = 0, muna = 0, munb = 0, len = 0, temp_time = 0, i = 0, aa = 0, bb = 0
		var temp_script = -1, _continuar = 0, _equipo = 0, _produce = 0, msg = 0, trazo = 0, _dron_count = 0, len_2 = 0, max_dis = 0, _oleada_forzada = false
		var _perdida = 0, _total = 0, _ganado = 0, _puntos = array_create(0, 0)
		var _ataque = false, temp_array_real = array_create(0, 0), temp_complex_list = array_create(0, 0), _dron_order = array_create(0, 0)
		var _grupo = array_create(0, null_dron), cambio = null_cambio, edificio = null_edificio, municion = null_municion, caida = null_caida, _avance = 0, _caida_x = 0, _caida_y = 0, target = null_dron, red = null_red
		var flujo = null_flujo, temp_explosion = null_explosion, dron = null_dron
		//Detenerse por LAG
		if online and not servidor and timer + LAG > server_timer
			exit
		_seed_vista = sim_random(0x7FFFFFFF)
		random_set_seed(sim_seed[0])
		//Input multijugador / grabación
		if (online and not servidor) or REPRODUCIENDO{
			//Carga perezosa grabación
			if REPRODUCIENDO
				while grabacion_pos < grabacion_size{
					if buffer_peek(buffer_grabacion, grabacion_pos + 1, buffer_u32) > timer
						break
					buffer_seek(buffer_grabacion, buffer_seek_start, grabacion_pos)
					msg = buffer_read(buffer_grabacion, buffer_u8)
					if msg = net_construir
						handle_construir(buffer_grabacion)
					else if msg = net_mover_dron
						handle_mover_dron(buffer_grabacion)
					else if msg = net_investigar
						handle_investigar(buffer_grabacion)
					else if msg = net_set_instrucciones
						handle_set_instrucciones(buffer_grabacion)
					else if msg = net_jugador_ido
						handle_jugador_ido(buffer_grabacion)
					else if msg = net_mision_movimiento or msg = net_mision_continuar
						handle_mision_evento(buffer_grabacion, msg)
					else if msg = net_accion
						handle_accion(buffer_grabacion)
					grabacion_pos = buffer_tell(buffer_grabacion)
				}
			//Aplicar cambios
			for(a = 0; a < array_length(cambios); a++){
				cambio = cambios[a]
				if cambio.step <= timer{
					array_delete(cambios, a--, 1)
					if cambio.tipo = cambio_construir{
						if tag_edificio_tunel[cambio.data.index]{
							build_able = cambio.data.able
							if edificio_bool[# cambio.data.tunel_a, cambio.data.tunel_b]
								build_target = edificio_id[# cambio.data.tunel_a, cambio.data.tunel_b]
						}
						else if tag_edificio_tuberia[cambio.data.index]
							set_liquido_construccion(cambio.data.liquido)
						construir(cambio.data.index, cambio.data.dir, cambio.data.a, cambio.data.b,, cambio.data.cheat, cambio.data.jugador)
					}
					else if cambio.tipo = cambio_mover_dron
						mover_dron(drones[cambio.data.index], cambio.data.x, cambio.data.y)
					else if cambio.tipo = cambio_investigar
						investigar(cambio.data.index,, cambio.data.cheat, cambio.data.jugador)
					else if cambio.tipo = cambio_instrucciones{
						if edificio_bool[# cambio.data.edificio_a, cambio.data.edificio_b]{
							edificio = edificio_id[# cambio.data.edificio_a, cambio.data.edificio_b]
							if edificio.edificio_index = cambio.data.edificio_index
								set_edificio_instruccion(edificio, cambio.data.cambio, cambio.data)
						}
					}
					else if cambio.tipo = cambio_eliminar_jugador
						eliminar_jugador(cambio.data.pos, cambio.data.limite)
					else if cambio.tipo = cambio_jugador_unido
						jugador_unido(cambio.data.slot, cambio.data.limite)
					else if cambio.tipo = cambio_mision
						mision_evento(cambio.data.msg, cambio.data.equipo)
					else if cambio.tipo = cambio_accion
						accion_activa[cambio.data.accion] = true
				}		
			}
			if REPRODUCIENDO and grabacion_pos = grabacion_size and array_length(cambios) = 0
				REPRODUCIENDO = false
		}
		if accion_activa[accion_oleadas_alternar]{
			accion_activa[accion_oleadas_alternar] = false
			oleadas = not oleadas
		}
		//Heartbeat servidor
		if online and servidor{
			buffer = buffer_create(2 + string_length(online_nombre), buffer_grow, 1)
			buffer_write(buffer, buffer_u8, net_heartbeat)
			buffer_write(buffer, buffer_string, online_nombre)
			server_broadcast_buffer(buffer)
			buffer_delete(buffer)
		}
		acumulator -= LOGIC_DT
		//Estadísticas / Guardado automático
		if win = 0 or online{
			if (++timer mod 3600) = 0{
				temp_array_real = array_create(rss_max, 0)
				array_copy(temp_array_real, 0, recursos_obtenidos_time_temp, 0, rss_max)
				for(a = 0; a < rss_max; a++)
					recursos_obtenidos[a] += recursos_obtenidos_time_temp[a]
				array_push(recursos_obtenidos_time, temp_array_real)
				recursos_obtenidos_time_temp = array_create(rss_max, 0)
				array_push(energia_producida, energia_producida_time)
				energia_producida_time = 0
				array_push(energia_consumida, energia_consumida_time)
				energia_consumida_time = 0
				array_push(energia_perdida, energia_perdida_time)
				energia_perdida_time = 0
				if auto_guardado and not mapa_editado
					save()
			}
			if online and servidor and ((timer mod LAG) = 0 or (timer mod LAG) = LAG / 2)
				server_sync_timer()
		}
		//Ciclo caminos
		for(a = array_length(edificios_cargando) - 1; a >= 0; a--){
			edificio = edificios_cargando[a]
			if edificio.idle or edificio.vida <= 0
				continue
			scr_caminos(edificio)
		}
		//Ciclo edificios
		for(a = 0; a < edificio_max; a++) if not edificio_inerte[a] and not tag_camino_o_tunel[a] and array_length(edificios_activos[a]) > 0{
			temp_script = edificio_script[a]
			for(b = array_length(edificios_activos[a]) - 1; b >= 0; b--){
				edificio = edificios_activos[a, b]
				if edificio.idle or edificio.vida <= 0
					continue
				temp_script(edificio)
				if edificio.eliminar and edificio.fuel <= 0
					array_push(edificios_pendientes, edificio)
			}
		}
		for(a = array_length(edificios_fuego) - 1; a >= 0; a--){
			edificio = edificios_fuego[a]
			if --edificio.fuego <= 0
				array_disorder_remove(edificios_fuego, edificio, ptre_fuego)
			herir_edificio(0.2, edificio)
			if grafic_humo and image_index mod 10 = a mod 10
				array_push(humos, add_particula(edificio.center_x, edificio.center_y, edificio.a, edificio.b, sim_random_range(-1, 1), sim_random_range(-1, 1), 30))
		}
		procesar_pendientes()
		//Drones
		dron_logic()
		//Ciclo de disparos
		for(a = array_length(municiones) - 1; a >= 0; a--){
			municion = municiones[a]
			target = municion.target
			_jugador = municion.jugador
			_tipo = municion.tipo
			_dmg = municion.dmg
			municion.origen_x = municion.x
			municion.origen_y = municion.y
			municion.x += municion.hmove
			municion.y += municion.vmove
			if municion.rastreador{
				if municion.target != null_dron{
					municion.x += 0.2 * sign(municion.target.x - municion.x)
					municion.y += 0.2 * sign(municion.target.y - municion.y)
				}
				else if municion.target_build != null_edificio{
					municion.x += 0.2 * sign(municion.target_build.center_x - municion.x)
					municion.y += 0.2 * sign(municion.target_build.center_y - municion.y)
				}
			}
			trazo = line_of_sight(municion.origen_x, municion.origen_y, municion.x, municion.y, trazo_celdas)
			for(b = 1; b < trazo; b++){
				muna = trazo_celdas[2 * b]
				munb = trazo_celdas[2 * b + 1]
				if grafic_humo and municion.humo
					array_push(humos, add_particula(municion.x, municion.y, muna, munb, sim_random_range(-1, 1), sim_random_range(-1, 1), sim_irandom_range(20, 30)))
				//Colisión Edificio
				if muna >= 0 and munb >= 0 and muna < xsize and munb < ysize and edificio_bool[# muna, munb]{
					edificio = edificio_id[# muna, munb]
					if _tipo != municion_tipo_mortero and aliados[# edificio.jugador, municion.jugador]{
						if municion.incendiario{
							if edificio.fuego = 0
								array_disorder_push(edificios_fuego, edificio, ptre_fuego)
							edificio.fuego = 300
						}
						if _tipo != municion_tipo_perforadora{
							municion.dis = 0
							break
						}
					}
				}
				//Colisión Dron
				if _tipo != municion_tipo_gas and _tipo != municion_tipo_perforadora and _tipo != municion_tipo_mortero and target != null_dron and target.vida > 0 and muna = target.a and munb = target.b{
					municion.dis = 0
					break
				}
				if _tipo = municion_tipo_perforadora
					herir_hexagono(muna, munb, floor(_dmg / 2), false, municion.jugador)
			}
			if --municion.dis <= 0{
				if b >= trazo{
					muna = xytoa(municion.x, municion.y)
					munb = xytob(municion.x, municion.y)
				}
				swap_pop(municiones, a)
				if _tipo = municion_tipo_mortero
					herir_hexagono(muna, munb, _dmg,, _jugador)
				else{
					//Daño unidad
					if target != null_dron and target.vida > 0{
						if municion.incendiario
							aplicar_efecto(1, 120, target)
						if _tipo != municion_tipo_gas
							herir_hexagono(muna, munb, _dmg,, _jugador)
					}
					//Daño edificio
					if municion.target_build != null_edificio and municion.target_build.vida > 0
						herir_hexagono(muna, munb, _dmg,, _jugador)
				}
				if _tipo = municion_tipo_misil or _tipo = municion_tipo_mortero
					explosion(municion.x, municion.y, municion.target_build, municion.radio,, municion.incendiario, _jugador)
			}
		}
		#region Caída y hundimiento de drones
			for(a = array_length(caidas) - 1; a >= 0; a--){
				caida = caidas[a]
				caida.time--
				if dron_aereo[caida.index]{
					caida.rumbo += caida.giro * CAIDA_CURVA / CAIDA_TIEMPO
					caida.dir += caida.giro * CAIDA_GIRO / CAIDA_TIEMPO
					_avance = caida.vel * lerp(CAIDA_FRENO, 1, caida.time / CAIDA_TIEMPO)
					caida.x += lengthdir_x(_avance, caida.rumbo)
					caida.y += lengthdir_y(_avance, caida.rumbo)
					if grafic_humo and caida.time mod CAIDA_HUMO = 0
						array_push(humos, add_particula(caida.x, caida.y, xytoa(caida.x, caida.y), xytob(caida.x, caida.y), sim_random_range(-1, 1), sim_random_range(-1, 1), sim_irandom_range(30, 50)))
				}
				else{
					_avance = caida.vel * caida.time / HUNDIMIENTO_TIEMPO
					_caida_x = caida.x + lengthdir_x(_avance, caida.rumbo)
					_caida_y = caida.y + lengthdir_y(_avance, caida.rumbo)
					if pos_libre(_caida_x, _caida_y, tag_agua){
						caida.x = _caida_x
						caida.y = _caida_y
					}
				}
				if caida.time <= 0{
					swap_pop(caidas, a)
					if dron_aereo[caida.index]
						explosion(caida.x, caida.y,, CAIDA_RADIO + CAIDA_RADIO_VIDA * dron_vida_max[caida.index], CAIDA_DMG * dron_vida_max[caida.index],, -1)
				}
			}
		#endregion
		//Oleadas
		_oleada_forzada = accion_activa[accion_oleada]
		accion_activa[accion_oleada] = false
		_ataque = not oleadas and timer mod IA_ATAQUE_PAUSA = 0
		if oleadas and (++oleadas_timer >= 60 * oleadas_tiempo_primera or _oleada_forzada){
			temp_time = oleadas_timer / 60 - oleadas_tiempo_primera
			if (temp_time mod oleadas_tiempo) = 0 or _oleada_forzada{
				if mision_actual >= 0 and mision.objetivo = idm_sobrevivir_oleadas{
					for(_equipo = 2; _equipo < EQUIPO_LIMIT; _equipo++)
						mision_counter[_equipo]++
					if mision_counter[2] >= mision.target_num
						oleadas = false
				}
				_ataque = true
				temp_complex_list = get_size(spawn_x, spawn_y, 0, 7)
				oleada_count++
				len = min(OLEADA_FUERZA_MAX, floor(oleada_count + 2 + OLEADA_CUADRATICO * sqr(oleada_count)))
				i = 0
				_dron_count = 0
				#region Traer una Mula en lugar de un par de unidades
					if IA and (array_length(edificios_jugador_index[JUGADOR_IA, id_puerto_de_carga]) > 0 or is_comprable(edificio_precio_id[id_puerto_de_carga], equipo_precio_num[JUGADOR_IA][id_puerto_de_carga], JUGADOR_IA, false)) and array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) < DRONES_TIPO and irandom(IA_OLEADA_MULA - 1) = 0{
						add_dron(clamp(temp_complex_list[0], 0, xsize - 1), clamp(temp_complex_list[1], 0, ysize - 1), idd_mula, JUGADOR_IA)
						_dron_count = IA_OLEADA_MULA_PESO
					}
				#endregion
				while _dron_count < len{
					aa = clamp(temp_complex_list[i++], 0, xsize - 1)
					bb = clamp(temp_complex_list[i++], 0, ysize - 1)
					i = i mod array_length(temp_complex_list)
					//Generación marina
					if campo_de_equipo(JUGADOR_IA, true).dis[# aa, bb] < infinity{
						_dron_order = [idd_destructor, idd_barco, idd_bombardero, idd_helicoptero, idd_kamikaze]
						len_2 = array_length(_dron_order)
						for(a = 0; a < len_2; a++)
							if irandom(len) > _dron_count + dron_peso[_dron_order[a]] or dron_peso[_dron_order[a]] = 1{
								add_dron(aa, bb, _dron_order[a], JUGADOR_IA,, true)
								_dron_count += dron_peso[_dron_order[a]]
								break
							}
					}
					//Generación terrestre
					else{
						max_dis = campo_de_equipo(JUGADOR_IA, false).dis[# aa, bb]
						if is_infinity(max_dis) or not terreno_caminable[terreno[# aa, bb]] or (tutorial = 0 and random(1) < 0.15)
							_dron_order = [idd_bombardero, idd_helicoptero, idd_kamikaze]
						else
							_dron_order = [idd_titan, idd_tanque, idd_arana]
						len_2 = array_length(_dron_order)
						for(a = 0; a < len_2; a++)
							if irandom(len) > _dron_count + dron_peso[_dron_order[a]] or dron_peso[_dron_order[a]] = 1{
								add_dron(aa, bb, _dron_order[a], JUGADOR_IA,, true)
								_dron_count += dron_peso[_dron_order[a]]
								break
							}
					}
				}
			}
		}
		#region Sumar al ataque las unidades agrupadas de la IA
			if _ataque{
				for(a = array_length(drones_jugador[JUGADOR_IA]) - 1; a >= 0; a--){
					dron = drones_jugador[JUGADOR_IA][a]
					if not dron.oleada and (tag_drones_de_ataque[dron.index] or tag_dron_marino[dron.index]) and (dron.modo != DRON_MOVER or dron.index = idd_bombardero)
						array_push(_grupo, dron)
				}
				if array_length(_grupo) >= ia_personalidad.grupo{
					len = array_length(_grupo)
					for(a = 0; a < len; a++){
						_grupo[a].oleada = true
						dron_target_nucleo(_grupo[a])
					}
					avisar_fabricas_drones(JUGADOR_IA)
				}
			}
		#endregion
		//Misiones
		_continuar = mision_continuar
		mision_continuar = -1
		if accion_activa[accion_mision]{
			accion_activa[accion_mision] = false
			if mision_actual >= 0
				pasar_mision()
		}
		if mision_actual >= 0 and (win = 0 or online){
			if _continuar >= 0 and tag_mision_continuar[mision.objetivo] and not oleadas
				pasar_mision(_continuar)
			if mision.tiempo > 0{
				if --mision_current_tiempo <= 0{
					if mision.tiempo_victoria
						pasar_mision()
					else{
						win = 2
						if not online
							oleadas = false
					}
				}
			}
		}
		if mision_actual >= 0 and (win = 0 or online){
			if mision.objetivo = idm_tener_acumulado{
				for(_equipo = 2; _equipo < EQUIPO_LIMIT; _equipo++){
					mision_counter[_equipo] = jugador_recursos[_equipo, mision.target_id]
					if mision_counter[_equipo] >= mision.target_num{
						pasar_mision(_equipo)
						break
					}
				}
			}
			else if mision.objetivo = idm_tener_construido{
				for(_equipo = 2; _equipo < EQUIPO_LIMIT; _equipo++){
					mision_counter[_equipo] = array_length(edificios_jugador_index[_equipo, mision.target_id])
					if mision_counter[_equipo] >= mision.target_num{
						pasar_mision(_equipo)
						break
					}
				}
			}
			else if mision.objetivo = idm_apretar_ADWS{
				for(_equipo = 2; _equipo < EQUIPO_LIMIT; _equipo++)
					if mision_counter[_equipo] >= mision.target_num{
						pasar_mision(_equipo)
						break
					}
			}
		}
		if bioma != bioma_cueva
			energia_solar = clamp(2 * sin((timer + 900) / 1800) - 0.3 * clima, 0, 1)
		//Ciclo de redes
		for(a = array_length(redes) - 1; a >= 0; a--){
			red = redes[a]
			_produce = red_produccion(red)
			red.bateria = clamp(red.bateria + (_produce - red.consumo) / 30, 0, red.bateria_max)
			red.promedio = (19 * red.promedio + _produce - red.consumo) / 20
			_equipo = red.edificios[0].jugador
			_perdida = (red.generacion - _produce) / 60
			if _produce + red.bateria >= max(1, red.consumo) and red.bateria = red.bateria_max
				_perdida += (_produce - red.consumo) / 60
			jugador_conteo[# _equipo, CONTEO_ENERGIA] += red.generacion / 60
			jugador_conteo[# _equipo, CONTEO_ENERGIA_PERDIDA] += _perdida
			if _equipo = jugador{
				energia_producida_time += red.generacion / 60
				energia_consumida_time += red.consumo / 60
				energia_perdida_time += _perdida
			}
		}
		//Ciclo flujos
		for(a = array_length(flujos) - 1; a >= 0; a--){
			flujo = flujos[a]
			flujo.almacen = clamp(flujo.almacen + (flujo.generacion - flujo.consumo) / 30, 0, flujo.almacen_max)
			flujo.promedio = (19 * flujo.promedio + flujo.generacion - flujo.consumo) / 20
			if flujo.almacen < 1 and flujo.generacion = 0{
				if grafic_luz and flujo.liquido = 3
					for(b = array_length(flujo.edificios) - 1; b >= 0; b--){
						edificio = flujo.edificios[b]
						encender_luz(false, edificio)
					}
				if flujo.liquido_forzado = 0
					flujo.liquido = -1
			}
		}
		medir_eficiencias()
		if array_length(explosion_queue) > 0{
			for(a = 0; a < array_length(explosion_queue); a++){
				temp_explosion = explosion_queue[a]
				explosion(temp_explosion.x, temp_explosion.y, temp_explosion.edificio, temp_explosion.radio, temp_explosion.dmg, temp_explosion.incendiario, temp_explosion.jugador)
			}
			array_resize(explosion_queue, 0)
		}
		//Equipos derrotados en PvP
		if array_length(equipos_derrotados) > 0{
			for(a = 0; a < array_length(equipos_derrotados); a++)
				equipo_abandonar(equipos_derrotados[a])
			array_resize(equipos_derrotados, 0)
		}
		//Explosión nuclear
		if nuclear_step > 0{
			if --nuclear_step > 150 and draw_once{
				draw_set_color(c_white)
				draw_set_alpha((nuclear_step - 150) / 150)
				draw_rectangle(0, 0, room_width, room_height, false)
			}
			if draw_once and nuclear_x >= 0
				draw_sprite_off(spr_blur, 0, nuclear_x, nuclear_y,,,,, nuclear_step / 300)
			draw_set_color(c_black)
			draw_set_alpha(1)
		}
		//IA
		if IA and (timer mod ia_dificultad.construir = 0 or timer mod ia_dificultad.planificar = 0){
			ia_step()
			array_copy(ia_stock, 0, jugador_recursos[JUGADOR_IA], 0, rss_max)
		}
		else if IA and not is_undefined(ia_plan) and ia_plan.version = ia_red_version and array_length(ia_build_queue) = 0
			ia_continuar_plan()
		#region Puntaje
			if timer mod PUNTAJE_ESPERA = 0
				for(_equipo = 1; _equipo < EQUIPO_LIMIT; _equipo++){
					_puntos = array_create(PUNTAJE_MAX, 0)
					#region Economía
						_total = 0
						for(a = 0; a < rss_max; a++)
							if jugador_producido[# _equipo, a] > 0
								_total += (jugador_producido[# _equipo, a] + PUNTOS_PRIMERO) * (1 + recurso_tier[a])
						_puntos[PUNTAJE_ECONOMIA] = PUNTOS_RECURSO * _total
						_ganado = jugador_conteo[# _equipo, CONTEO_ENERGIA]
						if _ganado > 0
							_puntos[PUNTAJE_ECONOMIA] += PUNTOS_ENERGIA * power(_ganado, PUNTAJE_EXPONENTE) / (_ganado + jugador_conteo[# _equipo, CONTEO_ENERGIA_PERDIDA])
					#endregion
					#region Tecnología
						_total = 0
						for(a = tecnologia ? edificio_max - 1 : -1; a >= 0; a--)
							if edificio_tecnologia[_equipo, a]
								_total += edificio_tecnologia_nivel[a]
						_puntos[PUNTAJE_TECNOLOGIA] = PUNTOS_TECNOLOGIA * _total
					#endregion
					#region Territorio
						_total = 0
						for(a = 0; a < chunk_xsize; a++)
							for(b = 0; b < chunk_ysize; b++)
								_total += (array_length(chunk_edificios_jugador[_equipo][# a, b]) > 0)
						_puntos[PUNTAJE_TERRITORIO] = PUNTOS_CHUNK * _total
					#endregion
					#region Militar
						_total = 0
						_ganado = conteo_rivales(_equipo, CONTEO_DMG)
						if _ganado > 0
							_total += PUNTOS_DMG * power(_ganado, PUNTAJE_EXPONENTE) / (_ganado + jugador_conteo[# _equipo, CONTEO_DMG])
						_ganado = conteo_rivales(_equipo, CONTEO_EDIFICIOS_PERDIDOS)
						if _ganado > 0
							_total += PUNTOS_EDIFICIOS * power(_ganado, PUNTAJE_EXPONENTE) / (_ganado + jugador_conteo[# _equipo, CONTEO_EDIFICIOS_PERDIDOS])
						_ganado = conteo_rivales(_equipo, CONTEO_DRONES_PERDIDOS)
						if _ganado > 0
							_total += PUNTOS_DRONES * power(_ganado, PUNTAJE_EXPONENTE) / (_ganado + jugador_conteo[# _equipo, CONTEO_DRONES_PERDIDOS])
						_puntos[PUNTAJE_MILITAR] = _total
					#endregion
					for(a = 0; a < PUNTAJE_TOTAL; a++)
						_puntos[PUNTAJE_TOTAL] += _puntos[a]
					puntaje[_equipo] = _puntos
				}
		#endregion
		#region Preparar el campo del punto de reunión
			if is_struct(campo_previo){
				if campo_previo.paso < array_length(campo_previo.cubos)
					campo_previo.paso = campo_propagar(campo_previo.campo, campo_previo.cubos, 0, campo_previo.paso, CAMPO_PASO)
				else if is_undefined(ia_plan) and array_length(ia_build_queue) = 0
					campo_descartar()
			}
			else if IA and not is_undefined(ia_plan) and not is_undefined(ia_plan.obra.tomas) and not array_any(campos, function(e){
				return e.equipo = JUGADOR_IA and not e.agua and e.a = control.spawn_x and e.b = control.spawn_y
			})
				campo_crear(JUGADOR_IA, false, spawn_x, spawn_y, true)
		#endregion
		if bioma != bioma_cueva and timer >= clima_change or accion_activa[accion_clima]{
			accion_activa[accion_clima] = false
			clima_step = clima
			clima = 1 - clima
			clima_change += irandom_range(6_000, 12_000)
			if bioma = bioma_desierto
				clima_vision = 1 - 0.5 * clima
		}
		sim_random(0x7FFFFFFF, 0)
		random_set_seed(_seed_vista)
		if REPRODUCIENDO{
			draw_once = false
			array_resize(efectos, 0)
			array_resize(humos, 0)
			array_resize(fuegos, 0)
			exit
		}
		//--------------------------------------------EVENTOS-VISUALES--------------------------------------------
		//Viento
		if timer mod 20 = 0{
			viento_dir += random_range(-0.01, 0.01)
			viento_mag = clamp(viento_mag + random_range(-0.01, 0.01), 0.5, 2)
		}
		draw_once = false
	}
}