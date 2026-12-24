function load_game_buffer(buffer){
	with control{
		var _version = buffer_read(buffer, buffer_u32)
		if _version != FILE_VERSION
			return false
		mapa = buffer_read(buffer, buffer_s8)
		if mapa = -1{
			seed = buffer_read(buffer, buffer_u32)
			biome_seed = buffer_read(buffer, buffer_u8)
			mapa_recursos = buffer_read(buffer, buffer_u16)
			var _xsize = real(buffer_read(buffer, buffer_u16))
			var _ysize = real(buffer_read(buffer, buffer_u16))
			if _xsize != xsize or _ysize != ysize{
				xsize = _xsize
				ysize = _ysize
				set_grid_size()
			}
			var _bytes = real(buffer_read(buffer, buffer_u32)), _pos = buffer_tell(buffer)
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
		modo_misiones = buffer_read(buffer, buffer_bool)
		clima = buffer_read(buffer, buffer_u8)
		clima_change = buffer_read(buffer, buffer_u64)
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
		var a, b, c, d, e, len
		#region Menas
			for(a = 0; a < xsize; a++)
				for(b = 0; b < ysize; b++){
					ore[# a, b] = real(buffer_read(buffer, buffer_s8))
					ore_amount[# a, b] = (ore[# a, b] >= 0) ? real(buffer_read(buffer, buffer_u16)) : 0
				}
			len = real(buffer_read(buffer, buffer_u16))
			for(a = 0; a < len; a++){
				c = real(buffer_read(buffer, buffer_u16))
				var _terrenos = array_create(c, 0)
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
			var _mision_actual = buffer_read(buffer, buffer_s8), _mision_counter = array_create(EQUIPOS, 0)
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
		var _jugador, _repair_array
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
		for(b = 0; b < EQUIPOS; b++){
			var mask_tecnologia = buffer_read(buffer, buffer_u64)
			var mask_tecnologia_desbloqueable = buffer_read(buffer, buffer_u64)
			for(a = 0; a < 64; a++){
				array_set(edificio_tecnologia[b], a, (mask_tecnologia & (1 << a)) != 0)
				array_set(edificio_tecnologia_desbloqueable[b], a, (mask_tecnologia_desbloqueable & (1 << a)) != 0)
			}
			mask_tecnologia = buffer_read(buffer, buffer_u64)
			mask_tecnologia_desbloqueable = buffer_read(buffer, buffer_u64)
			for(a = 64; a < edificio_max; a++){
				array_set(edificio_tecnologia[b], a, (mask_tecnologia & (1 << a - 64)) != 0)
				array_set(edificio_tecnologia_desbloqueable[b], a, (mask_tecnologia_desbloqueable & (1 << a - 64)) != 0)
			}
		}
		//Construir edificios
		CARGANDO = true
		len = real(buffer_read(buffer, buffer_u16))
		var temp_edificios_target = array_create(len, U16_1), edificio
		for(var i = 0; i < len; i++){
			var index = real(buffer_read(buffer, buffer_u8))
			var dir = real(buffer_read(buffer, buffer_u8))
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
		CARGANDO = false
		campos_recalcular()
		//Cargar estado
		for(a = 0; a < len; a++)
			temp_edificios_target[a] = load_edificio(buffer, edificios_totales[a])
		//Identidad de edificios
		for(a = 0; a < len; a++)
			edificios_totales[a].edificio_index = real(buffer_read(buffer, buffer_u32))
		edificio_count = real(buffer_read(buffer, buffer_u32))
		for(a = 0; a < len; a++){
			edificio = edificios_totales[a]
			for(b = 0; b < array_length(orden_punteros); b++)
				edificio.punteros[orden_punteros[b]] = real(buffer_read(buffer, buffer_s32))
			c = real(buffer_read(buffer, buffer_u8))
			edificio.inputs = []
			repeat(c){
				e = edificios_totales[real(buffer_read(buffer, buffer_u16))]
				if not array_contains(edificio.inputs, e)
					array_push(edificio.inputs, e)
			}
			c = real(buffer_read(buffer, buffer_u8))
			edificio.outputs = []
			repeat(c){
				e = edificios_totales[real(buffer_read(buffer, buffer_u16))]
				if not array_contains(edificio.outputs, e)
					array_push(edificio.outputs, e)
			}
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
				var flujo = (e = 0 ? edificios_totales[b].flujo : edificios_totales[b].flujo_2)
				flujo.almacen = c
				flujo.liquido = (d = 255) ? -1 : d
			}
		}
		//Drones
		len = real(buffer_read(buffer, buffer_u16))
		var temp_dron_target = array_create(len, U16_1)
		for(var i = 0; i < len; i++){
			a = real(buffer_read(buffer, buffer_u16))
			b = real(buffer_read(buffer, buffer_u16))
			var index = real(buffer_read(buffer, buffer_u8))
			_jugador = real(buffer_read(buffer, buffer_u8))
			var dron = add_dron(a, b, index, _jugador)
		}
		//Dron - estados
		for(var i = 0; i < len; i++){
			var dron = drones[i]
			dron.dron_counter = real(buffer_read(buffer, buffer_u32))
			var mask = real(buffer_read(buffer, buffer_u64))
			c = 0
			dron.vida_max = dron_vida_max[dron.index]
			dron.target = null_edificio
			dron.modo = DRON_IDLE
			dron.x = real(buffer_read(buffer, buffer_f64))
			dron.y = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.vida_max = real(buffer_read(buffer, buffer_f64))
			dron.vida = dron.vida_max
			if mask & (1 << c++) dron.vida = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.target = edificios_totales[real(buffer_read(buffer, buffer_u16))]
			if mask & (1 << c++){
				a = real(buffer_read(buffer, buffer_u16))
				dron.temp_target = (a = U16_1) ? null_edificio : edificios_totales[a]
			}
			if mask & (1 << c++) temp_dron_target[i] = real(buffer_read(buffer, buffer_u16))
			for(var j = 0; j < rss_max; j++)
				if mask & (1 << c++){
					dron.carga[j] = real(buffer_read(buffer, buffer_f64))
					dron.carga_total += dron.carga[j]
				}
			if mask & (1 << c++) dron.modo = real(buffer_read(buffer, buffer_u8))
			if mask & (1 << c++) dron.dir = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.dir_move = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) dron.step = real(buffer_read(buffer, buffer_s16))
			for(var j = 0; j < efectos_max; j++)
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
				var _rss = real(buffer_read(buffer, buffer_u8))
				var a1 = real(buffer_read(buffer, buffer_u16))
				var b1 = real(buffer_read(buffer, buffer_u16))
				var a2 = real(buffer_read(buffer, buffer_u16))
				var b2 = real(buffer_read(buffer, buffer_u16))
				dron.instruccion = [_rss, a1, b1, a2, b2]
			}
		}
		dron_counter = buffer_read(buffer, buffer_u32)
		//Referencias cruzadas dron-dron
		for(var i = 0; i < len; i++)
			if temp_dron_target[i] != U16_1
				drones[i].target_dron = drones[temp_dron_target[i]]
		//Referencias cruzadas edificio-dron
		len = array_length(temp_edificios_target)
		for(a = 0; a < len; a++)
			if temp_edificios_target[a] != U16_1{
				edificio = edificios_totales[a]
				var dron = drones[temp_edificios_target[a]]
				array_disorder_push(dron.torres, edificio, ptre_torre_dron)
				edificio.target = dron
			}
		for(a = 0; a < array_length(edificios_totales); a++){
			edificio = edificios_totales[a]
			if edificio.target_edificio != null_edificio
				array_disorder_push(edificio.target_edificio.torres, edificio, ptre_torre_edificio)
		}
		//Municiones
		len = real(buffer_read(buffer, buffer_u16))
		repeat(len){
			a = buffer_read(buffer, buffer_f64)
			b = buffer_read(buffer, buffer_f64)
			var hmove = real(buffer_read(buffer, buffer_f64))
			var vmove = real(buffer_read(buffer, buffer_f64))
			var mask = real(buffer_read(buffer, buffer_u8))
			c = 0
			var tipo = municion_tipo_normal, radio = 2500, humo = false, rastreador = false, _target = U16_1, _target_build = U16_1
			_jugador = 2
			if mask & (1 << c++) tipo = real(buffer_read(buffer, buffer_u8))
			var dis = real(buffer_read(buffer, buffer_f64))
			var dmg = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) radio = real(buffer_read(buffer, buffer_f64))
			if mask & (1 << c++) humo = true
			if mask & (1 << c++) rastreador = true
			if mask & (1 << c++) _jugador = real(buffer_read(buffer, buffer_u8))
			if mask & (1 << c++) _target = buffer_read(buffer, buffer_u16)
			if mask & (1 << c++) _target_build = buffer_read(buffer, buffer_u16)
			var municion = add_municion(a, b, hmove, vmove, tipo, dis, dmg, radio,,, humo, rastreador, _jugador)
			municion.origen_x = a
			municion.origen_y = b
			if _target != U16_1
				municion.target = drones[_target]
			if _target_build != U16_1
				municion.target_build = edificios_totales[_target_build]
		}
		//Frecuencias
		b = buffer_read(buffer, buffer_u8)
		var isreal
		for(a = 0; a < b; a++){
			c = buffer_read(buffer, buffer_u8)
			isreal = buffer_read(buffer, buffer_bool)
			if isreal
				frecuencias[c] = real(buffer_read(buffer, buffer_f64))
			else
				frecuencias[c] = string(buffer_read(buffer, buffer_string))
		}
		#region IA
			IA = bool(buffer_read(buffer, buffer_bool))
			if IA{
				ia_build_pos = real(buffer_read(buffer, buffer_u16))
				ia_queue = array_create(real(buffer_read(buffer, buffer_u8)), 0)
				for(a = 0; a < array_length(ia_queue); a++){
					b = real(buffer_read(buffer, buffer_u8))
					ia_queue[a] = [b, real(buffer_read(buffer, buffer_u8))]
				}
				ia_orden_activa = bool(buffer_read(buffer, buffer_bool))
				ia_orden_tiempo = real(buffer_read(buffer, buffer_s32))
				ia_ultimo_ataque = real(buffer_read(buffer, buffer_s32))
				ia_ataque_visto = real(buffer_read(buffer, buffer_s32))
				ia_nivel = real(buffer_read(buffer, buffer_u8))
				for(a = 0; a < rss_max; a++){
					ia_ritmo[a] = real(buffer_read(buffer, buffer_f64))
					ia_ingreso[a] = real(buffer_read(buffer, buffer_u32))
					ia_stock[a] = real(buffer_read(buffer, buffer_u32))
				}
				for(a = 0; a < array_length(ia_orden_espera); a++){
					ia_orden_espera[a] = real(buffer_read(buffer, buffer_u32))
					ia_orden_fallos[a] = real(buffer_read(buffer, buffer_u8))
				}
				ia_build_rss = real(buffer_read(buffer, buffer_s16))
				ia_temporizador = real(buffer_read(buffer, buffer_u16))
				ia_mejorar_camino = array_create(real(buffer_read(buffer, buffer_u16)), 0)
				for(a = 0; a < array_length(ia_mejorar_camino); a++)
					ia_mejorar_camino[a] = real(buffer_read(buffer, buffer_u16))
				len = real(buffer_read(buffer, buffer_u16))
				ia_build_queue = array_create(len, 0)
				var len_2, temp_array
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
					for(b = 0; b < chunk_ysize; b++){
						ia_chunk_construidos[# a, b] = bool(buffer_read(buffer, buffer_bool))
						ia_chunk_defendidos[# a, b] = bool(buffer_read(buffer, buffer_bool))
					}
				for(a = 0; a < xsize; a++)
					for(b = 0; b < ysize; b++){
						ia_grid_camino[# a, b] = real(buffer_read(buffer, buffer_u16))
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
				for(a = 0; a < array_length(ia_fallos); a++)
					ia_fallos[a] = real(buffer_read(buffer, buffer_u16))
				ia_fallos_horno = array_create(real(buffer_read(buffer, buffer_u16)), 0)
				for(a = 0; a < array_length(ia_fallos_horno); a++)
					ia_fallos_horno[a] = real(buffer_read(buffer, buffer_u16))
				#region Pasos de puente
					var _agua = usable_grid_real, _lejos = false
					ia_borrar_pasos()
					for(b = 0; b < ysize and not _lejos; b++)
						for(a = 0; a < xsize and not _lejos; a++)
							_lejos = (ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA and not is_infinity(ia_grid_real[# a, b]))
					if _lejos{
						ia_marcar_agua(_agua)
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
				#region Líneas de taladros
					var i, j, l, n
					ia_yacimientos = array_create(buffer_read(buffer, buffer_u16), undefined)
					for(i = 0; i < array_length(ia_yacimientos); i++){
						d = ia_crear_yacimiento(real(buffer_read(buffer, buffer_u8)), [])
						d.trazado = bool(buffer_read(buffer, buffer_bool))
						d.valor = real(buffer_read(buffer, buffer_f64))
						d.dis = real(buffer_read(buffer, buffer_u16))
						d.celdas = array_create(buffer_read(buffer, buffer_u32), 0)
						for(j = 0; j < array_length(d.celdas); j++)
							d.celdas[j] = real(buffer_read(buffer, buffer_u16))
						ia_yacimientos[i] = d
					}
					ia_lineas = array_create(buffer_read(buffer, buffer_u16), undefined)
					for(i = 0; i < array_length(ia_lineas); i++){
						n = buffer_read(buffer, buffer_s16)
						l = ia_crear_linea(n < 0 ? undefined : ia_yacimientos[n], real(buffer_read(buffer, buffer_u8)), [], 0, 0, 0, 0, 0, 0)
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
						for(j = 0; j < array_length(l.activos); j++){
							a = real(buffer_read(buffer, buffer_u16))
							l.activos[j] = [a, real(buffer_read(buffer, buffer_u16))]
						}
						l.cola = array_create(buffer_read(buffer, buffer_u16), undefined)
						for(j = 0; j < array_length(l.cola); j++){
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
				ia_medir_agua()
				ia_sincronizar()
			}
		#endregion
		if clima and sonido
			audio_play_sound(bioma = bioma_pradera ? snd_rain : snd_wind, 0, true)
		return true
	}
}
