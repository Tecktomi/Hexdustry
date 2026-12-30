function scr_torres_basicas(edificio = control.null_edificio){
	with control{
		var index = edificio.index, center_x = edificio.center_x, center_y = edificio.center_y, _jugador = edificio.jugador, alcance = edificio_alcance[index] * clima_vision
		var target_x = 0, target_y = 0, dmg_factor = 1, angle_spd = 0, angle = 0, dis = 0, tiro = -1, arma = 0, b = 0, len = 0, disi = 0, x1 = 0, y1 = 0, x2 = 0
		var y2 = 0, total_dmg = 0, c = 0, d = 0, temp_array_dron = array_create(0, null_dron), flujo = null_flujo, dron = null_dron
		var target_edificio = null_edificio, tiro_struct = {recurso : 0, cantidad : 0, dmg : 0}, temp_dron = null_dron, municion = null_municion
		if index = id_lanzallamas
			edificio.array_real[5] = 0
		if edificio_flujo[index]
			flujo = edificio.flujo
		//Buscar enemigos
		if ((timer mod 10) = 0 and edificio.target = null_dron) or edificio.target.vida <= 0{
			if edificio.target != null_dron
				array_disorder_remove(edificio.target.torres, edificio, ptre_torre_dron)
			edificio.target = null_dron
			if array_length(drones_jugador[_jugador]) < array_length(drones)
				turret_target(edificio)
		}
		dron = edificio.target
		//Buscar edificios
		if dron = null_dron and (((timer mod 10) = 0 and edificio.target_edificio = null_edificio) or (edificio.target_edificio != null_edificio and edificio.target_edificio.vida <= 0)){
			if edificio.target_edificio != null_edificio
				array_disorder_remove(edificio.target_edificio.torres, edificio, ptre_torre_edificio)
			edificio.target_edificio = null_edificio
			if array_length(edificios_jugador[_jugador]) < array_length(edificios_totales)
				turret_target(edificio)
		}
		target_edificio = edificio.target_edificio
		if dron != null_dron or target_edificio != null_edificio{
			if dron != null_dron{
				target_x = dron.x
				target_y = dron.y
			}
			else{
				target_x = target_edificio.center_x
				target_y = target_edificio.center_y
			}
			angle_spd = (index = id_mortero ? 2 : 3)
			if ((index = id_torre_basica or index = id_rifle) and flujo.liquido = idl_lubricante) or (index = id_lanzallamas and flujo.liquido = idl_petroleo){
				change_flujo(edificio_flujo_consumo[index], edificio)
				if index = id_torre_basica or index = id_rifle{
					edificio.proceso += 0.5 * flujo.eficiencia
					angle_spd *= 1 + flujo.eficiencia
				}
				else if index = id_lanzallamas
					dmg_factor *= (1 + flujo.eficiencia)
			}
			if edificio.modulo{
				if index = id_lanzallamas
					dmg_factor *= 1.3
				else
					edificio.proceso += 0.3
			}
			//Disparo
			angle = radtodeg(arctan2(center_y - target_y, target_x - center_x))
			edificio.select += clamp(angle_difference(angle, edificio.select), -angle_spd, angle_spd)
			if ++edificio.proceso >= edificio_proceso[index] and abs(angle_difference(angle, edificio.select)) < 0.5{
				edificio.proceso = 0
				dis = point_distance(center_x, center_y, target_x, target_y)
				if dis > alcance{
					if dron != null_dron{
						array_disorder_remove(dron.torres, edificio, ptre_torre_dron)
						edificio.target = null_dron
					}
					else{
						array_disorder_remove(target_edificio.torres, edificio, ptre_torre_edificio)
						edificio.target_edificio = null_edificio
					}
					continue
				}
				arma = edificio_arma[index]
				len = array_length(armas[arma])
				for(b = 0; b < len; b++){
					tiro_struct = armas[arma, b]
					if edificio.carga[tiro_struct.recurso] >= tiro_struct.cantidad{
						tiro = b
						break
					}
				}
				if tiro >= 0{
					if dron.vida > 0 or target_edificio.vida > 0{
						tiro_struct = armas[arma, tiro]
						if index = id_lanzallamas{
							edificio.array_real[4]++
							edificio.array_real[5] = 1
							if edificio.array_real[4] = 1{
								if not is_undefined(edificio.sound)
									audio_pause_sound(edificio.sound)
								edificio.sound = sound_play(snd_flame_init, center_x, center_y, 0.1)
							}
							else if (edificio.array_real[4] - 60) mod 119 = 0{
								if not is_undefined(edificio.sound)
									audio_pause_sound(edificio.sound)
								edificio.sound = sound_play(snd_flame_cont, center_x, center_y, 0.1)
							}
							if dron != null_dron{
								disi = alcance
								x1 = center_x + disi * cos(degtorad(angle) + pi / 6)
								y1 = center_y - disi * sin(degtorad(angle) + pi / 6)
								x2 = center_x + disi * cos(degtorad(angle) - pi / 6)
								y2 = center_y - disi * sin(degtorad(angle) - pi / 6)
								total_dmg = tiro_struct.dmg * dmg_factor
								for(d = 1; d < EQUIPO_LIMIT; d++) if aliados[# _jugador, d]{
									temp_array_dron = ds_grid_get(chunk_dron_jugador[d], dron.chunk_x, dron.chunk_y)
									for(c = array_length(temp_array_dron) - 1; c >= 0; c--){
										temp_dron = temp_array_dron[c]
										if point_in_triangle(temp_dron.x, temp_dron.y, center_x, center_y, x1, y1, x2, y2){
											aplicar_efecto(1, 300, temp_dron)
											herir_dron(total_dmg, temp_dron)
										}
									}
								}
							}
						}
						else if index = id_torre_basica
							sound_play(snd_disparo, center_x, center_y, 0.1)
						else
							sound_play(snd_rifle, center_x, center_y, 0.2)
						edificio.carga[tiro_struct.recurso] -= tiro_struct.cantidad
						edificio.carga_total -= tiro_struct.cantidad
						if index = id_lanzallamas{
							b = degtorad(angle) + random_range(-pi / 24, pi / 24)
							municion = add_municion(center_x, center_y, 20 * cos(b), -20 * sin(b), municion_tipo_fuego, dis / 20, tiro_struct.dmg * dmg_factor,, dron, target_edificio,,, _jugador)
						}
						else if index = id_mortero{
							if edificio.carga[idr_compuesto_incendiario] > 0{
								edificio.carga[idr_compuesto_incendiario]--
								edificio.carga_total--
								municion = add_municion(center_x, center_y, 20 * (target_x - center_x) / dis, 20 * (target_y - center_y) / dis, municion_tipo_misil_incendiario, dis / 20, tiro_struct.dmg * dmg_factor, 100, dron, target_edificio,,, _jugador)
							}
							else
								municion = add_municion(center_x, center_y, 20 * (target_x - center_x) / dis, 20 * (target_y - center_y) / dis, municion_tipo_misil, dis / 20, tiro_struct.dmg * dmg_factor, 70, dron, target_edificio,,, _jugador)
						}
						else if index = id_rifle
							municion = add_municion(center_x, center_y, 45 * (target_x - center_x) / dis, 45 * (target_y - center_y) / dis, municion_tipo_perforadora, dis / 45 + 2, tiro_struct.dmg * dmg_factor,, dron, target_edificio,,, _jugador)
						else if index = id_torre_basica
							municion = add_municion(center_x, center_y, 25 * (target_x - center_x) / dis, 25 * (target_y - center_y) / dis, municion_tipo_normal, dis / 25, tiro_struct.dmg * dmg_factor,, dron, target_edificio,,, _jugador)
						array_push(municiones, municion)
						if index = id_lanzallamas{
							b = degtorad(angle) + random_range(-pi / 24, pi / 24)
							array_push(fuegos, add_particula(center_x + 20 * cos(b), center_y - 20 * sin(b), edificio.a, edificio.b, 12 * cos(b), -12 * sin(b), 40))
						}
						mover_in(edificio)
					}
					else{
						if edificio.target != null_dron
							array_disorder_remove(edificio.target.torres, edificio, ptre_torre_dron)
						edificio.target = null_dron
						if array_length(drones_jugador[_jugador]) < array_length(drones)
							turret_target(edificio)
					}
				}
			}
		}
		else
			change_flujo(0, edificio)
		if index = id_lanzallamas and edificio.array_real[5] = 0 and edificio.array_real[4] > 0{
			edificio.array_real[4] = 0
			if not is_undefined(edificio.sound) and not audio_is_paused(edificio.sound)
				audio_pause_sound(edificio.sound)
			edificio.sound = sound_play(snd_flame_end, center_x, center_y, 0.1)
		}
	}
}