function ia_step(){
	with control{
		if array_length(edificios_jugador_index[JUGADOR_IA, id_nucleo]) = 0{
			IA = false
			exit
		}
		if ia_reparar()
			exit
		var a = 0, b = 0, c = 0, aa = 0, bb = 0, i = 0, j = 0, temp_complex = array_create(0, 0), bmod = 0, dis = 0, dir = 0
		if array_length(ia_build_queue) = 0{
			var instruction = ia_queue[ia_queue_count]
			var _tiles_usados = usable_grid_bool
			ds_grid_clear(_tiles_usados, false)
			var _rep = repair_array[JUGADOR_IA]
			for(i = 0; i < array_length(_rep); i += REPAIR_SIZE){
				temp_complex = get_size(_rep[i], _rep[i + 1], _rep[i + 3], edificio_size[_rep[i + 2]])
				for(j = 0; j < array_length(temp_complex); j += 2)
					if temp_complex[j] >= 0 and temp_complex[j + 1] >= 0 and temp_complex[j] < xsize and temp_complex[j + 1] < ysize
						_tiles_usados[# temp_complex[j], temp_complex[j + 1]] = true
			}
			ia_red_emisores()
			if instruction = ia_queue_cobre or instruction = ia_queue_hierro{
				var _ore = (instruction = ia_queue_cobre ? ido_cobre : ido_hierro)
				ia_build_rss = (instruction = ia_queue_cobre ? idr_cobre : idr_hierro)
				var _struct_find_rss = ia_find_rss(_ore, _tiles_usados)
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
							ia_cancelar_proyecto()
						}
					}
				}
				ia_temporizador = 0
			}
			else if instruction = ia_queue_defender{
				ia_build_rss = -1
				var len = array_length(ia_chunk_construidos_array), _celdas
				var flag = false, temp_chunk_array = array_barajar(ia_chunk_construidos_array)
				//Buscar chunks indefensos
				for(i = 0; i < len and not flag; i++){
					a = temp_chunk_array[i, 0]
					b = temp_chunk_array[i, 1]
					if ia_chunk_defendidos[# a, b]
						continue
					//Buscar posición libre dentro del chunk
					_celdas = array_create(0, [0])
					for(aa = a * CHUNK_WIDTH; aa < min(xsize, (a + 1) * CHUNK_WIDTH); aa++)
						for(bb = b * CHUNK_HEIGHT; bb < min(ysize, (b + 1) * CHUNK_HEIGHT); bb++)
							array_push(_celdas, [aa, bb])
					_celdas = array_barajar(_celdas)
					for(j = array_length(_celdas) - 1; j >= 0; j--){
						aa = _celdas[j, 0]
						bb = _celdas[j, 1]
						if ia_grid_real[# aa, bb] < IA_PUENTE_DISTANCIA and not _tiles_usados[# aa, bb] and ia_permitido(id_torre_basica, 0, aa, bb) and check_colision(aa, bb, id_torre_basica, 0){
							array_push(ia_build_queue, [id_torre_basica, 0, aa, bb])
							_tiles_usados[# aa, bb] = true
							flag = true
							break
						}
					}
				}
				if not flag{
					ia_cancelar_proyecto()
					exit
				}
				//Crear camino
				var _distances = usable_grid_real
				ds_grid_clear(_distances, infinity)
				var temp_struct = ia_camino_recurso(aa, bb, [idr_cobre, idr_hierro], _distances, infinity, _tiles_usados)
				if not temp_struct.done{
					ia_cancelar_proyecto()
					exit
				}
				if not ia_camino_atob(temp_struct.a, temp_struct.b, aa, bb, _distances, _tiles_usados){
					ia_cancelar_proyecto()
					exit
				}
			}
			else if instruction = ia_queue_bronce or instruction = ia_queue_acero{
				var _bronce = (instruction = ia_queue_bronce)
				if not ia_plan_horno(_bronce ? ido_cobre : ido_hierro, _bronce ? idr_cobre : idr_hierro, _bronce ? idr_bronce : idr_acero, _tiles_usados)
					ia_cancelar_proyecto()
			}
			else if instruction = ia_queue_mejorar{
				if not ia_plan_mejorar(_tiles_usados)
					ia_cancelar_proyecto()
			}
		}
		else{
			temp_complex = ia_build_queue[ia_build_pos]
			var index = temp_complex[0]
			if index < 0{
				if index = -1
					ia_build_rss = temp_complex[1]
				else if index = -2{
					if ia_taladro_conectado(temp_complex[2], temp_complex[3], temp_complex[1]){
						ia_cancelar_proyecto()
						exit
					}
				}
				else if index = -3
					ia_mezclar_linea(temp_complex[2], temp_complex[3], temp_complex[1])
				if ++ia_build_pos = array_length(ia_build_queue)
					ia_cancelar_proyecto()
				exit
			}
			a = temp_complex[2]
			b = temp_complex[3]
			if not check_colision(a, b, index, temp_complex[1]) or (edificio_bool[# a, b] and edificio_id[# a, b].jugador != JUGADOR_IA){
				ia_cancelar_proyecto()
				exit
			}
			if is_comprable(edificio_precio_id[index], edificio_precio_num[index], JUGADOR_IA, false){
				var edificio = construir(index, temp_complex[1], a, b,, false, JUGADOR_IA)
				if edificio != null_edificio{
					ia_red_version++
					if index = id_selector
						set_edificio(true, temp_complex[4], edificio)
					else if index = id_enrutador and array_length(temp_complex) > 4
						ia_grid_camino[# a, b] = 1 << temp_complex[4]
					else if (index = id_cinta_transportadora or tag_edificio_tunel[index]) and array_length(temp_complex) = 4
						ia_grid_camino[# a, b] = (ia_build_rss < 0) ? 0 : 1 << ia_build_rss
					if index = id_taladro{
						var _pie = get_size(a, b, temp_complex[1], edificio_size[id_taladro]), o
						for(i = 0; i < array_length(_pie); i += 2){
							o = ore[# _pie[i], _pie[i + 1]]
							if o >= 0
								for(j = array_length(ia_ores[o]) - 1; j >= 0; j--)
									if ia_ores[o][j][0] = _pie[i] and ia_ores[o][j][1] = _pie[i + 1]
										array_delete(ia_ores[o], j, 1)
						}
					}
					if ++ia_build_pos = array_length(ia_build_queue)
						ia_cancelar_proyecto()
					var chunk_a = floor(a / CHUNK_WIDTH), chunk_b = floor(b / CHUNK_HEIGHT)
					if not ia_chunk_construidos[# chunk_a, chunk_b]{
						array_push(ia_chunk_construidos_array, [chunk_a, chunk_b])
						ia_chunk_construidos[# chunk_a, chunk_b] = true
					}
					if index = id_torre_basica
						ds_grid_set_region(ia_chunk_defendidos, max(chunk_a - 1, 0), max(chunk_b - 1, 0), min(chunk_a + 1, chunk_xsize - 1), min(chunk_b + 1, chunk_ysize - 1), true)
				}
			}
		}
	}
}
