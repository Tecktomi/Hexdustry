function add_edificio(index, dir, a, b, _jugador = jugador, def = false, _carga = undefined){
	with control{
		var chunk_x = 0, chunk_y = 0, len = 0, center_x = 0, center_y = 0, chunk_mina = 0, chunk_minb = 0, chunk_maxa = 0, chunk_maxb = 0, c = 0, aa = 0, bb = 0
		var d = 0, i = 0, j = 0, _chunk_x = 0, _chunk_y = 0, dis = 0, chunk_size_x = 0, chunk_size_y = 0, mini = 0, minj = 0, maxi = 0, maxj = 0, alc = 0
		var temp_complex = array_create(0, 0), temp_list_size = array_create(0, 0), temp_list = array_create(0, null_edificio)
		var temp_list_arround = array_create(0, 0), _pareja = array_create(0, null_edificio), _entradas = array_create(0, 0), _repair_array = array_create(0, 0)
		var temp_list_redes = array_create(0, null_red), edificio = null_edificio, dron = null_dron, temp_edificio = null_edificio, e = null_edificio
		var temp_red = null_red, temp_red_2 = null_red
		if not def and edificio_bool[# a, b]
			exit
		edificio = {
			index : floor(index),
			dir : floor(dir),
			a : floor(a),
			b : floor(b),
			x : 0,
			y : 0,
			center_x : 0,
			center_y : 0,
			coordenadas : array_create(0, 0),
			inputs : array_create(0, null_edificio),
			input_index : 0,
			outputs : array_create(0, null_edificio),
			output_index : 0,
			proceso : 0,
			start : false,
			carga : array_create(0, 0),
			carga_max : array_create(0, 0),
			carga_input : array_create(0, false),
			carga_output : array_create(0, false),
			carga_id : 0,
			carga_total : 0,
			fuel : 0,
			liquido : -1,
			select : -1,
			mode : false,
			waiting : false,
			idle : false,
			link : undefined,
			red : undefined,
			energia_link : array_create(0, null_edificio),
			flujo : undefined,
			flujo_link : array_create(0, null_edificio),
			flujo_2 : undefined,
			flujo_2_link : array_create(0, null_edificio),
			vida : 0,
			target : undefined,
			target_edificio : undefined,
			torres : array_create(0, null_edificio),
			flujo_consumo : 0,
			flujo_2_consumo : 0,
			flujo_consumo_max : 0,
			energia_consumo : 0,
			energia_consumo_max : 0,
			edificio_index : 0,
			vivo : not def,
			emisor : false,
			receptor : false,
			luz : false,
			instruccion : array_create(0, array_create(1, 0)),
			variables : array_create(0, 0),
			procesador_link : array_create(0, null_edificio),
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
			edificios_cercanos : array_create(0, null_edificio),
			edificios_cercanos_heridos : array_create(0, null_edificio),
			reparadores_cercanos : array_create(0, null_edificio),
			imagen : spr_hexagono,
			sound : null_sound,
			modulo : false,
			punteros : array_create(ptre_MAX, def ? -1 : 0),
			prioridad : 0,
			inputs_carga : array_create(0, null_edificio),
			outputs_carga : array_create(0, null_edificio),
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
		temp_complex = abtoxy(a, b)
		chunk_x = clamp(floor(a / CHUNK_WIDTH), 0, chunk_xsize - 1)
		chunk_y = clamp(floor(b / CHUNK_HEIGHT), 0, chunk_ysize - 1)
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
		temp_complex = edificio_centro(index, edificio.dir, a, b)
		edificio.center_x = temp_complex[0]
		edificio.center_y = temp_complex[1]
		if edificio_size[index] mod 2 = 0 and not edificio_rotable[index]
			edificio.xscale = dir = 0 ? 1 : -1
		if not is_undefined(_carga){
			edificio.carga[_carga.recurso] = 1
			edificio.carga_total = 1
			edificio.carga_id = _carga.recurso
			edificio.proceso = _carga.avance * edificio_proceso[index]
		}
		array_disorder_push(edificios_totales, edificio, ptre_total)
		center_x = edificio.center_x
		center_y = edificio.center_y
		jugador_conteo[# _jugador, CONTEO_EDIFICIOS]++
		array_disorder_push(edificios_index[index], edificio, ptre_index)
		array_disorder_push(edificios_jugador_index[_jugador, index], edificio, ptre_jugador_index)
		if _jugador >= 2 and mision_actual >= 0 and mision.objetivo = idm_construir and mision.target_id = index and ++mision_counter[_jugador] >= mision.target_num
			pasar_mision(_jugador)
		if index = id_planta_quimica or index = id_fabrica_de_drones or index = id_fabrica_de_drones_grande{
			edificio.carga_max = array_create(rss_max, 0)
			edificio.carga_output = array_create(rss_max, 0)
			if index = id_planta_quimica
				edificio.proceso = -1
		}
		#region Líquido que saca la bomba
			if index = id_bomba_hidraulica{
				edificio.select = 0
				len = array_length(edificio.coordenadas)
				for(c = 0; c < len;){
					aa = edificio.coordenadas[c++]
					bb = edificio.coordenadas[c++]
					d = terreno[# aa, bb]
					if d = idt_hielo{
						edificio.liquido = idl_agua
						edificio.mode = true
					}
					else if tag_terreno_liquido[d] >= 0
						edificio.liquido = tag_terreno_liquido[d]
					else
						continue
					edificio.select++
					if tag_agua_profunda[d]
						edificio.select += 0.2
				}
				edificio.receptor = edificio.mode
			}
		#endregion
		calcular_inputs_outputs(edificio)
		if not edificio_inerte[edificio.index]
			array_disorder_push(edificios_activos[index], edificio, ptre_activo)
		edificio.punteros[ptre_cargando] = -1
		camino_despertar(edificio)
		if index = id_procesador{
			array_push(edificio.procesador_link, edificio)
			edificio.variables = array_create(16)
		}
		else if index = id_mensaje
			edificio.variables = array_create(1, "")
		else if index = id_memoria
			edificio.variables = array_create(128)
		array_push(efectos, add_efecto(size_fx[edificio_size[index] - 1], 0, x, y, 3))
		if index = id_nucleo
			nucleos[_jugador] = edificio
		else
			clic_sound = true
		set_camino_dir(edificio)
		//Añadir coordenadas
		temp_list_size = get_size(a, b, dir, edificio_size[index])
		chunk_mina = chunk_x
		chunk_minb = chunk_y
		chunk_maxa = chunk_x
		chunk_maxb = chunk_y
		len = array_length(temp_list_size)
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
		temp_list_arround = get_arround(a, b, dir, edificio_size[index])
		array_disorder_push(edificios_jugador[_jugador], edificio, ptre_jugador)
		array_disorder_push(chunk_edificios[# chunk_x, chunk_y], edificio, ptre_chunk)
		array_disorder_push(chunk_edificios_jugador[_jugador][# chunk_x, chunk_y], edificio, ptre_chunk_jugador)
		if edificio_armas[index]{
			dis = edificio_alcance[index]
			chunk_size_x = CHUNK_WIDTH * 48
			chunk_size_y = CHUNK_HEIGHT * 14
			mini = max(chunk_x - edificio_alcance_chunk_x[index], 0)
			minj = max(chunk_y - edificio_alcance_chunk_y[index], 0)
			maxi = min(chunk_x + edificio_alcance_chunk_x[index], chunk_xsize - 1)
			maxj = min(chunk_y + edificio_alcance_chunk_y[index], chunk_ysize - 1)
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
			if tag_edificio_cinta[index] or index = id_enrutador{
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
			alc = edificio_alcance[id_torre_reparadora]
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
		if index = id_ensambladora{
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
						if temp_edificio.index = id_ensambladora and temp_edificio.jugador = _jugador and not temp_edificio.mode{
							for(c = 0; c < rss_max; c++)
								if c != idr_electronicos
									temp_edificio.carga[c] = 0
							edificio.link = temp_edificio
							temp_edificio.link = edificio
							edificio.carga_total = 0
							temp_edificio.carga_total = temp_edificio.carga[idr_electronicos]
							_pareja = [edificio, temp_edificio]
							_entradas = [idr_electronicos, idr_plastico, idr_bateria]
							for(c = 0; c < 2; c++){
								e = _pareja[c]
								e.mode = true
								e.carga_max[idr_cobre] = 0
								e.carga_input[idr_cobre] = false
								for(d = 0; d < 3; d++){
									e.carga_max[_entradas[d]] = 10
									e.carga_input[_entradas[d]] = true
								}
								e.carga_output[idr_modulos] = true
								e.carga_output[idr_electronicos] = false
							}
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
		_repair_array = repair_array[_jugador]
		for(c = 0; c < len;){
			aa = temp_list_size[c++]
			bb = temp_list_size[c++]
			edificio_bool[# aa, bb] = true
			edificio_id[# aa, bb] = edificio
			repair_cancel(aa, bb, _repair_array)
		}
		campos_edificio(edificio, true)
		if index = id_nucleo and (menu = MENU_JUEGO or menu = MENU_EDITOR_JUEGO)
			for(c = array_length(drones) - 1; c >= 0; c--){
				dron = drones[c]
				if dron.oleada
					dron_target_nucleo(dron)
			}
		calcular_edificios_adyascentes(edificio)
		//Añadir a la red electrica
		if edificio_energia[index]{
			if index = id_energia_infinita
				edificio.energia_consumo = edificio_energia_consumo[index]
			//Buscar conexiones
			temp_list = conexiones_electricas(index, edificio.dir, a, b, _jugador)
			len = array_length(temp_list)
			for(c = 0; c < len; c++){
				temp_edificio = temp_list[c]
				array_push(edificio.energia_link, temp_edificio)
				array_push(temp_edificio.energia_link, edificio)
				if not array_contains(temp_list_redes, temp_edificio.red)
					array_push(temp_list_redes, temp_edificio.red)
			}
			//Añadir red
			temp_red = def_red()
			//Combinar otras redes si las hay cerca
			if array_length(temp_list_redes) > 0{
				for(c = array_length(temp_list_redes) - 1; c >= 0; c--){
					temp_red_2 = temp_list_redes[c]
					for(d = array_length(temp_red_2.edificios) - 1; d >= 0; d--){
						temp_edificio = temp_red_2.edificios[d]
						temp_edificio.red = temp_red
						array_disorder_push(temp_red.edificios, temp_edificio, ptre_red)
					}
					temp_red.consumo += temp_red_2.consumo
					temp_red.generacion += temp_red_2.generacion
					temp_red.cables += temp_red_2.cables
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
			if index = id_cable
				temp_red.cables++
			else if index = id_bateria{
				temp_red.bateria_max += BATERIA_CAPACIDAD
				if _jugador = JUGADOR_IA
					temp_red.bateria += BATERIA_CAPACIDAD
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
			edificio.select = REFINERIA_PLASTICO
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