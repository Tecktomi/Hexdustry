function save_game_buffer(buffer){
	with control{
		var _bytes = 0, _pos = 0, len = 0, a = 0, b = 0, c = 0, len_2 = 0, i = 0, mask = 0, j = 0, len_3 = 0, _repair_array = array_create(0, 0)
		var temp_array = array_create(0, 0), q = array_create(0, 0), edificio = null_edificio, dron = null_dron, red = null_red, flujo = null_flujo
		var municion = null_municion, caida = null_caida, d = null_yacimiento, l = null_linea
		buffer_write(buffer, buffer_u32, FILE_VERSION)
		if tutorial > 0
			buffer_write(buffer, buffer_s8, -1 - tutorial)
		else{
			buffer_write(buffer, buffer_s8, mapa)
			if mapa = -1{
				buffer_write(buffer, buffer_u32, seed)
				buffer_write(buffer, buffer_u8, biome_seed)
				buffer_write(buffer, buffer_u16, mapa_recursos)
				buffer_write(buffer, buffer_u16, xsize)
				buffer_write(buffer, buffer_u16, ysize)
				_bytes = buffer_get_size(mapa_buffer)
				buffer_write(buffer, buffer_u32, _bytes)
				_pos = buffer_tell(buffer)
				if buffer_get_size(buffer) < _pos + _bytes
					buffer_resize(buffer, _pos + _bytes + 1024)
				buffer_copy(mapa_buffer, 0, _bytes, buffer, _pos)
				buffer_seek(buffer, buffer_seek_start, _pos + _bytes)
			}
		}
		buffer_write(buffer, buffer_u32, sim_seed[0])
		buffer_write(buffer, buffer_f64, camx)
		buffer_write(buffer, buffer_f64, camy)
		buffer_write(buffer, buffer_f64, zoom)
		buffer_write(buffer, buffer_u32, timer)
		buffer_write(buffer, buffer_u32, oleadas_timer)
		buffer_write(buffer, buffer_u32, oleadas_tiempo)
		buffer_write(buffer, buffer_u32, oleadas_tiempo_primera)
		buffer_write(buffer, buffer_u16, oleada_count)
		buffer_write(buffer, buffer_bool, tecnologia)
		buffer_write(buffer, buffer_f64, tecnologia_precio_multiplicador)
		buffer_write(buffer, buffer_f64, multiplicador_vida_enemigos)
		buffer_write(buffer, buffer_s8, dificultad)
		buffer_write(buffer, buffer_u8, ia_dificultad.indice)
		buffer_write(buffer, buffer_u8, ia_personalidad.indice)
		buffer_write(buffer, buffer_bool, permitir_nuclear)
		buffer_write(buffer, buffer_bool, modo_misiones)
		buffer_write(buffer, buffer_u16, misiones_pasadas)
		buffer_write(buffer, buffer_u8, clima)
		buffer_write(buffer, buffer_u64, clima_change)
		buffer_write(buffer, buffer_f64, energia_solar)
		buffer_write(buffer, buffer_bool, oleadas)
		buffer_write(buffer, buffer_u8, game_mode)
		buffer_write(buffer, buffer_u8, EQUIPO_LIMIT)
		buffer_write(buffer, buffer_bool, ia_spawn_preparado)
		if ia_spawn_preparado{
			buffer_write(buffer, buffer_u16, ia_despeje_a)
			buffer_write(buffer, buffer_u16, ia_despeje_b)
		}
		buffer_write(buffer, buffer_s16, ia_pozo_a)
		buffer_write(buffer, buffer_s16, ia_pozo_b)
		#region Menas
			for(a = 0; a < xsize; a++)
				for(b = 0; b < ysize; b++){
					buffer_write(buffer, buffer_s8, ore[# a, b])
					if ore[# a, b] >= 0
						buffer_write(buffer, buffer_u16, ore_amount[# a, b])
				}
			len = array_length(betas)
			buffer_write(buffer, buffer_u16, len)
			for(a = 0; a < len; a++){
				len_2 = array_length(betas[a].terrenos)
				buffer_write(buffer, buffer_u16, len_2)
				for(b = 0; b < len_2; b++)
					buffer_write(buffer, buffer_u16, betas[a].terrenos[b])
			}
		#endregion
		#region Misiones
			save_mision(buffer)
			buffer_write(buffer, buffer_u8, min(mision_camara_step, 255))
			buffer_write(buffer, buffer_f64, mision_camera_x_start)
			buffer_write(buffer, buffer_f64, mision_camera_y_start)
			buffer_write(buffer, buffer_string, mision_texto_victoria)
			buffer_write(buffer, buffer_s8, mision_actual)
			for(a = 0; a < EQUIPOS; a++)
				buffer_write(buffer, buffer_u32, mision_counter[a])
			buffer_write(buffer, buffer_s32, mision_current_tiempo)
			buffer_write(buffer, buffer_bool, mision_choosing_coord)
		#endregion
		for(a = 0; a < rss_max; a++)
			for(b = 0; b < EQUIPOS; b++)
				buffer_write(buffer, buffer_u32, max(jugador_recursos[b, a], 0))
		buffer_write(buffer, buffer_u32, image_index)
		for(b = 0; b < EQUIPOS; b++){
			_repair_array = repair_array[b]
			len = array_length(_repair_array)
			buffer_write(buffer, buffer_u32, len div REPAIR_SIZE)
			for(a = 0; a < len; a += REPAIR_SIZE){
				buffer_write(buffer, buffer_u16, _repair_array[a])
				buffer_write(buffer, buffer_u16, _repair_array[a + 1])
				buffer_write(buffer, buffer_u8, _repair_array[a + 2])
				buffer_write(buffer, buffer_u8, _repair_array[a + 3])
				buffer_write(buffer, buffer_bool, _repair_array[a + 4])
				buffer_write(buffer, buffer_f64, _repair_array[a + 5])
				buffer_write(buffer, buffer_s8, _repair_array[a + 6])
			}
		}
		for(a = 0; a < EQUIPOS; a++)
			guardar_bits(buffer, edificio_tecnologia[a], edificio_tecnologia_desbloqueable[a])
		//Filtrar Edificios
		len = array_length(edificios_totales)
		for(a = len - 1; a >= 0; a--){
			edificio = edificios_totales[a]
			if not edificio.vivo or edificio.vida <= 0
				delete_edificio(edificio)
		}
		procesar_pendientes()
		len = array_length(edificios_totales)
		buffer_write(buffer, buffer_u16, real(len))
		//Guardar Edificios
		for(a = 0; a < len; a++){
			edificio = edificios_totales[a]
			buffer_write(buffer, buffer_u8, real(edificio.index))
			buffer_write(buffer, buffer_u8, real(edificio.dir))
			buffer_write(buffer, buffer_u16, real(edificio.a))
			buffer_write(buffer, buffer_u16, real(edificio.b))
			buffer_write(buffer, buffer_u8, real(edificio.jugador))
			if tag_edificio_tuberia[edificio.index]
				buffer_write(buffer, buffer_s8, real(edificio.flujo.liquido))
			if edificio.index = id_procesador
				save_procesador(buffer, edificio)
		}
		//Estado edificios
		for(a = 0; a < len; a++)
			save_edificio(buffer, edificios_totales[a])
		for(a = 0; a < len; a++)
			buffer_write(buffer, buffer_u32, real(edificios_totales[a].edificio_index))
		buffer_write(buffer, buffer_u32, real(edificio_count))
		len_2 = array_length(orden_punteros)
		for(a = 0; a < len; a++){
			edificio = edificios_totales[a]
			for(b = 0; b < len_2; b++)
				buffer_write(buffer, buffer_s32, real(edificio.punteros[orden_punteros[b]]))
			len_3 = array_length(edificio.inputs)
			buffer_write(buffer, buffer_u8, len_3)
			for(b = 0; b < len_3; b++)
				buffer_write(buffer, buffer_u16, real(edificio.inputs[b].punteros[ptre_total]))
			len_3 = array_length(edificio.outputs)
			buffer_write(buffer, buffer_u8, len_3)
			for(b = 0; b < len_3; b++)
				buffer_write(buffer, buffer_u16, real(edificio.outputs[b].punteros[ptre_total]))
		}
		//Redes
		len = array_length(redes)
		buffer_write(buffer, buffer_u16, len)
		for(a = 0; a < len; a++){
			red = redes[a]
			buffer_write(buffer, buffer_u16, real(red.edificios[0].punteros[ptre_total]))
			buffer_write(buffer, buffer_f64, real(red.bateria))
		}
		//Flujos
		len = array_length(flujos)
		buffer_write(buffer, buffer_u16, len)
		for(a = 0; a < len; a++){
			flujo = flujos[a]
			buffer_write(buffer, buffer_u8, flujo.edificios[0].flujo = flujo ? 0 : 1)
			buffer_write(buffer, buffer_u16, real(flujo.edificios[0].punteros[ptre_total]))
			buffer_write(buffer, buffer_f64, real(flujo.almacen))
			buffer_write(buffer, buffer_u8, real(flujo.liquido))
		}
		//Filtrar drones
		len = array_length(drones)
		for(a = len - 1; a >= 0; a--){
			dron = drones[a]
			if dron.vida <= 0
				delete_dron(dron)
		}
		len = array_length(drones)
		buffer_write(buffer, buffer_u16, real(len))
		//Guardar drones
		for(a = 0; a < len; a++){
			dron = drones[a]
			buffer_write(buffer, buffer_u16, real(dron.a))
			buffer_write(buffer, buffer_u16, real(dron.b))
			buffer_write(buffer, buffer_u8, real(dron.index))
			buffer_write(buffer, buffer_u8, real(dron.jugador))
		}
		//Estado drones
		for(a = 0; a < len; a++){
			dron = drones[a]
			buffer_write(buffer, buffer_u32, dron.dron_counter)
			mask = 0
			c = 0
			mask |= distinto_exacto(dron.vida_max, dron_vida_max[dron.index]) << c++
			mask |= distinto_exacto(dron.vida, dron.vida_max) << c++
			mask |= (dron.target != null_edificio and dron.target.vida > 0) << c++
			mask |= (dron.temp_target != null_edificio) << c++
			mask |= (dron.target_dron != null_dron) << c++
			for(i = 0; i < rss_max; i++)
				mask |= distinto_exacto(dron.carga[i]) << c++
			mask |= (dron.modo != DRON_IDLE) << c++
			mask |= distinto_exacto(dron.dir) << c++
			mask |= distinto_exacto(dron.dir_move) << c++
			mask |= (dron.step != 0) << c++
			for(i = 0; i < efectos_max; i++)
				mask |= distinto_exacto(dron.efecto[i]) << c++
			mask |= distinto_exacto(dron.move_xmove) << c++
			mask |= distinto_exacto(dron.move_ymove) << c++
			mask |= distinto_exacto(dron.move_dis) << c++
			mask |= distinto_exacto(dron.move_x) << c++
			mask |= distinto_exacto(dron.move_y) << c++
			mask |= (dron.move_a != 0) << c++
			mask |= (dron.move_b != 0) << c++
			mask |= (dron.oleada != 0) << c++
			mask |= (dron.change_pos) << c++
			mask |= (dron.move_dir != 0) << c++
			mask |= (array_length(dron.instruccion) > 0) << c++
			buffer_write(buffer, buffer_u64, mask)
			c = 0
			buffer_write(buffer, buffer_f64, real(dron.x))
			buffer_write(buffer, buffer_f64, real(dron.y))
			buffer_write(buffer, buffer_f64, real(dron.mov_x))
			buffer_write(buffer, buffer_f64, real(dron.mov_y))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.vida_max))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.vida))
			if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(dron.target.punteros[ptre_total]))
			if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(dron.temp_target.punteros[ptre_total]))
			if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(dron.target_dron.punteros[ptrd_total]))
			for(i = 0; i < rss_max; i++)
				if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.carga[i]))
			if mask & (1 << c++) buffer_write(buffer, buffer_u8, real(dron.modo))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.dir))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.dir_move))
			if mask & (1 << c++) buffer_write(buffer, buffer_s16, real(dron.step))
			for(i = 0; i < efectos_max; i++)
				if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.efecto[i]))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.move_xmove))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.move_ymove))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.move_dis))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.move_x))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(dron.move_y))
			if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(dron.move_a))
			if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(dron.move_b))
			if mask & (1 << c++) buffer_write(buffer, buffer_u8, real(dron.oleada))
			c++
			if mask & (1 << c++) buffer_write(buffer, buffer_u8, real(dron.move_dir))
			if mask & (1 << c++){
				buffer_write(buffer, buffer_u8, dron.instruccion[0])
				buffer_write(buffer, buffer_u16, dron.instruccion[1])
				buffer_write(buffer, buffer_u16, dron.instruccion[2])
				buffer_write(buffer, buffer_u16, dron.instruccion[3])
				buffer_write(buffer, buffer_u16, dron.instruccion[4])
			}
		}
		buffer_write(buffer, buffer_u32, dron_counter)
		//Municiones
		len = real(array_length(municiones))
		buffer_write(buffer, buffer_u16, len)
		for(a = 0; a < len; a++){
			municion = municiones[a]
			buffer_write(buffer, buffer_f64, real(municion.x))
			buffer_write(buffer, buffer_f64, real(municion.y))
			buffer_write(buffer, buffer_f64, real(municion.hmove))
			buffer_write(buffer, buffer_f64, real(municion.vmove))
			mask = 0
			c = 0
			mask |= (municion.tipo != 0) << c++
			mask |= (municion.radio != 2500) << c++
			mask |= (municion.humo) << c++
			mask |= (municion.rastreador) << c++
			mask |= (municion.jugador != 2) << c++
			mask |= (municion.target != null_dron) << c++
			mask |= (municion.target_build != null_edificio) << c++
			mask |= (municion.incendiario) << c++
			buffer_write(buffer, buffer_u8, mask)
			c = 0
			if mask & (1 << c++) buffer_write(buffer, buffer_u8, real(municion.tipo))
			buffer_write(buffer, buffer_f64, real(municion.dis))
			buffer_write(buffer, buffer_f64, real(municion.dis_max))
			buffer_write(buffer, buffer_f64, real(municion.dmg))
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(municion.radio))
			c++
			c++
			if mask & (1 << c++) buffer_write(buffer, buffer_u8, real(municion.jugador))
			if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(municion.target.punteros[ptrd_total]))
			if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(municion.target_build.punteros[ptre_total]))
		}
		len = array_length(caidas)
		buffer_write(buffer, buffer_u16, len)
		for(a = 0; a < len; a++){
			caida = caidas[a]
			buffer_write(buffer, buffer_f64, real(caida.x))
			buffer_write(buffer, buffer_f64, real(caida.y))
			buffer_write(buffer, buffer_f64, real(caida.vel))
			buffer_write(buffer, buffer_f64, real(caida.rumbo))
			buffer_write(buffer, buffer_f64, real(caida.dir))
			buffer_write(buffer, buffer_s8, real(caida.giro))
			buffer_write(buffer, buffer_u8, real(caida.index))
			buffer_write(buffer, buffer_u8, real(caida.jugador))
			buffer_write(buffer, buffer_u8, real(caida.time))
		}
		//Frecuencias
		b = 0
		for(a = 0; a < frecuencia_max; a++)
			if frecuencias[a] != 0
				b++
		buffer_write(buffer, buffer_u8, b)
		for(a = 0; a < frecuencia_max; a++)
			if frecuencias[a] != 0{
				buffer_write(buffer, buffer_u8, a)
				if is_real(frecuencias[a]){
					buffer_write(buffer, buffer_bool, true)
					buffer_write(buffer, buffer_f64, real(frecuencias[a]))
				}
				else{
					buffer_write(buffer, buffer_bool, false)
					buffer_write(buffer, buffer_string, string(frecuencias[a]))
				}
			}
		#region Conteo de cada equipo
			for(a = 0; a < EQUIPOS; a++){
				for(b = 0; b < CONTEO_MAX; b++)
					buffer_write(buffer, buffer_f64, jugador_conteo[# a, b])
				for(b = 0; b < rss_max; b++)
					buffer_write(buffer, buffer_f64, jugador_producido[# a, b])
			}
		#endregion
		#region IA
			buffer_write(buffer, buffer_bool, IA)
			if not IA
				exit
			buffer_write(buffer, buffer_u8, ia_segunda)
			buffer_write(buffer, buffer_u16, real(ia_build_pos))
			len = array_length(ia_queue)
			buffer_write(buffer, buffer_u8, len)
			for(a = 0; a < len; a++){
				buffer_write(buffer, buffer_u8, ia_queue[a][0])
				buffer_write(buffer, buffer_u8, ia_queue[a][1])
			}
			buffer_write(buffer, buffer_bool, ia_orden_activa)
			buffer_write(buffer, buffer_s32, ia_orden_tiempo)
			buffer_write(buffer, buffer_s32, ia_ultimo_ataque)
			buffer_write(buffer, buffer_s32, ia_ataque_visto)
			buffer_write(buffer, buffer_u16, ia_ataques)
			buffer_write(buffer, buffer_u8, ia_nivel)
			for(a = 0; a < rss_max; a++){
				buffer_write(buffer, buffer_f64, ia_ritmo[a])
				buffer_write(buffer, buffer_u32, ia_ingreso[a])
				buffer_write(buffer, buffer_u32, ia_stock[a])
			}
			len = array_length(ia_orden_espera)
			for(a = 0; a < len; a++){
				buffer_write(buffer, buffer_u32, ia_orden_espera[a])
				buffer_write(buffer, buffer_u8, ia_orden_fallos[a])
			}
			buffer_write(buffer, buffer_s16, real(ia_build_rss))
			buffer_write(buffer, buffer_u16, real(ia_temporizador))
			buffer_write(buffer, buffer_u16, array_length(ia_mejorar_camino))
			len = array_length(ia_mejorar_camino)
			for(a = 0; a < len; a++)
				buffer_write(buffer, buffer_u16, ia_mejorar_camino[a])
			len = array_length(ia_build_queue)
			buffer_write(buffer, buffer_u16, len)
			for(a = 0; a < len; a++){
				temp_array = ia_build_queue[a]
				buffer_write(buffer, buffer_u8, array_length(temp_array))
				len_2 = array_length(temp_array)
				for(b = 0; b < len_2; b++)
					buffer_write(buffer, buffer_s32, real(temp_array[b]))
			}
			len = array_length(ia_chunk_construidos_array)
			buffer_write(buffer, buffer_u16, len)
			for(a = 0; a < len; a++){
				buffer_write(buffer, buffer_u16, ia_chunk_construidos_array[a, 0])
				buffer_write(buffer, buffer_u16, ia_chunk_construidos_array[a, 1])
			}
			for(a = 0; a < chunk_xsize; a++)
				for(b = 0; b < chunk_ysize; b++)
					buffer_write(buffer, buffer_bool, ia_chunk_construidos[# a, b])
			//Grillas
			for(a = 0; a < xsize; a++)
				for(b = 0; b < ysize; b++){
					buffer_write(buffer, buffer_u32, real(ia_grid_camino[# a, b]))
					buffer_write(buffer, buffer_u16, is_infinity(ia_grid_real[# a, b]) ? U16_1 : real(ia_grid_real[# a, b]))
				}
			//Menas disponibles
			for(a = 0; a < ore_max; a++){
				len = array_length(ia_ores[a])
				buffer_write(buffer, buffer_u16, len)
				for(b = 0; b < len; b++){
					buffer_write(buffer, buffer_u16, ia_ores[a][b][0])
					buffer_write(buffer, buffer_u16, ia_ores[a][b][1])
				}
			}
			len = (ia_fallos_version = ia_red_version) ? array_length(ia_fallos) : 0
			buffer_write(buffer, buffer_u16, len)
			for(a = 0; a < len; a++)
				buffer_write(buffer, buffer_u16, ia_fallos[a])
			buffer_write(buffer, buffer_bool, ia_pegado_fallo = ia_red_version)
			buffer_write(buffer, buffer_s16, ia_meta_orden)
			for(a = 0; a < rss_max; a++)
				buffer_write(buffer, buffer_u32, ia_meta_precio[a])
			len = array_length(ia_fallos_horno)
			buffer_write(buffer, buffer_u16, len)
			for(a = 0; a < len; a++)
				buffer_write(buffer, buffer_u16, ia_fallos_horno[a])
			len = array_length(ia_tiles_nucleo)
			buffer_write(buffer, buffer_u16, len)
			for(a = 0; a < len; a++)
				buffer_write(buffer, buffer_u16, ia_tiles_nucleo[a])
			len = 0
			for(a = 0; a < xsize; a++)
				for(b = 0; b < ysize; b++)
					if ia_reservado[# a, b]
						len++
			buffer_write(buffer, buffer_u32, len)
			for(a = 0; a < xsize; a++)
				for(b = 0; b < ysize; b++)
					if ia_reservado[# a, b]{
						buffer_write(buffer, buffer_u16, a)
						buffer_write(buffer, buffer_u16, b)
					}
			#region Sitios para taladros
				len = array_length(ia_sitios_uranio)
				buffer_write(buffer, buffer_u16, len)
				for(a = 0; a < len; a++)
					buffer_write(buffer, buffer_u16, ia_sitios_uranio[a])
				temp_array = array_create(0, 0)
				for(a = 0; a < xsize; a++)
					for(b = 0; b < ysize; b++)
						if ia_grid_sitio[# a, b] > 0
							array_push(temp_array, a, b, ia_grid_sitio[# a, b])
				len = array_length(temp_array)
				buffer_write(buffer, buffer_u16, len div 3)
				for(a = 0; a < len; a++)
					buffer_write(buffer, buffer_u16, temp_array[a])
			#endregion
			#region Líneas de taladros
				buffer_write(buffer, buffer_u16, array_length(ia_yacimientos))
				len = array_length(ia_yacimientos)
				for(i = 0; i < len; i++){
					d = ia_yacimientos[i]
					buffer_write(buffer, buffer_u8, d.ore)
					buffer_write(buffer, buffer_bool, d.trazado)
					buffer_write(buffer, buffer_f64, d.valor)
					buffer_write(buffer, buffer_u16, d.dis)
					buffer_write(buffer, buffer_u32, array_length(d.celdas))
					len_2 = array_length(d.celdas)
					for(j = 0; j < len_2; j++)
						buffer_write(buffer, buffer_u16, d.celdas[j])
				}
				buffer_write(buffer, buffer_u16, array_length(ia_lineas))
				len = array_length(ia_lineas)
				for(i = 0; i < len; i++){
					l = ia_lineas[i]
					buffer_write(buffer, buffer_s16, l.suministro ? -1 : array_get_index(ia_yacimientos, l.yacimiento))
					buffer_write(buffer, buffer_u8, l.rss)
					buffer_write(buffer, buffer_u8, l.limite)
					buffer_write(buffer, buffer_u8, l.pedidos)
					buffer_write(buffer, buffer_u8, l.intentos)
					buffer_write(buffer, buffer_bool, l.abierta)
					buffer_write(buffer, buffer_s32, l.espera)
					buffer_write(buffer, buffer_u16, l.tronco)
					buffer_write(buffer, buffer_u16, l.pos)
					buffer_write(buffer, buffer_u16, l.hasta)
					buffer_write(buffer, buffer_u16, l.sa)
					buffer_write(buffer, buffer_u16, l.sb)
					buffer_write(buffer, buffer_u16, l.fa)
					buffer_write(buffer, buffer_u16, l.fb)
					buffer_write(buffer, buffer_u8, array_length(l.activos))
					len_2 = array_length(l.activos)
					for(j = 0; j < len_2; j++){
						buffer_write(buffer, buffer_u16, l.activos[j][0])
						buffer_write(buffer, buffer_u16, l.activos[j][1])
					}
					buffer_write(buffer, buffer_u16, array_length(l.cola))
					len_2 = array_length(l.cola)
					for(j = 0; j < len_2; j++){
						q = l.cola[j]
						buffer_write(buffer, buffer_u8, q[0])
						buffer_write(buffer, buffer_u8, q[1])
						buffer_write(buffer, buffer_u16, q[2])
						buffer_write(buffer, buffer_u16, q[3])
					}
				}
				buffer_write(buffer, buffer_s16, is_undefined(ia_linea_activa) ? -1 : array_get_index(ia_lineas, ia_linea_activa))
			#endregion
			#region Rutas de Mulas
				len = array_length(ia_rutas_mula)
				buffer_write(buffer, buffer_u16, len)
				for(i = 0; i < len; i++)
					for(j = 0; j < 7; j++)
						buffer_write(buffer, buffer_s16, ia_rutas_mula[i][j])
				for(i = 0; i < dron_max; i++)
					buffer_write(buffer, buffer_s8, ia_sin_toma[i])
			#endregion
		#endregion
	}
}