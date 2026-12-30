function load_game_buffer(buffer){
	with control{
		var _version = buffer_read(buffer, buffer_u32)
		var _xsize = 0, _ysize = 0, _bytes = 0, _pos = 0, a = 0, b = 0, c = 0, d = 0, e = 0, len = 0, _mision_actual = 0, _jugador = 0, i = 0, index = 0, dir = 0
		var len_2 = 0, mask = 0, j = 0, _rss = 0, a1 = 0, b1 = 0, a2 = 0, b2 = 0, hmove = 0, vmove = 0, tipo = 0, radio = 0, _target = 0, _target_build = 0
		var dis = 0, max_dis = 0, dmg = 0, _agua = -1, n = 0, humo = false, rastreador = false, incendiario = false, isreal = false, _lejos = false, _terrenos = array_create(0, 0)
		var _mision_counter = array_create(0, 0), _repair_array = array_create(0, 0), temp_edificios_target = array_create(0, 0)
		var temp_dron_target = array_create(0, 0), temp_array = array_create(0, 0), edificio = null_edificio, flujo = null_flujo, dron = null_dron
		var municion = null_municion, caida = null_caida, l = null_linea, _yacimiento = null_yacimiento
		if _version != FILE_VERSION
			return false
		mapa = buffer_read(buffer, buffer_s8)
		if mapa = -1{
			seed = buffer_read(buffer, buffer_u32)
			biome_seed = buffer_read(buffer, buffer_u8)
			mapa_recursos = buffer_read(buffer, buffer_u16)
			_xsize = real(buffer_read(buffer, buffer_u16))
			_ysize = real(buffer_read(buffer, buffer_u16))
			if _xsize != xsize or _ysize != ysize{
				xsize = _xsize
				ysize = _ysize
				set_grid_size()
			}
			_bytes = real(buffer_read(buffer, buffer_u32))
			_pos = buffer_tell(buffer)
			if mapa_buffer != -1
				buffer_delete(mapa_buffer)
			mapa_buffer = buffer_create(_bytes, buffer_fixed, 1)
			buffer_copy(buffer, _pos, _bytes, mapa_buffer, 0)
			buffer_seek(buffer, buffer_seek_start, _pos + _bytes)
			clear_edificios()
			if not mapa_desempaquetar()
				return false
			bioma = biome_seed
		}
		else if mapa < -1{
			tutorial = -1 - mapa
			load_escenario_buffer(tutorial_nombre[tutorial - 1], false, false)
		}
		else
			load_escenario_buffer($"{DEFAULT_MAPS[mapa]}.txt", false, false)
		sim_seed[0] = real(buffer_read(buffer, buffer_u32))
		game_start(false)
		camx = buffer_read(buffer, buffer_f64)
		camy = buffer_read(buffer, buffer_f64)
		zoom = buffer_read(buffer, buffer_f64)
		timer = buffer_read(buffer, buffer_u32)
		oleadas_timer = buffer_read(buffer, buffer_u32)
		oleadas_tiempo = buffer_read(buffer, buffer_u32)
		oleadas_tiempo_primera = buffer_read(buffer, buffer_u32)
		oleada_count = buffer_read(buffer, buffer_u16)
		tecnologia = buffer_read(buffer, buffer_bool)
		tecnologia_precio_multiplicador = buffer_read(buffer, buffer_f64)
		multiplicador_vida_enemigos = buffer_read(buffer, buffer_f64)
		dificultad = buffer_read(buffer, buffer_s8)
		ia_dificultad = ia_dificultades[buffer_read(buffer, buffer_u8)]
		ia_personalidad = ia_personalidades[buffer_read(buffer, buffer_u8)]
		permitir_nuclear = buffer_read(buffer, buffer_bool)
		ia_aplicar_ventaja()
		modo_misiones = buffer_read(buffer, buffer_bool)
		misiones_pasadas = real(buffer_read(buffer, buffer_u16))
		clima = buffer_read(buffer, buffer_u8)
		clima_change = buffer_read(buffer, buffer_u64)
		energia_solar = buffer_read(buffer, buffer_f64)
		clima_vision = (bioma = 1) ? 1 - 0.5 * clima : 1
		oleadas = bool(buffer_read(buffer, buffer_bool))
		game_mode = real(buffer_read(buffer, buffer_u8))
		EQUIPO_LIMIT = real(buffer_read(buffer, buffer_u8))
		if buffer_read(buffer, buffer_bool){
			ia_despeje_a = real(buffer_read(buffer, buffer_u16))
			ia_despeje_b = real(buffer_read(buffer, buffer_u16))
			ia_despejar_spawn()
			despejar_nucleo(ia_despeje_a, ia_despeje_b, true)
			ia_spawn_preparado = true
		}
		ia_pozo_a = real(buffer_read(buffer, buffer_s16))
		ia_pozo_b = real(buffer_read(buffer, buffer_s16))
		if ia_pozo_a >= 0
			ia_crear_pozo(ia_pozo_a, ia_pozo_b)
		#region Menas
			for(a = 0; a < xsize; a++)
				for(b = 0; b < ysize; b++){
					ore[# a, b] = real(buffer_read(buffer, buffer_s8))
					ore_amount[# a, b] = (ore[# a, b] >= 0) ? real(buffer_read(buffer, buffer_u16)) : 0
				}
			len = real(buffer_read(buffer, buffer_u16))
			for(a = 0; a < len; a++){
				c = real(buffer_read(buffer, buffer_u16))
				_terrenos = array_create(c, 0)
				for(b = 0; b < c; b++)
					_terrenos[b] = real(buffer_read(buffer, buffer_u16))
				if a < array_length(betas)
					betas[a].terrenos = _terrenos
			}
		#endregion
		#region Misiones
			load_mision(buffer)
			mision_camara_step = buffer_read(buffer, buffer_u8)
			mision_camera_x_start = buffer_read(buffer, buffer_f64)
			mision_camera_y_start = buffer_read(buffer, buffer_f64)
			mision_texto_victoria = buffer_read(buffer, buffer_string)
			_mision_actual = buffer_read(buffer, buffer_s8)
			_mision_counter = array_create(EQUIPOS, 0)
			for(a = 0; a < EQUIPOS; a++)
				_mision_counter[a] = real(buffer_read(buffer, buffer_u32))
			mision_current_tiempo = buffer_read(buffer, buffer_s32)
			mision_choosing_coord = buffer_read(buffer, buffer_bool)
			mision_actual = -1
		#endregion
		for(a = 0; a < rss_max; a++)
			for(b = 0; b < EQUIPOS; b++)
				array_set(jugador_recursos[b], a, real(buffer_read(buffer, buffer_u32)))
		image_index = buffer_read(buffer, buffer_u32)
		for(b = 0; b < EQUIPOS; b++){
			_repair_array = repair_array[b]
			array_resize(_repair_array, 0)
			len = real(buffer_read(buffer, buffer_u32))
			repeat(len){
				array_push(_repair_array, real(buffer_read(buffer, buffer_u16)))
				array_push(_repair_array, real(buffer_read(buffer, buffer_u16)))
				array_push(_repair_array, real(buffer_read(buffer, buffer_u8)))
				array_push(_repair_array, real(buffer_read(buffer, buffer_u8)))
				array_push(_repair_array, real(buffer_read(buffer, buffer_bool)))
				array_push(_repair_array, real(buffer_read(buffer, buffer_f64)))
				array_push(_repair_array, real(buffer_read(buffer, buffer_s8)))
			}
		}
		for(a = 0; a < EQUIPOS; a++)
			cargar_bits(buffer, edificio_tecnologia[a], edificio_tecnologia_desbloqueable[a])
		//Construir edificios
		CARGANDO = true
		len = real(buffer_read(buffer, buffer_u16))
		temp_edificios_target = array_create(len, U16_1)
		for(i = 0; i < len; i++){
			index = real(buffer_read(buffer, buffer_u8))
			dir = real(buffer_read(buffer, buffer_u8))
			a = real(buffer_read(buffer, buffer_u16))
			b = real(buffer_read(buffer, buffer_u16))
			_jugador = real(buffer_read(buffer, buffer_u8))
			if tag_edificio_tuberia[index]{
				liquido_choose_array = array_create(2, real(buffer_read(buffer, buffer_s8)))
				liquido_choose = 0
			}
			if index = id_nucleo
				edificio = add_edificio(index, dir, a, b, _jugador)
			else
				edificio = construir(index, dir, a, b,, true, _jugador)
			if index = id_procesador
				load_procesador(buffer, edificio)
		}
		campos_recalcular()
		//Cargar estado
		for(a = 0; a < len; a++)
			temp_edificios_target[a] = load_edificio(buffer, edificios_totales[a])
		CARGANDO = false
		//Identidad de edificios
		for(a = 0; a < len; a++)
			edificios_totales[a].edificio_index = real(buffer_read(buffer, buffer_u32))
		edificio_count = real(buffer_read(buffer, buffer_u32))
		tip_inicio = edificio_count
		len_2 = array_length(orden_punteros)
		for(a = 0; a < len; a++){
			edificio = edificios_totales[a]
			for(b = 0; b < len_2; b++)
				edificio.punteros[orden_punteros[b]] = real(buffer_read(buffer, buffer_s32))
			c = real(buffer_read(buffer, buffer_u8))
			edificio.inputs = array_create(0, null_edificio)
			repeat(c)
				array_push(edificio.inputs, edificios_totales[real(buffer_read(buffer, buffer_u16))])
			c = real(buffer_read(buffer, buffer_u8))
			edificio.outputs = array_create(0, null_edificio)
			repeat(c)
				array_push(edificio.outputs, edificios_totales[real(buffer_read(buffer, buffer_u16))])
		}
		ordenar_edificios()
		mision_actual = _mision_actual
		mision_counter = _mision_counter
		if mision_actual >= 0 and mision_actual < array_length(misiones)
			mision = misiones[mision_actual]
		//Redes
		len = real(buffer_read(buffer, buffer_u16))
		for(a = 0; a < len; a++){
			b = real(buffer_read(buffer, buffer_u16))
			c = real(buffer_read(buffer, buffer_f64))
			if b < 65535
				edificios_totales[b].red.bateria = c
		}
		//Flujos
		len = real(buffer_read(buffer, buffer_u16))
		for(a = 0; a < len; a++){
			e = real(buffer_read(buffer, buffer_u8))
			b = real(buffer_read(buffer, buffer_u16))
			c = real(buffer_read(buffer, buffer_f64))
			d = real(buffer_read(buffer, buffer_u8))
			if b < 65535{
				flujo = (e = 0 ? edificios_totales[b].flujo : edificios_totales[b].flujo_2)
				flujo.almacen = c
				flujo.liquido = (d = 255) ? -1 : d
			}
		}
		medir_eficiencias()
		//Drones
		len = real(buffer_read(buffer, buffer_u16))
		temp_dron_target = array_create(len, U16_1)
		for(i = 0; i < len; i++){
			a = real(buffer_read(buffer, buffer_u16))
			b = real(buffer_read(buffer, buffer_u16))
			index = real(buffer_read(buffer, buffer_u8))
			_jugador = real(buffer_read(buffer, buffer_u8))
			dron = add_dron(a, b, index, _jugador)
		}
		//Dron - estados
		for(i = 0; i < len; i++){
			dron = drones[i]
			dron.dron_counter = real(buffer_read(buffer, buffer_u32))
			mask = buffer_read(buffer, buffer_u64)
			c = 0
			dron.vida_max = dron_vida_max[dron.index]
			dron.target = null_edificio
			dron.modo = DRON_IDLE
			dron.x = real(buffer_read(buffer, buffer_f64))
			dron.y = real(buffer_read(buffer, buffer_f64))
			dron.mov_x = real(buffer_read(buffer, buffer_f64))
			dron.mov_y = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.vida_max = real(buffer_read(buffer, buffer_f64))
			dron.vida = dron.vida_max
			if mask & (1 << c++) dron.vida = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.target = edificios_totales[real(buffer_read(buffer, buffer_u16))]
			if mask & (1 << c++){
				a = real(buffer_read(buffer, buffer_u16))
				dron.temp_target = (a = U16_1) ? null_edificio : edificios_totales[a]
			}
			if mask & (1 << c++) temp_dron_target[i] = real(buffer_read(buffer, buffer_u16))
			for(j = 0; j < rss_max; j++)
				if mask & (1 << c++){
					dron.carga[j] = real(buffer_read(buffer, buffer_f64))
					dron.carga_total += dron.carga[j]
				}
			if mask & (1 << c++) dron.modo = real(buffer_read(buffer, buffer_u8))
			if mask & (1 << c++) dron.dir = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.dir_move = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.step = real(buffer_read(buffer, buffer_s16))
			for(j = 0; j < efectos_max; j++)
				if mask & (1 << c++) dron.efecto[j] = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.move_xmove = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.move_ymove = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.move_dis = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.move_x = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.move_y = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.move_a = real(buffer_read(buffer, buffer_u16))
			if mask & (1 << c++) dron.move_b = real(buffer_read(buffer, buffer_u16))
			if mask & (1 << c++) dron.oleada = real(buffer_read(buffer, buffer_u8))
			if mask & (1 << c++) dron.change_pos = true
			if mask & (1 << c++) dron.move_dir = real(buffer_read(buffer, buffer_u8))
			if mask & (1 << c++){
				_rss = real(buffer_read(buffer, buffer_u8))
				a1 = real(buffer_read(buffer, buffer_u16))
				b1 = real(buffer_read(buffer, buffer_u16))
				a2 = real(buffer_read(buffer, buffer_u16))
				b2 = real(buffer_read(buffer, buffer_u16))
				dron.instruccion = [_rss, a1, b1, a2, b2]
			}
		}
		dron_counter = buffer_read(buffer, buffer_u32)
		//Referencias cruzadas dron-dron
		for(i = 0; i < len; i++)
			if temp_dron_target[i] != U16_1
				drones[i].target_dron = drones[temp_dron_target[i]]
		//Referencias cruzadas edificio-dron
		len = array_length(temp_edificios_target)
		for(a = 0; a < len; a++)
			if temp_edificios_target[a] != U16_1{
				edificio = edificios_totales[a]
				dron = drones[temp_edificios_target[a]]
				array_disorder_push(dron.torres, edificio, ptre_torre_dron)
				edificio.target = dron
			}
		len = array_length(edificios_totales)
		for(a = 0; a < len; a++){
			edificio = edificios_totales[a]
			if edificio.target_edificio != null_edificio
				array_disorder_push(edificio.target_edificio.torres, edificio, ptre_torre_edificio)
		}
		//Municiones
		len = real(buffer_read(buffer, buffer_u16))
		repeat(len){
			a = buffer_read(buffer, buffer_f64)
			b = buffer_read(buffer, buffer_f64)
			hmove = real(buffer_read(buffer, buffer_f64))
			vmove = real(buffer_read(buffer, buffer_f64))
			mask = real(buffer_read(buffer, buffer_u8))
			c = 0
			tipo = municion_tipo_normal
			radio = 2500
			humo = false
			rastreador = false
			incendiario = false
			_target = U16_1
			_target_build = U16_1
			_jugador = 2
			if mask & (1 << c++) tipo = real(buffer_read(buffer, buffer_u8))
			dis = real(buffer_read(buffer, buffer_f64))
			max_dis = real(buffer_read(buffer, buffer_f64))
			dmg = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) radio = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) humo = true
			if mask & (1 << c++) rastreador = true
			if mask & (1 << c++) _jugador = real(buffer_read(buffer, buffer_u8))
			if mask & (1 << c++) _target = buffer_read(buffer, buffer_u16)
			if mask & (1 << c++) _target_build = buffer_read(buffer, buffer_u16)
			if mask & (1 << c++) incendiario = true
			municion = add_municion(a, b, hmove, vmove, tipo, dis, dmg, radio,,, humo, rastreador, _jugador, incendiario)
			municion.x = a
			municion.y = b
			municion.dis_max = max_dis
			municion.origen_x = a
			municion.origen_y = b
			array_push(municiones, municion)
			if _target != U16_1
				municion.target = drones[_target]
			if _target_build != U16_1
				municion.target_build = edificios_totales[_target_build]
		}
		repeat(real(buffer_read(buffer, buffer_u16))){
			caida = {x : 0, y : 0, vel : 0, rumbo : 0, dir : 0, giro : 0, index : 0, jugador : 0, time : 0}
			caida.x = real(buffer_read(buffer, buffer_f64))
			caida.y = real(buffer_read(buffer, buffer_f64))
			caida.vel = real(buffer_read(buffer, buffer_f64))
			caida.rumbo = real(buffer_read(buffer, buffer_f64))
			caida.dir = real(buffer_read(buffer, buffer_f64))
			caida.giro = real(buffer_read(buffer, buffer_s8))
			caida.index = real(buffer_read(buffer, buffer_u8))
			caida.jugador = real(buffer_read(buffer, buffer_u8))
			caida.time = real(buffer_read(buffer, buffer_u8))
			array_push(caidas, caida)
		}
		//Frecuencias
		b = buffer_read(buffer, buffer_u8)
		for(a = 0; a < b; a++){
			c = buffer_read(buffer, buffer_u8)
			isreal = buffer_read(buffer, buffer_bool)
			if isreal
				frecuencias[c] = real(buffer_read(buffer, buffer_f64))
			else
				frecuencias[c] = string(buffer_read(buffer, buffer_string))
		}
		#region Conteo de cada equipo
			for(a = 0; a < EQUIPOS; a++){
				for(b = 0; b < CONTEO_MAX; b++)
					jugador_conteo[# a, b] = real(buffer_read(buffer, buffer_f64))
				for(b = 0; b < rss_max; b++)
					jugador_producido[# a, b] = real(buffer_read(buffer, buffer_f64))
			}
		#endregion
		#region IA
			IA = bool(buffer_read(buffer, buffer_bool))
			if IA{
				ia_segunda = buffer_read(buffer, buffer_u8)
				ia_build_pos = real(buffer_read(buffer, buffer_u16))
				ia_queue = array_create(real(buffer_read(buffer, buffer_u8)), 0)
				len = array_length(ia_queue)
				for(a = 0; a < len; a++){
					b = real(buffer_read(buffer, buffer_u8))
					ia_queue[a] = [b, real(buffer_read(buffer, buffer_u8))]
				}
				ia_orden_activa = bool(buffer_read(buffer, buffer_bool))
				ia_orden_tiempo = real(buffer_read(buffer, buffer_s32))
				ia_ultimo_ataque = real(buffer_read(buffer, buffer_s32))
				ia_ataque_visto = real(buffer_read(buffer, buffer_s32))
				ia_ataques = real(buffer_read(buffer, buffer_u16))
				ia_nivel = real(buffer_read(buffer, buffer_u8))
				for(a = 0; a < rss_max; a++){
					ia_ritmo[a] = real(buffer_read(buffer, buffer_f64))
					ia_ingreso[a] = real(buffer_read(buffer, buffer_u32))
					ia_stock[a] = real(buffer_read(buffer, buffer_u32))
				}
				len = array_length(ia_orden_espera)
				for(a = 0; a < len; a++){
					ia_orden_espera[a] = real(buffer_read(buffer, buffer_u32))
					ia_orden_fallos[a] = real(buffer_read(buffer, buffer_u8))
				}
				ia_build_rss = real(buffer_read(buffer, buffer_s16))
				ia_temporizador = real(buffer_read(buffer, buffer_u16))
				ia_mejorar_camino = array_create(real(buffer_read(buffer, buffer_u16)), 0)
				len = array_length(ia_mejorar_camino)
				for(a = 0; a < len; a++)
					ia_mejorar_camino[a] = real(buffer_read(buffer, buffer_u16))
				len = real(buffer_read(buffer, buffer_u16))
				ia_build_queue = array_create(len, 0)
				for(a = 0; a < len; a++){
					len_2 = real(buffer_read(buffer, buffer_u8))
					temp_array = array_create(len_2, 0)
					for(b = 0; b < len_2; b++)
						temp_array[b] = real(buffer_read(buffer, buffer_s32))
					ia_build_queue[a] = temp_array
				}
				len = real(buffer_read(buffer, buffer_u16))
				ia_chunk_construidos_array = array_create(len, 0)
				for(a = 0; a < len; a++){
					b = real(buffer_read(buffer, buffer_u16))
					c = real(buffer_read(buffer, buffer_u16))
					ia_chunk_construidos_array[a] = [b, c]
				}
				for(a = 0; a < chunk_xsize; a++)
					for(b = 0; b < chunk_ysize; b++)
						ia_chunk_construidos[# a, b] = bool(buffer_read(buffer, buffer_bool))
				for(a = 0; a < xsize; a++)
					for(b = 0; b < ysize; b++){
						ia_grid_camino[# a, b] = real(buffer_read(buffer, buffer_u32))
						c = real(buffer_read(buffer, buffer_u16))
						ia_grid_real[# a, b] = (c = U16_1) ? infinity : c
					}
				for(a = 0; a < ore_max; a++){
					array_resize(ia_ores[a], 0)
					len = real(buffer_read(buffer, buffer_u16))
					for(b = 0; b < len; b++){
						c = real(buffer_read(buffer, buffer_u16))
						array_push(ia_ores[a], [c, real(buffer_read(buffer, buffer_u16))])
					}
				}
				ia_fallos_version = ia_red_version
				ia_fallos = array_create(real(buffer_read(buffer, buffer_u16)), 0)
				len = array_length(ia_fallos)
				for(a = 0; a < len; a++)
					ia_fallos[a] = real(buffer_read(buffer, buffer_u16))
				ia_pegado_fallo = bool(buffer_read(buffer, buffer_bool)) ? ia_red_version : -1
				ia_meta_orden = real(buffer_read(buffer, buffer_s16))
				for(a = 0; a < rss_max; a++)
					ia_meta_precio[a] = real(buffer_read(buffer, buffer_u32))
				ia_fallos_horno = array_create(real(buffer_read(buffer, buffer_u16)), 0)
				len = array_length(ia_fallos_horno)
				for(a = 0; a < len; a++)
					ia_fallos_horno[a] = real(buffer_read(buffer, buffer_u16))
				#region Pasos de puente
					_agua = usable_grid_real
					ia_borrar_pasos()
					for(b = 0; b < ysize and not _lejos; b++)
						for(a = 0; a < xsize and not _lejos; a++)
							_lejos = (ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA and not is_infinity(ia_grid_real[# a, b]))
					if _lejos{
						ia_indexar_pasos(_agua)
						ia_indexar_islas()
					}
				#endregion
				array_resize(ia_tiles_nucleo, 0)
				len = real(buffer_read(buffer, buffer_u16))
				for(a = 0; a < len; a++)
					array_push(ia_tiles_nucleo, real(buffer_read(buffer, buffer_u16)))
				ds_grid_clear(ia_reservado, false)
				len = real(buffer_read(buffer, buffer_u32))
				for(a = 0; a < len; a++){
					b = real(buffer_read(buffer, buffer_u16))
					ia_reservado[# b, real(buffer_read(buffer, buffer_u16))] = true
				}
				#region Sitios para taladros
					len = real(buffer_read(buffer, buffer_u16))
					ia_sitios_uranio = array_create(len, 0)
					for(a = 0; a < len; a++)
						ia_sitios_uranio[a] = real(buffer_read(buffer, buffer_u16))
					ds_grid_clear(ia_grid_sitio, 0)
					repeat(real(buffer_read(buffer, buffer_u16))){
						a = real(buffer_read(buffer, buffer_u16))
						b = real(buffer_read(buffer, buffer_u16))
						ia_grid_sitio[# a, b] = real(buffer_read(buffer, buffer_u16))
					}
				#endregion
				#region Líneas de taladros
					ia_yacimientos = array_create(buffer_read(buffer, buffer_u16), undefined)
					len = array_length(ia_yacimientos)
					for(i = 0; i < len; i++){
						_yacimiento = ia_crear_yacimiento(real(buffer_read(buffer, buffer_u8)), array_create(0, 0))
						_yacimiento.trazado = bool(buffer_read(buffer, buffer_bool))
						_yacimiento.valor = real(buffer_read(buffer, buffer_f64))
						_yacimiento.dis = real(buffer_read(buffer, buffer_u16))
						_yacimiento.celdas = array_create(buffer_read(buffer, buffer_u32), 0)
						len_2 = array_length(_yacimiento.celdas)
						for(j = 0; j < len_2; j++)
							_yacimiento.celdas[j] = real(buffer_read(buffer, buffer_u16))
						ia_yacimientos[i] = _yacimiento
					}
					ia_lineas = array_create(buffer_read(buffer, buffer_u16), undefined)
					len = array_length(ia_lineas)
					for(i = 0; i < len; i++){
						n = buffer_read(buffer, buffer_s16)
						l = ia_crear_linea(n < 0 ? undefined : ia_yacimientos[n], real(buffer_read(buffer, buffer_u8)), array_create(0, array_create(0, 0)), 0, 0, 0, 0, 0, 0)
						l.limite = real(buffer_read(buffer, buffer_u8))
						l.pedidos = real(buffer_read(buffer, buffer_u8))
						l.intentos = real(buffer_read(buffer, buffer_u8))
						l.abierta = bool(buffer_read(buffer, buffer_bool))
						l.espera = real(buffer_read(buffer, buffer_s32))
						l.tronco = real(buffer_read(buffer, buffer_u16))
						l.pos = real(buffer_read(buffer, buffer_u16))
						l.hasta = real(buffer_read(buffer, buffer_u16))
						l.sa = real(buffer_read(buffer, buffer_u16))
						l.sb = real(buffer_read(buffer, buffer_u16))
						l.fa = real(buffer_read(buffer, buffer_u16))
						l.fb = real(buffer_read(buffer, buffer_u16))
						l.activos = array_create(buffer_read(buffer, buffer_u8), undefined)
						len_2 = array_length(l.activos)
						for(j = 0; j < len_2; j++){
							a = real(buffer_read(buffer, buffer_u16))
							l.activos[j] = [a, real(buffer_read(buffer, buffer_u16))]
						}
						l.cola = array_create(buffer_read(buffer, buffer_u16), undefined)
						len_2 = array_length(l.cola)
						for(j = 0; j < len_2; j++){
							a = real(buffer_read(buffer, buffer_u8))
							b = real(buffer_read(buffer, buffer_u8))
							c = real(buffer_read(buffer, buffer_u16))
							l.cola[j] = [a, b, c, real(buffer_read(buffer, buffer_u16))]
						}
						ia_lineas[i] = l
					}
					n = buffer_read(buffer, buffer_s16)
					ia_linea_activa = (n < 0) ? undefined : ia_lineas[n]
				#endregion
				#region Rutas de Mulas
					len = real(buffer_read(buffer, buffer_u16))
					ia_rutas_mula = array_create(len, 0)
					for(i = 0; i < len; i++){
						temp_array = array_create(7, 0)
						for(j = 0; j < 7; j++)
							temp_array[j] = real(buffer_read(buffer, buffer_s16))
						ia_rutas_mula[i] = temp_array
					}
					ia_sin_toma = array_create(dron_max, -1)
					for(i = 0; i < dron_max; i++)
						ia_sin_toma[i] = real(buffer_read(buffer, buffer_s8))
				#endregion
				ia_medir_agua()
				ia_sincronizar()
			}
		#endregion
		audio_stop_sound(snd_rain)
		audio_stop_sound(snd_wind)
		clima_volumen = 0
		return true
	}
}
