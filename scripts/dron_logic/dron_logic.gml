function dron_logic(){
	with control{
		var a = 0, b = 0, dron = null_dron, dron_x = 0, dron_y = 0, index = 0, vel = 0, chunk_x = 0, chunk_y = 0, temp_complex = array_create(0, 0), edificio = null_edificio, i = 0
		var u = 0, v = 0, dis = 0, min_dis = 0, dir = 0, c = 0, _comprable = false, flag = false, temp_beta = null_beta, temp_complex_2 = array_create(0, 0)
		var min_puerto = null_edificio, minu = 0, minv = 0, maxu = 0, maxv = 0, ataque = false, aaa = 0, bbb = 0, closest_dis = 0, chunk = array_create(0, null_edificio), max_prioridad = 0
		var temp_chunk_dron = array_create(0, null_dron), temp_dis = 0, temp_dron = null_dron, _jugador = 0, dron_a = 0, dron_b = 0, bmod = 0, aereo = false, alcance = 0, _repair_array = array_create(0, 0), _index = 0, _pos = 0
		var _nx = 0, _ny = 0, _fuera = false, _campo = null_campo, _terrenos_validos = array_create(0, false), _ra = 0, _rb = 0, _fx = 0, _fy = 0
		var len = 0, _viaje = 0, _minimo = 0, _hay = 0, _cabe = 0, k = 0, _movimiento = 0, _instruccion = array_create(0, 0), _otras = array_create(0, null_dron)
		var _origen = null_edificio, _destino = null_edificio, _otra = null_dron
		for(a = array_length(drones) - 1; a >= 0; a--){
			if a >= array_length(drones)
				continue
			dron = drones[a]
			_jugador = dron.jugador
			dron_x = dron.x
			dron_y = dron.y
			_fx = floor(dron_x / 48)
			_fy = floor(dron_y / 28)
			_ra = array_xytoa[dron_x - 48 * _fx, dron_y - 28 * _fy] + _fx
			_rb = array_xytob[dron_x - 48 * _fx, dron_y - 28 * _fy] + 2 * _fy
			dron_a = clamp(_ra, 0, xsize - 1)
			dron_b = clamp(_rb, 0, ysize - 1)
			_fuera = dron_a != _ra or dron_b != _rb
			index = dron.index
			vel = dron_vel[index]
			chunk_x = dron.chunk_x
			chunk_y = dron.chunk_y
			aereo = dron_aereo[index]
			alcance = dron_alcance[index] * clima_vision
			//Efectos
			flag = false
			for(b = 0; b < efectos_max; b++)
				if dron.efecto[b] > 0{
					dron.efecto[b]--
					//Shock
					if b = 0
						vel /= 2
					//Fuego
					else if b = 1{
						if herir_dron(dron_vida_max[index] / 2000, dron){
							flag = true
							break
						}
						if grafic_humo and (timer mod 10) = (a mod 10){
							dir = viento_dir + sim_random_range(-pi / 4, pi / 4)
							array_push(humos, add_particula(dron_x, dron_y, dron.a, dron.b, cos(dir) * viento_mag, sin(dir) * viento_mag, sim_irandom_range(40, 70)))
						}
					}
				}
			if flag
				continue
			if dron.vida <= 0{
				delete_dron(dron)
				continue
			}
			dron.mov_x = 0
			dron.mov_y = 0
			if dron_x < 0
				dron.x++
			else if dron_x > xsize * 48
				dron.x--
			if dron_y < 0
				dron.y++
			else if dron_y > ysize * 14
				dron.y--
			if dron.target != null_edificio and dron.target.vida <= 0
				dron.target = null_edificio
			if dron.oleada and (tag_drones_terrestres[index] or tag_dron_marino[index]) and dron.target = null_edificio and array_length(edificios_jugador[_jugador]) < array_length(edificios_totales)
				dron_target_nucleo(dron)
			if not aereo{
				if terreno[# dron.a, dron.b] = idt_hielo
					vel *= 1.2
				if edificio_bool[# dron.a, dron.b]{
					edificio = edificio_id[# dron.a, dron.b]
					if edificio.index = id_mina and aliados[# _jugador, edificio.jugador]{
						flag = explosion(edificio.center_x, edificio.center_y,, 100, 1000,, edificio.jugador, dron)
						delete_edificio(edificio, true)
						if flag
							continue
					}
				}
			}
			if dron.step != dron_step[index]
				dron.step++
			//Dron de Transporte
			if index = idd_mula{
				if dron.modo = DRON_IDLE
					continue
				else{
					dis = point_distance(dron_x, dron_y, dron.temp_target.center_x, dron.temp_target.center_y)
					if dis > alcance{
						dron.dir += clamp(angle_difference(point_direction(dron_x, dron_y, dron.temp_target.center_x, dron.temp_target.center_y), dron.dir), -1, 1)
						dron.x += vel * (dron.temp_target.center_x - dron_x) / dis
						dron.y += vel * (dron.temp_target.center_y - dron_y) / dis
					}
					else{
						if dron.modo = DRON_BUSCAR_INSTRUCCION{
							if array_length(dron.target.instruccion) = 0{
								dron.modo = DRON_IDLE
								dron.target = null_edificio
								array_resize(dron.instruccion, 0)
							}
							else{
								#region Buscar la siguiente instrucción que sirva de algo
									len = array_length(dron.target.instruccion)
									_viaje = -1
									_minimo = (dron.step < MULA_PACIENCIA) ? MULA_CARGA_MIN : 1
									flag = false
									for(i = 0; i < len and _viaje < 0; i++){
										_pos = (dron.target.select + i) mod len
										_instruccion = dron.target.instruccion[_pos]
										c = _instruccion[0]
										if dron.carga[c] > 0
											flag = true
										if not edificio_bool[# _instruccion[1], _instruccion[2]] or not edificio_bool[# _instruccion[3], _instruccion[4]]
											continue
										_origen = edificio_id[# _instruccion[1], _instruccion[2]]
										_destino = edificio_id[# _instruccion[3], _instruccion[4]]
										_hay = _origen.carga[c]
										_cabe = mula_hueco(c, _destino)
										_otras = drones_jugador_index[_jugador, idd_mula]
										for(k = array_length(_otras) - 1; k >= 0; k--){
											_otra = _otras[k]
											if _otra = dron or (_otra.modo != DRON_BUSCAR_RSS and _otra.modo != DRON_DEJAR_RSS) or _otra.move_dis != c
												continue
											if _otra.modo = DRON_BUSCAR_RSS and _otra.temp_target = _origen
												_hay -= DRON_CARGA_MAX
											if _destino.index != id_nucleo and _otra.instruccion[3] = _destino.a and _otra.instruccion[4] = _destino.b
												_cabe -= max(_otra.carga[c], MULA_CARGA_MIN)
										}
										if (dron.carga[c] > 0 and _cabe > 0) or (dron.carga_total < DRON_CARGA_MAX and min(_hay, _cabe) >= _minimo)
											_viaje = _pos
									}
								#endregion
								if _viaje < 0
									dron.step = min(dron.step + 1, MULA_PACIENCIA)
								else
									dron.step = 0
								if _viaje >= 0{
									array_copy(dron.instruccion, 0, _instruccion, 0, array_length(_instruccion))
									dron.dir_move = _viaje
									dron.move_dis = c
									dron.target.select = (_viaje + 1) mod len
									if dron.carga_total < DRON_CARGA_MAX and _origen.carga[c] >= 1{
										dron.modo = DRON_BUSCAR_RSS
										dron.temp_target = _origen
									}
									else{
										dron.modo = DRON_DEJAR_RSS
										dron.temp_target = _destino
									}
								}
								else if dron.carga_total > 0 and not flag{
									dron.carga = array_create(rss_max, 0)
									dron.carga_total = 0
								}
							}
						}
						else if dron.modo = DRON_BUSCAR_RSS{
							if not edificio_bool[# dron.instruccion[3], dron.instruccion[4]]
								dron.modo = DRON_IDLE
							else{
								edificio = edificio_id[# dron.instruccion[3], dron.instruccion[4]]
								i = max(0, floor(min(dron.temp_target.carga[dron.move_dis], DRON_CARGA_MAX - dron.carga_total, mula_hueco(dron.move_dis, edificio) - dron.carga[dron.move_dis])))
								dron.carga[dron.move_dis] += i
								dron.carga_total += i
								dron.temp_target.carga[dron.move_dis] -= i
								dron.temp_target.carga_total -= i
								if i > 0 and dron.temp_target.receptor
									mover_in(dron.temp_target)
								if dron.carga[dron.move_dis] > 0{
									dron.modo = DRON_DEJAR_RSS
									dron.temp_target = edificio
								}
								else{
									dron.modo = DRON_BUSCAR_INSTRUCCION
									dron.temp_target = dron.target
								}
							}
						}
						else if dron.modo = DRON_DEJAR_RSS{
							dron.modo = DRON_BUSCAR_INSTRUCCION
							c = recurso_comun(dron.move_dis, dron.temp_target.index)
							i = min(dron.carga[dron.move_dis], mula_hueco(dron.move_dis, dron.temp_target))
							if dron.temp_target.index = id_nucleo
								jugador_recursos[dron.temp_target.jugador, c] += i
							dron.carga[dron.move_dis] -= i
							dron.carga_total -= i
							dron.temp_target.carga[c] += i
							dron.temp_target.carga_total += i
							camino_despertar(dron.temp_target)
							dron.temp_target = dron.target
						}
					}
				}
			}
			//Dron Reparador
			else if index = idd_reparador{
				if dron.modo = DRON_IDLE and array_length(edificios_jugador[_jugador]) > 0{
					edificio = array_choose(edificios_jugador[_jugador])
					if edificio.vida < edificio_vida[edificio.index]{
						dron.modo = DRON_REPARAR
						dron.target = edificio
					}
				}
				else{
					edificio = dron.target
					if edificio.vida <= 0{
						dron.modo = DRON_IDLE
						continue
					}
					dis = point_distance(dron_x, dron_y, edificio.center_x, edificio.center_y)
					if dis > alcance{
						dron.dir += 0.05 * angle_difference(point_direction(dron_x, dron_y, edificio.center_x, edificio.center_y), dron.dir)
						dron.x += vel * (edificio.center_x - dron_x) / dis
						dron.y += vel * (edificio.center_y - dron_y) / dis
					}
					else if ++dron.step >= 30{
						dron.step = 0
						draw_set_color(ui_color_reparadora)
						draw_line_off(dron_x, dron_y, edificio.center_x, edificio.center_y)
						if edificio_curar(edificio, 30)
							dron.modo = DRON_IDLE
					}
				}
			}
			//Dron Reconstructor
			else if index = idd_reconstructor{
				//Buscar edificios destruidos
				if dron.modo = DRON_IDLE{
					_repair_array = repair_array[_jugador]
					if array_length(_repair_array) > 0{
						_pos = REPAIR_SIZE * irandom(array_length(_repair_array) div REPAIR_SIZE - 1)
						if tag_edificio_construible[_repair_array[_pos + 2]]{
							dron.move_a = _repair_array[_pos]
							dron.move_b = _repair_array[_pos + 1]
							temp_complex = abtoxy(dron.move_a, dron.move_b)
							dron.move_xmove = temp_complex[0]
							dron.move_ymove = temp_complex[1]
							dron.modo = DRON_RECONSTRUIR
						}
					}
				}
				//Reconstruir edificios
				else if dron.modo = DRON_RECONSTRUIR{
					dis = point_distance(dron_x, dron_y, dron.move_xmove, dron.move_ymove)
					//Ir al lugar
					if dis > alcance{
						dron.dir += 0.05 * angle_difference(point_direction(dron_x, dron_y, dron.move_xmove, dron.move_ymove), dron.dir)
						dron.x += vel * (dron.move_xmove - dron_x) / dis
						dron.y += vel * (dron.move_ymove - dron_y) / dis
					}
					//Reconstruir
					else{
						_repair_array = repair_array[_jugador]
						len = array_length(_repair_array)
						for(_pos = 0; _pos < len; _pos += REPAIR_SIZE)
							if _repair_array[_pos] = dron.move_a and _repair_array[_pos + 1] = dron.move_b{
								_index = _repair_array[_pos + 2]
								if tag_edificio_construible[_index]{
									_comprable = true
									if not cheat
										_comprable = check_reconstruible(dron.move_a, dron.move_b, _index, false, _jugador)._comprable
									if _comprable
										reconstruir(_repair_array, _pos, false, _jugador)
								}
								break
							}
						dron.modo = DRON_IDLE
					}
				}
			}
			//Dron Minero
			else if index = idd_minero{
				//Minar
				if dron.modo = DRON_MINAR{
					_ra = xytoa(dron.move_x, dron.move_y)
					_rb = xytob(dron.move_x, dron.move_y)
					if ore[# _ra, _rb] != -1{
						dis = point_distance(dron.x, dron.y, dron.move_x, dron.move_y)
						//Ir al recurso
						if dis > alcance{
							dron.dir += 0.05 * angle_difference(point_direction(dron_x, dron_y, dron.move_x, dron.move_y), dron.dir)
							dron.x += vel * (dron.move_x - dron_x) / dis
							dron.y += vel * (dron.move_y - dron_y) / dis
						}
						//Minar
						else{
							flag = (dron.carga_total >= 20)
							if not flag and ++dron.step >= dron_step[index]{
								dron.step = 0
								dron.carga_total++
								jugador_producido[# dron.jugador, ore_recurso[ore[# _ra, _rb]]]++
								if ++dron.carga[ore_recurso[ore[# _ra, _rb]]] >= 20
									flag = true
								if minar(_ra, _rb){
									temp_beta = beta_grid[# _ra, _rb]
									if array_length(temp_beta.terrenos) > 0{
										b = 2 * irandom(array_length(temp_beta.terrenos) / 2 - 1)
										temp_complex_2 = abtoxy(temp_beta.terrenos[b], temp_beta.terrenos[b + 1])
										dron.move_x = temp_complex_2[0]
										dron.move_y = temp_complex_2[1]
									}
									flag = true
								}
							}
							if flag{
								dron.modo = DRON_DEJAR_RSS
								dron.target = null_edificio
							}
						}
					}
					else{
						temp_beta = beta_grid[# _ra, _rb]
						if array_length(temp_beta.terrenos) > 0{
							b = 2 * irandom(array_length(temp_beta.terrenos) / 2 - 1)
							temp_complex_2 = abtoxy(temp_beta.terrenos[b], temp_beta.terrenos[b + 1])
							dron.move_x = temp_complex_2[0]
							dron.move_y = temp_complex_2[1]
						}
						else
							dron.modo = dron.carga_total > 0 ? DRON_DEJAR_RSS : DRON_IDLE
					}
				}
				//Buscar almacén
				else if dron.modo = DRON_DEJAR_RSS and dron.target = null_edificio{
					if (timer mod 10) = (a mod 10){
						min_dis = infinity
						min_puerto = null_edificio
						for(b = array_length(edificios_index[id_almacen]) - 1; b >= 0; b--){
							edificio = edificios_index[id_almacen, b]
							if edificio.jugador = _jugador and edificio.carga_total < edificio_carga_max[edificio.index]{
								dis = point_distance(dron.x, dron.y, edificio.center_x, edificio.center_y)
								if dis < min_dis{
									min_dis = dis
									min_puerto = edificio
								}
							}
						}
						dron.target = min_puerto
					}
				}
				//Llevar recursos a un puerto
				else if dron.modo = DRON_DEJAR_RSS and dron.target != null_edificio{
					dis = point_distance(dron.x, dron.y, dron.target.center_x, dron.target.center_y)
					//Ir al almacén
					if dis > alcance{
						dron.dir += 0.05 * angle_difference(point_direction(dron.x, dron.y, dron.target.center_x, dron.target.center_y), dron.dir)
						dron.x += vel * (dron.target.center_x - dron.x) / dis
						dron.y += vel * (dron.target.center_y - dron.y) / dis
					}
					//Depositar recursos
					else{
						for(b = 0; b < rss_max; b++){
							dron.target.carga[b] += dron.carga[b]
							dron.target.carga_total += dron.carga[b]
							dron.carga[b] = 0
						}
						dron.carga_total = 0
						dron.modo = DRON_MINAR
					}
				}
			}
			//Seguir instrucciones
			else if dron.modo = DRON_MOVER{
				if index = idd_bombardero{
					if dron.step <= dron_step[index]{
						dron.dir += 0.02 * angle_difference(point_direction(dron.x, dron.y, dron.move_xmove, dron.move_ymove) + random_range(-0.01, 0.01), dron.dir)
						vel *= 0.9
					}
					else
						vel *= 1.2
					dron.x += lengthdir_x(vel, dron.dir)
					dron.y += lengthdir_y(vel, dron.dir)
				}
				else if tag_drones_terrestres[index] or tag_dron_marino[index]{
					_movimiento = dron_move(dron, dron_a, dron_b, tag_drones_terrestres[index])
					if _movimiento = 3{
						if atacar_dron(dron, dron_bloqueo(dron, dron_a, dron_b))
							continue
					}
					else if _movimiento = 1{
						dron.modo = DRON_IDLE
						campo_soltar(dron.orden)
						dron.orden = -1
					}
				}
				else{
					dron.dir += 0.05 * angle_difference(point_direction(dron_x, dron_y, dron.move_xmove, dron.move_ymove), dron.dir)
					dron.x += vel * dron.move_xmove
					dron.y += vel * dron.move_ymove
					if --dron.move_dis <= 0
						dron.modo = DRON_IDLE
				}
			}
			//Target edificios y drones
			else{
				minu = max(0, chunk_x - dron_alcance_chunk_x[index])
				maxu = min(chunk_xsize - 1, chunk_x + dron_alcance_chunk_x[index])
				minv = max(0, chunk_y - dron_alcance_chunk_y[index])
				maxv = min(chunk_ysize - 1, chunk_y + dron_alcance_chunk_y[index])
				edificio = dron.target
				ataque = false
				dis = point_distance(dron_x, dron_y, edificio.center_x, edificio.center_y)
				if index != idd_bombardero and (aereo or dis < alcance)
					dron.dir += 0.1 * angle_difference(point_direction(dron_x, dron_y, edificio.center_x, edificio.center_y), dron.dir)
				//Moverse
				if dron.modo = DRON_TARGET{
					if tag_drones_terrestres[index] or tag_dron_marino[index]{
						_campo = campo_de_equipo(_jugador, tag_dron_marino[index])
						if dis > (tag_dron_marino[index] ? alcance * 0.9 : alcance / 2){
							if _campo.dis[# dron_a, dron_b] > (tag_dron_marino[index] ? 0 : 1){
								_movimiento = dron_seguir_campo(dron, dron_a, dron_b, _campo, edificio.center_x, edificio.center_y, vel)
								if _movimiento = 1
									dron.modo = DRON_IDLE
								else{
									if _movimiento = 3 and dis >= alcance{
										ataque = true
										if atacar_dron(dron, dron_bloqueo(dron, dron_a, dron_b))
											continue
									}
									if index = idd_tanque
										dron.dir_move += angle_difference(dron.dir_move, radtodeg(arctan2(SIN_ANGLE_DIR[dron.move_dir], COS_ANGLE_DIR[dron.move_dir]))) / 100
								}
							}
							else if tag_dron_marino[index]{
								dron.x += vel * (edificio.center_x - dron.x) / dis
								dron.y += vel * (edificio.center_y - dron.y) / dis
							}
						}
					}
					else if aereo and edificio != null_edificio{
						if index = idd_bombardero{
							if dron.step <= dron_step[index]{
								dron.dir += 0.02 * angle_difference(point_direction(dron.x, dron.y, edificio.center_x, edificio.center_y) + random_range(-0.01, 0.01), dron.dir)
								vel *= 0.9
							}
							else
								vel *= 1.2
							dron.x += lengthdir_x(vel, dron.dir)
							dron.y += lengthdir_y(vel, dron.dir)
							if dron.step >= dron_step[index] + 75
								dron.step = 0
						}
						else if index = idd_kamikaze or dis > 100{
							dron.x += vel * (edificio.center_x - dron.x) / dis
							dron.y += vel * (edificio.center_y - dron.y) / dis
						}
					}
				}
				else if dron.modo = DRON_ATACAR{
					if dron.temp_target.vida <= 0{
						dron.modo = DRON_IDLE
						campo_soltar(dron.orden)
						dron.orden = -1
					}
					else{
						c = point_distance(dron_x, dron_y, dron.temp_target.center_x, dron.temp_target.center_y)
						if c > alcance * 0.9{
							if tag_drones_terrestres[index] or tag_dron_marino[index]{
								_movimiento = dron_move(dron, dron_a, dron_b, tag_drones_terrestres[index])
								if _movimiento = 1 or _movimiento = 3{
									ataque = true
									if atacar_dron(dron, _movimiento = 1 ? dron.temp_target : dron_bloqueo(dron, dron_a, dron_b))
										continue
								}
							}
							else{
								dron.x += vel * (dron.temp_target.center_x - dron_x) / c
								dron.y += vel * (dron.temp_target.center_y - dron_y) / c
							}
						}
					}
				}
				if not ataque and edificio != null_edificio and dis < alcance{
					ataque = true
					if atacar_dron(dron, edificio)
						continue
				}
				//Targetear unidades
				else if not ataque{
					if dron.target_dron = null_dron{
						if (timer mod 10) = (a mod 10){
							closest_dis = alcance
							for(u = minu; u <= maxu; u++)
								for(v = minv; v <= maxv; v++)
									for(c = 1; c < EQUIPO_LIMIT; c++) if aliados[# _jugador, c]{
										temp_chunk_dron = ds_grid_get(chunk_dron_jugador[c], u, v)
										for(i = array_length(temp_chunk_dron) - 1; i >= 0; i--){
											temp_dron = temp_chunk_dron[i]
											if dron_aereo[temp_dron.index] and not tag_dron_target_air[index]
												continue
											temp_dis = point_distance(dron_x, dron_y, temp_dron.x, temp_dron.y)
											if temp_dis < closest_dis{
												closest_dis = temp_dis
												dron.target_dron = temp_dron
											}
										}
									}
						}
					}
					else if dron.target_dron.vida > 0{
						dis = point_distance(dron_x, dron_y, dron.target_dron.x, dron.target_dron.y)
						if dis < alcance{
							ataque = true
							if atacar_dron(dron,, dron.target_dron)
								continue
						}
						else
							dron.target_dron = null_dron
					}
					else
						dron.target_dron = null_dron
				}
				//Targetear edificios
				if ataque = false{
					if dron.temp_target = null_edificio{
						if (timer mod 10) = ((a + 5) mod 10){
							closest_dis = alcance
							max_prioridad = 0
							for(u = minu; u <= maxu; u++)
								for(v = minv; v <= maxv; v++)
									for(c = 0; c < EQUIPO_LIMIT; c++) if aliados[# _jugador, c]{
										chunk = ds_grid_get(chunk_edificios_jugador[c], u, v)
										for(i = array_length(chunk) - 1; i >= 0; i--){
											edificio = chunk[i]
											if edificio.prioridad >= max_prioridad{
												dis = point_distance(dron_x, dron_y, edificio.center_x, edificio.center_y)
												if dis < closest_dis{
													max_prioridad = edificio.prioridad
													dron.temp_target = edificio
													closest_dis = dis
												}
											}
										}
									}
						}
					}
					else{
						edificio = dron.temp_target
						if edificio.vida <= 0
							dron.temp_target = null_edificio
						else{
							dis = point_distance(dron_x, dron_y, edificio.center_x, edificio.center_y)
							if index != idd_bombardero
								dron.dir += 0.05 * angle_difference(point_direction(dron_x, dron_y, edificio.center_x, edificio.center_y), dron.dir)
							if dis > alcance{
								if dron.modo != DRON_ATACAR
									dron.temp_target = null_edificio
							}
							else{
								if atacar_dron(dron, edificio)
									continue
							}
						}
					}
				}
			}
			if tag_drones_terrestres[index] or tag_dron_marino[index]{
				_terrenos_validos = tag_dron_marino[index] ? tag_agua : terreno_caminable
				if not _fuera and celda_libre(dron_a, dron_b, _terrenos_validos){
					if not pos_libre(dron.x, dron.y, _terrenos_validos){
						if pos_libre(dron.x, dron_y, _terrenos_validos)
							dron.y = dron_y
						else if pos_libre(dron_x, dron.y, _terrenos_validos)
							dron.x = dron_x
						else{
							dron.x = dron_x
							dron.y = dron_y
						}
					}
				}
				else{
					dir = celda_escape(dron_a, dron_b, tag_dron_marino[index])
					if dir >= 0{
						bmod = dron_b & 1
						aaa = dron_a + DESFACE_A[bmod, dir]
						bbb = dron_b + DESFACE_B[bmod, dir]
						_nx = pre_abtox[# aaa + 1, bbb + 1] - dron_x
						_ny = pre_abtoy[# aaa + 1, bbb + 1] - dron_y
						c = vel / max(vel, point_distance(0, 0, _nx, _ny))
						dron.x = dron_x + c * _nx
						dron.y = dron_y + c * _ny
					}
				}
			}
			dron.mov_x = dron.x - dron_x
			dron.mov_y = dron.y - dron_y
			dron_a = clamp(dron_a, 0, xsize - 1)
			dron_b = clamp(dron_b, 0, ysize - 1)
			dron.change_pos = false
			//Cambio de coordenada
			if dron_a != dron.a or dron_b != dron.b{
				dron.a = dron_a
				dron.b = dron_b
				dron.change_pos = true
				if dron_a != dron.celda_u or (dron_b div 2) != dron.celda_v{
					dron_celda_remove(dron)
					dron_celda_push(dron)
				}
				if dron.oleada and not aereo and (tag_drones_terrestres[index] or tag_dron_marino[index]) and celda_libre(dron_a, dron_b, tag_dron_marino[index] ? tag_agua : terreno_caminable) and array_length(edificios_jugador[_jugador]) < array_length(edificios_totales)
					dron_target_nucleo(dron)
				chunk_x = clamp(floor(dron_a / CHUNK_WIDTH), 0, chunk_xsize - 1)
				chunk_y = clamp(floor(dron_b / CHUNK_HEIGHT), 0, chunk_ysize - 1)
				if chunk_x != dron.chunk_x or chunk_y != dron.chunk_y{
					dron_chunk_remove(dron)
					dron.chunk_x = chunk_x
					dron.chunk_y = chunk_y
					dron_chunk_push(dron)
				}
			}
		}
		dron_separacion()
	}
}