function delete_edificio(edificio = control.null_edificio, destruccion = false, manual = false, _cheat = control.cheat){
	with control{
		if not edificio_bool[# edificio.a, edificio.b]{
			show_debug_message($"###ADVERTENCIA###\n  Intentando eliminar {edificio.index = -1 ? "??" : edificio_nombre[edificio.index]} en {edificio.a}, {edificio.b}")
			exit
		}
		var index = edificio.index, pre_vida = edificio.vida, aa = edificio.a, bb = edificio.b, _jugador = edificio.jugador
		if _jugador = JUGADOR_IA{
			ia_red_version++
			if destruccion
				ia_ultimo_ataque = timer
		}
		if (online or GRABANDO) and manual and not destruccion{
			server_set_instrucciones(edificio, cambio_edificio_eliminar, {cheat : _cheat})
			if online and not servidor
				exit
		}
		if IA and (destruccion or manual)
			ia_olvidar_fallos(aa, bb)
		var chunk_x = edificio.chunk_x, chunk_y = edificio.chunk_y
		var a, b, flag, temp_edificio, i, dis, dron, aaa, bbb
		edificio.vida = 0
		array_disorder_remove(edificios_index[index], edificio, ptre_index)
		if index = id_nucleo and menu = MENU_JUEGO{
			if nucleos[_jugador] = edificio{
				nucleos[_jugador] = null_edificio
				for(a = array_length(edificios_index[id_nucleo]) - 1; a >= 0; a--)
					if edificios_index[id_nucleo, a].jugador = _jugador{
						nucleos[_jugador] = edificios_index[id_nucleo, a]
						break
					}
			}
			if _jugador = jugador{
				flag = true
				for(a = array_length(edificios_index[id_nucleo]) - 1; a >= 0; a--){
					temp_edificio = edificios_index[id_nucleo, a]
					if temp_edificio.jugador = _jugador{
						flag = false
						break
					}
				}
				if flag{
					win = 2
					selected_dron = null_dron
					pausa = 0
				}
			}
		}
		if destruccion and mision_actual >= 0 and mision.objetivo = idm_destruir_edificio and mision.target_id = index
			for(var _equipo = 2; _equipo < EQUIPO_LIMIT; _equipo++)
				if aliados[# _jugador, _equipo] and ++mision_counter[_equipo] >= mision.target_num{
					pasar_mision(_equipo)
					break
				}
		array_disorder_remove(edificios_jugador[_jugador], edificio, ptre_jugador)
		array_disorder_remove(edificios_jugador_index[_jugador, index], edificio, ptre_jugador_index)
		array_disorder_remove(chunk_edificios[# chunk_x, chunk_y], edificio, ptre_chunk)
		array_disorder_remove(chunk_edificios_jugador[_jugador][# chunk_x, chunk_y], edificio, ptre_chunk_jugador)
		for(a = edificio.chunk_mina; a <= edificio.chunk_maxa; a++)
			for(b = edificio.chunk_minb; b <= edificio.chunk_maxb; b++){
				if edificio_draw_estatico[index]{
					array_remove(chunk_edificios_estatico[# a, b], edificio)
					chunk_edificios_dirty[# a, b] = true
				}
				else
					array_remove(chunk_edificios_dinamico[# a, b], edificio)
				array_remove(chunk_edificios_draw[# a, b], edificio)
			}
		edificios_counter[index]--
		array_disorder_remove(edificios_totales, edificio, ptre_total)
		if destruccion{
			array_push(repair_array[_jugador], aa, bb, index, edificio.dir, edificio.mode, edificio.select, tag_edificio_tuberia[index] ? edificio.flujo.liquido : -1)
			if aliados[# _jugador, jugador]
				edificios_destruidos++
			else
				edificios_perdidos++
		}
		desactivar_edificio(edificio)
		for(a = real(index = id_procesador); a < array_length(edificio.procesador_link); a++)
			array_remove(edificio.procesador_link[a].procesador_link, edificio)
		#region Torres reparadoras
			if index = id_torre_reparadora{
				for(a = array_length(edificio.edificios_cercanos) - 1; a >= 0; a--){
					temp_edificio = edificio.edificios_cercanos[a]
					array_remove(temp_edificio.reparadores_cercanos, edificio)
				}
			}
			flag = pre_vida < edificio_vida[index]
			for(a = array_length(edificio.reparadores_cercanos) - 1; a >= 0; a--){
				temp_edificio = edificio.reparadores_cercanos[a]
				array_remove(temp_edificio.edificios_cercanos, edificio)
				if flag
					array_remove(temp_edificio.edificios_cercanos_heridos, edificio)
				if temp_edificio.link = edificio
					temp_edificio.link = null_edificio
			}
		#endregion
		if index = id_ensambladora and edificio.mode{
			temp_edificio = edificio.link
			for(a = 0; a < rss_max; a++)
				if a != idr_electronicos
					temp_edificio.carga[a] = 0
			temp_edificio.carga_total = 0
			temp_edificio.mode = false
			temp_edificio.carga_max[idr_cobre] = 10
			temp_edificio.carga_input[idr_cobre] = true
			temp_edificio.carga_max[idr_vidrio] = 10
			temp_edificio.carga_input[idr_vidrio] = true
			temp_edificio.carga_max[idr_electronicos] = 0
			temp_edificio.carga_input[idr_electronicos] = false
			temp_edificio.carga_max[idr_plastico] = 0
			temp_edificio.carga_input[idr_plastico] = false
			temp_edificio.carga_max[idr_bateria] = 0
			temp_edificio.carga_input[idr_bateria] = false
			temp_edificio.carga_output[idr_modulos] = false
			temp_edificio.carga_output[idr_electronicos] = true
			calcular_edificios_adyascentes(temp_edificio)
			temp_edificio.link = null_edificio
		}
		//Ser reciclado
		if edificio_size[index] <= 3 and tag_edificio_construible[index]{
			for(a = array_length(edificios_index[id_planta_de_reciclaje]) - 1; a >= 0; a--){
				temp_edificio = edificios_index[id_planta_de_reciclaje][a]
				if temp_edificio.select = -1 and temp_edificio.jugador = _jugador and point_distance(edificio.center_x, edificio.center_y, temp_edificio.center_x, temp_edificio.center_y) < PLANTA_RECICLAJE_RANGE{
					temp_edificio.mode = true
					temp_edificio.select = index
					break
				}
			}
		}
		//Cancelar coordenadas
		var len = array_length(edificio.coordenadas)
		for(i = 0; i < len;){
			a = edificio.coordenadas[i++]
			b = edificio.coordenadas[i++]
			ds_grid_set(edificio_bool, a, b, false)
			ds_grid_set(edificio_id, a, b, null_edificio)
			ds_grid_set(edificio_draw, a, b, false)
		}
		campos_edificio(edificio, false)
		if grafic_luz
			encender_luz(false, edificio)
		if (menu = MENU_JUEGO or menu = MENU_EDITOR_JUEGO) and index = id_nucleo and array_length(edificios_index[id_nucleo]) > 0
			for(i = array_length(drones) - 1; i >= 0; i--){
				dron = drones[i]
				if dron.target = edificio and dron.jugador = JUGADOR_IA
					dron_target_nucleo(dron)
			}
		edificio.vivo = false
		if edificio_armas[index]{
			if edificio.target != null_dron and edificio.target.vida > 0
				array_disorder_remove(edificio.target.torres, edificio, ptre_torre_dron)
		}
		//Eliminar tuneles
		if tag_edificio_tunel[index] and not edificio.idle{
			edificio.link.idle = true
			edificio.link.link = null_edificio
		}
		//Cancelar outputs
		for(a = array_length(edificio.outputs) - 1; a >= 0; a--){
			temp_edificio = edificio.outputs[a]
			array_remove(temp_edificio.inputs, edificio)
			if temp_edificio.index = id_cinta_transportadora
				camino_calcular_in(temp_edificio)
		}
		delete(edificio.outputs)
		//Cancelar inputs
		for(a = array_length(edificio.inputs) - 1; a >= 0; a--){
			temp_edificio = edificio.inputs[a]
			array_remove(temp_edificio.outputs, edificio)
			if temp_edificio.output_index >= array_length(temp_edificio.outputs)
				temp_edificio.output_index = 0
		}
		delete(edificio.inputs)
		//Eliminar instrucciones de Puertos de Carga
		for(a = array_length(edificios_jugador_index[_jugador, id_puerto_de_carga]) - 1; a >= 0; a--){
			temp_edificio = edificios_jugador_index[_jugador, id_puerto_de_carga][a]
			for(b = array_length(temp_edificio.instruccion) - 1; b >= 0; b--)
				if (temp_edificio.instruccion[b, 1] = edificio.a and temp_edificio.instruccion[b, 2] = edificio.b) or (temp_edificio.instruccion[b, 3] = edificio.a and temp_edificio.instruccion[b, 4] = edificio.b){
					array_delete(temp_edificio.instruccion, b, 1)
					for(var c = array_length(drones_jugador_index[_jugador, idd_mula]) - 1; c >= 0; c--){
						dron = drones_jugador_index[_jugador, idd_mula][c]
						if  dron.target = temp_edificio
							if dron.dir_move = b{
								if array_length(temp_edificio.instruccion) = 0{
									dron.modo = DRON_IDLE
									dron.target = null_edificio
								}
								else{
									dron.modo = DRON_BUSCAR_INSTRUCCION
									dron.temp_target = dron.target
								}
							}
							else if dron.dir_move > b
								dron.dir_move--
					}
					if array_length(temp_edificio.instruccion) = 0
						temp_edificio.select = 0
					else
						temp_edificio.select = temp_edificio.select mod array_length(temp_edificio.instruccion)
					continue
				}
		}
		if index = id_puerto_de_carga
			for(a = array_length(drones_jugador_index[_jugador, idd_mula]) - 1; a >= 0; a--){
				dron = drones_jugador_index[_jugador, idd_mula][a]
				if dron.target = edificio{
					dron.target = null_edificio
					dron.temp_target = null_edificio
					dron.modo = DRON_IDLE
				}
			}
		//Cancelar red
		if edificio_energia[index]{
			var temp_red = edificio.red, red_bateria, agregado, nodo, isla, temp_red_2, isla_bateria, pila, visitado
			array_disorder_remove(temp_red.edificios, edificio, ptre_red)
			//Eliminar la red si no hay más edificios
			if array_length(temp_red.edificios) = 0{
				delete(temp_red.edificios)
				array_disorder_remove(redes, temp_red, 0)
			}
			else{
				change_energia(0, edificio)
				//Eliminar conecciones directas
				for(a = array_length(edificio.energia_link) - 1; a >= 0; a--){
					temp_edificio = edificio.energia_link[a]
					array_remove(temp_edificio.energia_link, edificio)
				}
				//Revisar nuevo estado de red
				red_bateria = 0
				for(a = array_length(temp_red.edificios) - 1; a >= 0; a--){
					temp_edificio = temp_red.edificios[a]
					if temp_edificio.index = id_bateria
						red_bateria++
				}
				agregado = array_create(array_length(edificios_totales), false)
				visitado = array_create(array_length(edificios_totales), false)
				while array_length(temp_red.edificios) > 0{
					nodo = temp_red.edificios[array_length(temp_red.edificios) - 1]
					if not visitado[nodo.punteros[ptre_total]]{
						isla = array_create(0)
						isla_bateria = 0
						pila = ds_stack_create()
						ds_stack_push(pila, nodo)
						agregado[nodo.punteros[ptre_total]] = true
						while not ds_stack_empty(pila){
							nodo = ds_stack_pop(pila)
							if nodo.index = id_bateria
								isla_bateria++
							array_push(isla, nodo)
							array_disorder_remove(temp_red.edificios, nodo, ptre_red)
							if not visitado[nodo.punteros[ptre_total]]{
								visitado[nodo.punteros[ptre_total]] = true
								for(a = array_length(nodo.energia_link) - 1; a >= 0; a--){
									temp_edificio = nodo.energia_link[a]
									if not visitado[temp_edificio.punteros[ptre_total]] and not agregado[temp_edificio.punteros[ptre_total]]{
										ds_stack_push(pila, temp_edificio)
										agregado[temp_edificio.punteros[ptre_total]] = true
									}
								}
							}
						}
						ds_stack_destroy(pila)
						temp_red_2 = def_red()
						temp_red_2.edificios = isla
						if red_bateria > 0
							temp_red_2.bateria = floor(temp_red.bateria * isla_bateria / red_bateria)
						for(a = array_length(isla) - 1; a >= 0; a--){
							temp_edificio = isla[a]
							temp_edificio.punteros[ptre_red] = a
							temp_edificio.red = temp_red_2
							if edificio_energia_consumo[temp_edificio.index] > 0
								temp_red_2.consumo += abs(temp_edificio.energia_consumo)
							else
								temp_red_2.generacion += abs(temp_edificio.energia_consumo)
							if temp_edificio.index = id_bateria
								temp_red_2.bateria_max += 2500
						}
						array_disorder_push(redes, temp_red_2, 0)
					}
				}
				delete(temp_red.edificios)
				array_disorder_remove(redes, temp_red, 0)
			}
			delete(edificio.energia_link)
		}
		//Flujos de cañerias
		if edificio_flujo[index]{
			delete_edificio_flujo(edificio, edificio.flujo)
			if array_length(edificio_flujo_liquido[index]) = 2
				delete_edificio_flujo(edificio, edificio.flujo_2)
		}
		//Retorno de recursos
		if not _cheat and not destruccion and ((_jugador > JUGADOR_IA) or (online and servidor)){
			b = pre_vida / edificio_vida[index]
			for(a = array_length(edificio_precio_id[index]) - 1; a >= 0; a--)
				array_set(jugador_recursos[_jugador], edificio_precio_id[index, a], jugador_recursos[_jugador, edificio_precio_id[index, a]] + floor(b * edificio_precio_num[index, a] / 2))
		}
		//Camiar target de enemigos
		if index != id_nucleo
			for(a = array_length(drones) - 1; a >= 0; a--){
				dron = drones[a]
				if dron.jugador = JUGADOR_IA
					dron_target_nucleo(dron)
			}
		//Explosión Nuclear
		if destruccion and index = id_planta_nuclear and edificio.fuel > 0{
			var xpos = edificio.center_x, ypos = edificio.center_y
			//Daño edificios
			var _edificios = array_create(0, null_edificio)
			array_copy(_edificios, 0, edificios_totales, 0, array_length(edificios_totales))
			for(i = array_length(_edificios) - 1; i >= 0; i--){
				temp_edificio = _edificios[i]
				if temp_edificio.vida <= 0
					continue
				dis = point_distance(xpos, ypos, temp_edificio.center_x, temp_edificio.center_y)
				if dis < PLANTA_NUCLEAR_RANGE
					herir_edificio(3000 / max(1, dis), temp_edificio)
			}
			//Daño drones
			for(i = array_length(drones) - 1; i >= 0; i--){
				dron = drones[i]
				dis = point_distance(xpos, ypos, dron.x, dron.y)
				if dis < PLANTA_NUCLEAR_RANGE
					herir_dron(1000 / max(1, dis), dron)
			}
			nuclear_x = xpos
			nuclear_y = ypos
			nuclear_step = 300
		}
		//Destrucción en cadena
		if destruccion and (edificio.carga[idr_explosivo] > 0 or (edificio_flujo[index] and edificio.flujo.liquido = idl_petroleo and edificio.flujo.almacen > 0))
			array_push(explosion_queue, {
				x : edificio.x,
				y : edificio.y,
				edificio : null_edificio,
				radio : 70,
				dmg : 200 + 30 * edificio.carga[idr_explosivo],
				incendiario : false,
				jugador : -1})
		//Cruce de caminos
		if index = id_cruce
			for(a = 0; a < 3; a++){
				aaa = aa + DESFACE_A[bb & 1, a]
				bbb = bb + DESFACE_B[bb & 1, a]
				if aaa < 0 or bbb < 0 or aaa >= xsize or bbb >= ysize
					continue
				if edificio_bool[# aaa, bbb]{
					temp_edificio = edificio_id[# aaa, bbb]
					calcular_edificios_adyascentes(temp_edificio)
				}
			}
		//Cambiar target de torres
		for(i = array_length(edificio.torres) - 1; i >= 0; i--){
			temp_edificio = edificio.torres[i]
			if temp_edificio.target_edificio = edificio{
				temp_edificio.target_edificio = null_edificio
				if temp_edificio.index = id_mortero
					turret_target(temp_edificio, MORTERO_MIN_RANGE)
				else
					turret_target(temp_edificio)
			}
		}
		//Carga de drones
		if tag_dron_encima[index]{
			for(a = array_length(edificio.inputs_carga) - 1; a >= 0; a--)
				array_remove(edificio.inputs_carga[a].outputs_carga, edificio)
			for(a = array_length(edificio.outputs_carga) - 1; a >= 0; a--)
				array_remove(edificio.outputs_carga[a].inputs_carga, edificio)
			if array_contains(edificios_salida_drones, edificio)
				array_disorder_remove(edificios_salida_drones, edificio, ptre_salida_drones)
		}
		if show_menu and edificio = show_menu_build{
			show_menu = false
			show_menu_build = null_edificio
		}
		if index = id_pantalla
			surface_free(edificio.imagen)
		if edificio.fuego > 0
			array_disorder_remove(edificios_fuego, edificio, ptre_fuego)
		if index = id_nucleo and online and server_pvp and _jugador >= 2 and array_length(edificios_jugador_index[_jugador, id_nucleo]) = 0 and not array_contains(equipos_derrotados, _jugador)
			array_push(equipos_derrotados, _jugador)
		delete(edificio)
	}
}