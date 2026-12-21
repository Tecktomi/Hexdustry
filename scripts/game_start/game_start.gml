function game_start(_nucleo = true, mision_cumplida = false){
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
		if mision_cumplida
			oleadas = false
		else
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
		editor_enemigo = false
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
			ia_reservar()
			if array_length(edificios_jugador_index[JUGADOR_IA, id_nucleo]) = 0{
				var _ia_pos = ia_preparar_spawn()
				add_edificio(id_nucleo, 0, _ia_pos[0], _ia_pos[1], JUGADOR_IA)
			}
			ia_start()
			if ia_generar_menas()
				ia_start()
			ia_extender_puentes()
		}
		if _nucleo{
			edificio_count = array_length(edificios_totales)
			for(a = 0; a < edificio_count; a++)
				edificios_totales[a].edificio_index = a
		}
		clear_edit()
		centrar_camara()
	}
}