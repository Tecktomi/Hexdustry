function add_dron(a, b, index, _jugador = jugador, def = false, _oleada = false){
	with control{
		var dron = {
			a : a,
			b : b,
			index : real(index),
			x : 0,
			y : 0,
			vida_max : 5,
			vida : 5,
			target : null_edificio,
			temp_target : null_edificio,
			target_dron : undefined,
			chunk_x : clamp(floor(a / CHUNK_WIDTH), 0, chunk_xsize - 1),
			chunk_y : clamp(floor(b / CHUNK_HEIGHT), 0, chunk_ysize - 1),
			carga : array_create(0, 0),
			carga_total : 0,
			modo : DRON_IDLE,
			torres : array_create(0, null_edificio),
			dir : 0,
			dir_move : 0,
			step : 0,
			efecto : array_create(efectos_max, 0),
			move_xmove : 0,
			move_ymove : 0,
			move_dis : 0,
			move_x : 0,
			move_y : 0,
			move_a : 0,
			move_b : 0,
			oleada : _oleada,
			random_int : 0,
			selected : false,
			jugador : _jugador,
			change_pos : false,
			move_dir : 0,
			punteros : array_create(ptrd_MAX, -1),
			instruccion : array_create(0, 0),
			dron_counter : 0,
			emp_x : 0,
			emp_y : 0,
			celda_u : 0,
			celda_v : 0,
			orden : -1,
			mov_x : 0,
			mov_y : 0,
			patas : array_create(0, 0)
		}
		var temp_complex = array_create(0, 0)
		if def
			return dron
		temp_complex = abtoxy(a, b)
		dron.random_int = random(1)
		dron.y = temp_complex[1] + random_range(-4, 4)
		dron.x = temp_complex[0] + random_range(-4, 4)
		dron.vida_max = dron_vida_max[index]
		dron.vida = dron.vida_max
		dron.target_dron = null_dron
		dron.carga = array_create(rss_max, 0)
		dron.dron_counter = dron_counter++
		if _jugador = JUGADOR_IA{
			dron.vida_max = ceil(dron.vida * power((oleada_count + 3) / 3, 1.1) * multiplicador_vida_enemigos / 100)
			dron.vida = dron.vida_max
		}
		jugador_conteo[# _jugador, CONTEO_DRONES]++
		if _oleada{
			if dron_aereo[index] and not brandom()
				dron_set_target(dron, [id_silo_de_misiles, id_planta_nuclear, id_generador_geotermico, id_turbina, id_generador, id_panel_solar, id_nucleo])
			else
				dron_target_nucleo(dron)
		}
		array_disorder_push(drones_jugador[_jugador], dron, ptrd_jugador)
		array_disorder_push(drones, dron, ptrd_total)
		array_disorder_push(drones_jugador_index[_jugador, index], dron, ptrd_jugador_index)
		dron_chunk_push(dron)
		dron_celda_push(dron)
		array_disorder_push(dron_aereo[index] ? drones_aereos : drones_no_aereos, dron, ptrd_aereo)
		return dron
	}
}