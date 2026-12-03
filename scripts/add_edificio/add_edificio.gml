function add_edificio(index, dir, a, b, _jugador = jugador, def = false){
	with control{
		if not def and edificio_bool[# a, b]
			exit
		var edificio = {
			index : floor(index),
			dir : floor(dir),
			a : floor(a),
			b : floor(b),
			x : 0,
			y : 0,
			center_x : 0,
			center_y : 0,
			coordenadas : [],
			inputs : [],
			input_index : 0,
			outputs : [],
			output_index : 0,
			proceso : 0,
			start : false,
			carga : [],
			carga_max : [],
			carga_input : [],
			carga_output : [],
			carga_id : 0,
			carga_total : 0,
			fuel : 0,
			select : -1,
			mode : false,
			waiting : false,
			idle : false,
			link : undefined,
			red : undefined,
			energia_link : [],
			flujo : undefined,
			flujo_link : [],
			flujo_2 : undefined,
			flujo_2_link : [],
			vida : 0,
			target : undefined,
			target_edificio : undefined,
			torres : [],
			flujo_consumo : 0,
			flujo_2_consumo : 0,
			flujo_consumo_max : 0,
			energia_consumo : 0,
			energia_consumo_max : 0,
			edificio_index : 0,
			coordenadas_dis : def ? ds_grid_create(xsize, ysize) : ds_grid_create(0, 0),
			vivo : not def,
			emisor : false,
			receptor : false,
			luz : false,
			instruccion : array_create(0, array_create(1, 0)),
			variables : [],
			procesador_link : [],
			eliminar : false,
			agregar : false,
			chunk_x : 0,
			chunk_y : 0,
			target_chunks : array_create(0, [0, 0]),
			//caminos: 0 = [cos(), 1 = sin()], silo_de_misiles: [0 = petroleo, 1 = tiempo_max], farbicas_de_drones: [0 = salida_x, 1 = salida_y]
			array_real : array_create(0, 0),
			xscale : 1,
			yscale : 1,
			//caminos: rotación de carga, bombas: rotor
			draw_rot : 0,
			edificios_cercanos : [],
			edificios_cercanos_heridos : [],
			reparadores_cercanos : [],
			imagen : spr_hexagono,
			sound : null_sound,
			modulo : false,
			punteros : array_create(ptre_MAX, def ? -1 : 0),
			prioridad : 0,
			inputs_carga : [],
			outputs_carga : [],
			outputs_carga_index : 0,
			waiting_dron : false,
			chunk_mina : 0,
			chunk_minb : 0,
			chunk_maxa : 0,
			chunk_maxb : 0,
			jugador : _jugador,
			fuego : 0
		}
		if def
			return edificio
		var temp_complex = abtoxy(a, b), chunk_x = clamp(floor(a / CHUNK_WIDTH), 0, chunk_xsize - 1), chunk_y = clamp(floor(b / CHUNK_HEIGHT), 0, chunk_ysize - 1), len
		x = temp_complex[0]
		y = temp_complex[1]
		edificio.x = x
		edificio.y = y
		edificio.center_x = x
		edificio.center_y = y
		edificio.coordenadas = get_size(a, b, dir, edificio_size[index])
		edificio.carga = array_create(rss_max, 0)
		edificio.carga_max = array_create(rss_max, 0)
		edificio.carga_input = array_create(rss_max, true)
		edificio.carga_output = array_create(rss_max, true)
		edificio.link = null_edificio
		edificio.red = null_red
		edificio.flujo = null_flujo
		edificio.flujo_2 = null_flujo
		edificio.vida = edificio_vida[index]
		edificio.target = null_dron
		edificio.target_edificio = null_edificio
		edificio.flujo_consumo_max = edificio_flujo_consumo[index]
		edificio.energia_consumo_max = edificio_energia_consumo[index]
		edificio.edificio_index = real(edificio_count++)
		edificio.emisor = edificio_emisor[index]
		edificio.receptor = edificio_receptor[index]
		edificio.chunk_x = chunk_x
		edificio.chunk_y = chunk_y
		edificio.prioridad = edificio_prioridad[index]
		if edificio_size[index] = 2.5{
			if dir = 0 or dir = 1
				edificio.center_x += 12
			else if dir = 3 or dir = 4
				edificio.center_x -= 12
			if dir = 0 or dir = 4
				edificio.center_y += TILE_HEIGHT / 4
			else if dir = 1 or dir = 3
				edificio.center_y -= TILE_HEIGHT / 4
			else if dir = 2
				edificio.center_y -= TILE_HEIGHT / 2
			else if dir = 5
				edificio.center_y += TILE_HEIGHT / 2
		}
		else if edificio_size[index] mod 2 = 0{
			if edificio_rotable[index]{
				if dir mod 2 = 0
					edificio.center_x += 8
				else
					edificio.center_x -= 8
				edificio.center_y += TILE_HEIGHT / 2
			}
			else{
				if edificio.dir = 0
					edificio.center_x += 8
				else
					edificio.center_x -= 8
				edificio.center_y += TILE_HEIGHT / 2
				edificio.xscale = -1 + 2 * (dir = 0)
			}
		}
		array_disorder_push(edificios_totales, edificio, ptre_total)
		var center_x = edificio.center_x, center_y = edificio.center_y, dron
		ds_grid_clear(edificio.coordenadas_dis, infinity)
		if _jugador = jugador
			edificios_construidos++
		array_disorder_push(edificios_index[index], edificio, ptre_index)
		array_disorder_push(edificios_jugador_index[_jugador, index], edificio, ptre_jugador_index)
		if _jugador >= 2 and mision_actual >= 0 and mision.objetivo = idm_construir and mision.target_id = index and ++mision_counter[_jugador] >= mision.target_num
			pasar_mision(_jugador)
		temp_complex = [0, 0]
		if index = id_planta_quimica or index = id_fabrica_de_drones or index = id_fabrica_de_drones_grande{
			edificio.carga_max = array_create(rss_max, 0)
			edificio.carga_output = array_create(rss_max, 0)
			if index = id_planta_quimica
				edificio.proceso = -1
		}
		calcular_inputs_outputs(edificio)
		if not edificio_inerte[edificio.index]
			array_disorder_push(edificios_activos[index], edificio, ptre_activo)
		if index = id_procesador{
			array_push(edificio.procesador_link, edificio)
			edificio.variables = array_create(16)
		}
		else if index = id_mensaje
			edificio.variables = array_create(1, "")
		else if index = id_memoria
			edificio.variables = array_create(128)
		array_push(efectos, add_efecto(size_fx[edificio_size[index] - 1], 0, x, y, 3))
		if index = id_nucleo{
			ds_grid_resize(edificio.coordenadas_dis, xsize, ysize)
			nucleos[_jugador] = edificio
		}
		else
			clic_sound = true
		set_camino_dir(edificio)
		//Añadir coordenadas
		var temp_list_size = get_size(a, b, dir, edificio_size[index]), chunk_mina = chunk_x, chunk_minb = chunk_y, chunk_maxa = chunk_x, chunk_maxb = chunk_y
		len = array_length(temp_list_size)
		var c, aa, bb, d, i, j, _chunk_x, _chunk_y, temp_edificio, temp_list
		if edificio_size[index] != 1
			for(c = 0; c < len;){
				aa = clamp(floor(temp_list_size[c++] / CHUNK_WIDTH), 0, chunk_xsize - 1)
				bb = clamp(floor(temp_list_size[c++] / CHUNK_HEIGHT), 0, chunk_ysize - 1)
				chunk_mina = min(chunk_mina, aa)
				chunk_minb = min(chunk_minb, bb)
				chunk_maxa = max(chunk_maxa, aa)
				chunk_maxb = max(chunk_maxb, bb)
			}
		edificio.chunk_mina = chunk_mina
		edificio.chunk_minb = chunk_minb
		edificio.chunk_maxa = chunk_maxa
		edificio.chunk_maxb = chunk_maxb
		for(c = chunk_mina; c <= chunk_maxa; c++)
			for(d = chunk_minb; d <= chunk_maxb; d++){
				if edificio_draw_estatico[index]{
					array_push(chunk_edificios_estatico[# c, d], edificio)
					chunk_edificios_dirty[# c, d] = true
				}
				else
					array_push(chunk_edificios_dinamico[# c, d], edificio)
				array_push(chunk_edificios_draw[# c, d], edificio)
			}
		if index =  id_taladro or index = id_taladro_electrico{
			edificio.select = 0.8
			for(c = 0; c < len;){
				aa = temp_list_size[c++]
				bb = temp_list_size[c++]
				if ore[# aa, bb] >= 0
					edificio.select += 0.05
				if index = id_taladro_electrico and terreno_recurso_bool[terreno[# aa, bb]]
					edificio.select += 0.05
			}
		}
		var temp_list_arround = get_arround(a, b, dir, edificio_size[index])
		ds_grid_set(edificio_draw, a, b, true)
		array_disorder_push(edificios_jugador[_jugador], edificio, ptre_jugador)
		array_disorder_push(chunk_edificios[# chunk_x, chunk_y], edificio, ptre_chunk)
		array_disorder_push(chunk_edificios_jugador[_jugador][# chunk_x, chunk_y], edificio, ptre_chunk_jugador)
		edificios_counter[index]++
		if edificio_armas[index]{
			var dis = edificio_alcance[index], chunk_size_x = CHUNK_WIDTH * 48, chunk_size_y = CHUNK_HEIGHT * 14
			var mini = max(chunk_x - edificio_alcance_chunk_x[index], 0), minj = max(chunk_y - edificio_alcance_chunk_y[index], 0)
			var maxi = min(chunk_x + edificio_alcance_chunk_x[index], chunk_xsize - 1), maxj = min(chunk_y + edificio_alcance_chunk_y[index], chunk_ysize - 1)
			for(i = mini; i <= maxi; i++)
				for(j = minj; j <= maxj; j++){
					_chunk_x = i * chunk_size_x
					_chunk_y = j * chunk_size_y
					if point_distance(center_x, center_y, _chunk_x, _chunk_y) < dis or
						point_distance(center_x, center_y, _chunk_x + chunk_size_x, _chunk_y) < dis or
						point_distance(center_x, center_y, _chunk_x, _chunk_y + chunk_size_y) < dis or
						point_distance(center_x, center_y, _chunk_x + chunk_size_x, _chunk_y + chunk_size_y) < dis
						array_push(edificio.target_chunks, [i, j])
				}
			if index = id_lanzallamas{
				edificio.array_real[4] = 0
				edificio.array_real[5] = 0
			}
		}
		if tag_camino_o_tunel[index]{
			if index = id_cinta_transportadora or index = id_enrutador or index = id_cinta_rapida{
				if (dir mod 3) = 1
					edificio.yscale = power(-1, dir > 1)
				else{
					edificio.xscale = power(-1, ((dir + 1) mod 6) > 1)
					edificio.yscale = power(-1, dir > 2)
				}
			}
			else
				edificio.draw_rot = (dir - 1) * 60
		}
		#region Torres reparadoras
			var alc = edificio_alcance[id_torre_reparadora]
			if index = id_torre_reparadora{
				for(c = array_length(edificios_jugador[_jugador]) - 2; c >= 0; c--){
					temp_edificio = edificios_jugador[_jugador][c]
					if point_distance(temp_edificio.center_x, temp_edificio.center_y, center_x, center_y) < alc{
						array_push(edificio.edificios_cercanos, temp_edificio)
						array_push(temp_edificio.reparadores_cercanos, edificio)
						if temp_edificio.vida < edificio_vida[temp_edificio.index]
							array_push(edificio.edificios_cercanos_heridos, temp_edificio)
					}
				}
			}
			for(c = array_length(edificios_index[id_torre_reparadora]) - 1; c >= 0; c--){
				temp_edificio = edificios_index[id_torre_reparadora][c]
				if temp_edificio != edificio and temp_edificio.jugador = _jugador and point_distance(temp_edificio.center_x, temp_edificio.center_y, center_x, center_y) < alc{
					array_push(temp_edificio.edificios_cercanos, edificio)
					array_push(edificio.reparadores_cercanos, temp_edificio)
				}
			}
		#endregion
		if index = id_nucleo and menu = MENU_JUEGO{
			edificio_pathfind(edificio)
			for(c = array_length(drones) - 1; c >= 0; c--){
				dron = drones[c]
				dron_target_nucleo(dron)
			}
		}
		else if index = id_ensambladora{
			edificio.mode = false
			if (edificio_tecnologia[_jugador, id_modulo] or not tecnologia){
				len = array_length(temp_list_arround)
				for(c = 0; c < len;){
					aa = temp_list_arround[c++]
					bb = temp_list_arround[c++]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
						continue
					if edificio_bool[# aa, bb]{
						temp_edificio = edificio_id[# aa, bb]
						if temp_edificio.index = id_ensambladora and not temp_edificio.mode{
							for(c = 0; c < rss_max; c++)
								if c != idr_electronicos
									temp_edificio.carga[c] = 0
							edificio.mode = true
							temp_edificio.mode = true
							edificio.link = temp_edificio
							temp_edificio.link = edificio
							edificio.carga_total = 0
							temp_edificio.carga_total = temp_edificio.carga[idr_electronicos]
							edificio.carga_max[idr_cobre] = 0
							edificio.carga_input[idr_cobre] = false
							edificio.carga_max[idr_vidrio] = 0
							edificio.carga_input[idr_vidrio] = false
							edificio.carga_max[idr_electronicos] = 10
							edificio.carga_input[idr_electronicos] = true
							edificio.carga_max[idr_plastico] = 10
							edificio.carga_input[idr_plastico] = true
							edificio.carga_max[idr_bateria] = 10
							edificio.carga_input[idr_bateria] = true
							edificio.carga_output[idr_modulos] = true
							edificio.carga_output[idr_electronicos] = false
							temp_edificio.carga_max[idr_cobre] = 0
							temp_edificio.carga_input[idr_cobre] = false
							temp_edificio.carga_max[idr_vidrio] = 0
							temp_edificio.carga_input[idr_vidrio] = false
							temp_edificio.carga_max[idr_electronicos] = 10
							temp_edificio.carga_input[idr_electronicos] = true
							temp_edificio.carga_max[idr_plastico] = 10
							temp_edificio.carga_input[idr_plastico] = true
							temp_edificio.carga_max[idr_bateria] = 10
							temp_edificio.carga_input[idr_bateria] = true
							temp_edificio.carga_output[idr_modulos] = true
							temp_edificio.carga_output[idr_electronicos] = false
							temp_edificio.proceso = 0
							temp_edificio.start = false
							calcular_edificios_adyascentes(temp_edificio)
							break
						}
					}
				}
			}
		}
		len = array_length(temp_list_size)
		var _repair_array = repair_array[_jugador]
		for(c = 0; c < len;){
			aa = temp_list_size[c++]
			bb = temp_list_size[c++]
			edificio_bool[# aa, bb] = true
			edificio_id[# aa, bb] = edificio
			repair_cancel(aa, bb, _repair_array)
			if index = id_nucleo
				edificio.coordenadas_dis[# aa, bb] = 0
		}
		calcular_edificios_adyascentes(edificio)
		//Añadir a la red electrica
		if edificio_energia[index]{
			if index = id_energia_infinita
				edificio.energia_consumo = edificio_energia_consumo[index]
			//Buscar edificios electricos colindantes
			var temp_list_redes = array_create(0, null_red)
			len = array_length(temp_list_arround)
			for(c = 0; c < len;){
				aa = temp_list_arround[c++]
				bb = temp_list_arround[c++]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
					continue
				if edificio_bool[# aa, bb]{
					temp_edificio = edificio_id[# aa, bb]
					if ((edificio_energia[temp_edificio.index] and tag_edificio_generador[index]) or (edificio_energia[index] and tag_edificio_generador[temp_edificio.index])) and temp_edificio.jugador = _jugador{
						array_push(edificio.energia_link, temp_edificio)
						array_push(temp_edificio.energia_link, edificio)
						if not array_contains(temp_list_redes, temp_edificio.red)
							array_push(temp_list_redes, temp_edificio.red)
					}
				}
			}
			//Buscar cables cerca
			temp_list = get_size(a, b, dir, 7)
			len = array_length(temp_list)
			for(c = 0; c < len;){
				aa = temp_list[c++]
				bb = temp_list[c++]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
					continue
				if (aa != a or bb != b) and edificio_bool[# aa, bb]{
					temp_edificio = edificio_id[# aa, bb]
					if ((index = id_cable and edificio_energia[temp_edificio.index]) or temp_edificio.index = id_cable) and point_distance(center_x, center_y, temp_edificio.center_x, temp_edificio.center_y) <= CABLE_RANGE and not array_contains(edificio.energia_link, temp_edificio) and temp_edificio.jugador = _jugador{
						array_push(edificio.energia_link, temp_edificio)
						array_push(temp_edificio.energia_link, edificio)
						if not array_contains(temp_list_redes, temp_edificio.red)
							array_push(temp_list_redes, temp_edificio.red)
					}
				}
			}
			//Buscar otras torres de alta tensión
			if index = id_torre_de_alta_tension{
				for(c = array_length(edificios_index[id_torre_de_alta_tension]) - 1; c >= 0; c--){
					temp_edificio = edificios_index[id_torre_de_alta_tension][c]
					if temp_edificio != edificio and temp_edificio.jugador = _jugador and point_distance(temp_edificio.center_x, temp_edificio.center_y, center_x, center_y) < TORRE_TENSION_RANGE{
						array_push(edificio.energia_link, temp_edificio)
						array_push(temp_edificio.energia_link, edificio)
						if not array_contains(temp_list_redes, temp_edificio.red)
							array_push(temp_list_redes, temp_edificio.red)
					}
				}
			}
			//Añadir red
			var temp_red = def_red()
			//Combinar otras redes si las hay cerca
			if array_length(temp_list_redes) > 0{
				for(c = array_length(temp_list_redes) - 1; c >= 0; c--){
					var temp_red_2 = temp_list_redes[c]
					for(d = array_length(temp_red_2.edificios) - 1; d >= 0; d--){
						temp_edificio = temp_red_2.edificios[d]
						temp_edificio.red = temp_red
						array_disorder_push(temp_red.edificios, temp_edificio, ptre_red)
					}
					temp_red.consumo += temp_red_2.consumo
					temp_red.generacion += temp_red_2.generacion
					temp_red.bateria += temp_red_2.bateria
					temp_red.bateria_max += temp_red_2.bateria_max
					delete(temp_red_2.edificios)
					array_disorder_remove(redes, temp_red_2, 0)
					delete(temp_red_2)
				}
			}
			//Modificar valores de la red resultante
			edificio.red = temp_red
			if edificio_energia_consumo[index] > 0{
				if index = id_cable or index = id_bateria or index = id_taladro_electrico
					change_energia(abs(edificio_energia_consumo[index]), edificio)
			}
			else
				temp_red.generacion += abs(edificio.energia_consumo)
			if index = id_bateria{
				temp_red.bateria_max += 2500
				if _jugador = JUGADOR_IA
					temp_red.bateria += 2500
			}
			else if index = id_panel_solar or index = id_procesador or index = id_planta_de_reciclaje
				change_energia(edificio_energia_consumo[index], edificio)
			array_disorder_push(temp_red.edificios, edificio, ptre_red)
			array_disorder_push(redes, temp_red, 0)
		}
		//Detectar cañerías cercanas
		if edificio_flujo[index]{
			add_edificio_flujo(edificio, "flujo", _jugador)
			if array_length(edificio_flujo_liquido[index]) = 2
				add_edificio_flujo(edificio, "flujo_2", _jugador, 1)
		}
		//Datos específicos
		if index = id_laser
			edificio.mode = true
		if index = id_rifle or index = id_mortero or index = id_onda_de_choque or index = id_antena or index = id_puerto_de_carga
			edificio.select = 0
		if index = id_silo_de_misiles{
			edificio.select = -1
			edificio.mode = false
			edificio.array_real[0] = 1
			edificio.array_real[1] = 1
			edificio.array_real[2] = -1
			edificio.array_real[3] = -1
		}
		if index = id_planta_quimica or index = id_fabrica_de_drones or index = id_fabrica_de_drones_grande or index = id_cinta_grande or index = id_planta_de_reciclaje
			edificio.select = -1
		if index = id_planta_de_enriquecimiento or index = id_fabrica_de_drones or index = id_planta_de_reciclaje
			edificio.proceso = -1
		if index = id_laser
			edificio.fuel = 1
		if index = id_refineria_de_petroleo
			edificio.select = 60
		if index = id_fabrica_de_drones or index = id_cinta_grande or index = id_fabrica_de_drones_grande{
			edificio.array_real[0] = -1
			edificio.array_real[1] = -1
			edificio.array_real[2] = 0
		}
		if index = id_pantalla
			edificio.imagen = surface_create(60, 50)
		return edificio
	}
}