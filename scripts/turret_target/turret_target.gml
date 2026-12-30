function turret_target(edificio = control.null_edificio){
	with control{
		var dis = edificio_alcance[edificio.index] * clima_vision, dron_final = null_dron, center_x = edificio.center_x, center_y = edificio.center_y
		var temp_array_dron = array_create(0, null_dron), _jugador = edificio.jugador, alc_min = (edificio.index = id_mortero) ? MORTERO_MIN_RANGE : -1, _target_air = tag_edificio_target_air[edificio.index]
		var a = 0, b = 0, c = 0, temp_complex = array_create(0, 0), temp_dis = 0, dron = null_dron, temp_edificio = null_edificio, temp_array_edificio = array_create(0, null_edificio)
		var prev_enemigo = null_edificio, edificio_final = null_edificio, prev_edificio = null_edificio
		for(a = array_length(edificio.target_chunks) - 1; a >= 0; a--){
			temp_complex = edificio.target_chunks[a]
			for(c = 1; c < EQUIPO_LIMIT; c++) if aliados[# _jugador, c]{
				temp_array_dron = ds_grid_get(chunk_dron_jugador[c], temp_complex[0], temp_complex[1])
				for(b = array_length(temp_array_dron) - 1; b >= 0; b--){
					dron = temp_array_dron[b]
					if dron.vida <= 0 or (dron_aereo[dron.index] and not _target_air)
						continue
					temp_dis = point_distance(center_x, center_y, dron.x, dron.y)
					if temp_dis < dis and temp_dis > alc_min{
						dis = temp_dis
						dron_final = dron
					}
				}
			}
		}
		prev_enemigo = edificio.target
		if prev_enemigo != dron_final{
		    if prev_enemigo != null_dron
		        array_disorder_remove(prev_enemigo.torres, edificio, ptre_torre_dron)
		    if dron_final != null_dron
		        array_disorder_push(dron_final.torres, edificio, ptre_torre_dron)
		}
		edificio.target = dron_final
		//Target edificios
		if edificio.target != null_dron{
			if edificio.target_edificio != null_edificio
				array_disorder_remove(edificio.target_edificio.torres, edificio, ptre_torre_edificio)
			edificio.target_edificio = null_edificio
			exit
		}
		edificio_final = null_edificio
		for(a = array_length(edificio.target_chunks) - 1; a >= 0; a--){
			temp_complex = edificio.target_chunks[a]
			for(c = 0; c < EQUIPO_LIMIT; c++) if aliados[# _jugador, c]{
				temp_array_edificio = ds_grid_get(chunk_edificios_jugador[c], temp_complex[0], temp_complex[1])
				for(b = array_length(temp_array_edificio) - 1; b >= 0; b--){
					temp_edificio = temp_array_edificio[b]
					if temp_edificio.vida <= 0
						continue
					temp_dis = point_distance(center_x, center_y, temp_edificio.center_x, temp_edificio.center_y)
					if temp_dis < dis and temp_dis > alc_min{
						dis = temp_dis
						edificio_final = temp_edificio
					}
				}
			}
		}
		prev_edificio = edificio.target_edificio
		if prev_edificio != edificio_final{
		    if prev_edificio != null_edificio
		        array_disorder_remove(prev_edificio.torres, edificio, ptre_torre_edificio)
		    if edificio_final != null_edificio
		        array_disorder_push(edificio_final.torres, edificio, ptre_torre_edificio)
		}
		edificio.target_edificio = edificio_final
	}
}