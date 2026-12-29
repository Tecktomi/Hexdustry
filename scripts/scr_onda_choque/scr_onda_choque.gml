function scr_onda_choque(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var red = edificio.red, red_power = red.eficiencia
		var dis = 0, center_x = 0, center_y = 0, a = 0, b = 0, c = 0, _jugador = 0, stun = 0, temp_complex = array_create(0, 0)
		var temp_array_dron = array_create(0, null_dron), dron = null_dron
		if edificio.proceso < edificio_proceso[index]{
			edificio_encender(edificio,,, false)
			edificio.proceso += red_power
		}
		else{
			_jugador = edificio.jugador
			edificio_encender(edificio, false,, false)
			if edificio.select = 0{
				dis = edificio_alcance[index] * clima_vision
				center_x = edificio.center_x
				center_y = edificio.center_y
				for(a = array_length(edificio.target_chunks) - 1; a >= 0; a--){
					temp_complex = edificio.target_chunks[a]
					for(c = 1; c < EQUIPO_LIMIT; c++) if aliados[# _jugador, c]{
						temp_array_dron = ds_grid_get(chunk_dron_jugador[c], temp_complex[0], temp_complex[1])
						for(b = array_length(temp_array_dron) - 1; b >= 0; b--){
							dron = temp_array_dron[b]
							if point_distance(center_x, center_y, dron.x, dron.y) < dis{
								edificio.select = 20
								break
							}
						}
						if edificio.select > 0
							break
					}
					if edificio.select > 0
						break
				}
			}
			else if --edificio.select <= 0{
				edificio.select = 0
				dis = edificio_alcance[index] * clima_vision + 10
				stun = 30 + 10 * edificio.modulo
				center_x = edificio.center_x
				center_y = edificio.center_y
				for(a = array_length(edificio.target_chunks) - 1; a >= 0; a--){
					temp_complex = edificio.target_chunks[a]
					for(c = 1; c < EQUIPO_LIMIT; c++) if aliados[# _jugador, c]{
						temp_array_dron = ds_grid_get(chunk_dron_jugador[c], temp_complex[0], temp_complex[1])
						for(b = array_length(temp_array_dron) - 1; b >= 0; b--){
							dron = temp_array_dron[b]
							if point_distance(center_x, center_y, dron.x, dron.y) < dis{
								aplicar_efecto(0, stun, dron)
								herir_dron(130, dron)
							}
						}
					}
				}
				sound_play(snd_pulso, edificio.center_x, edificio.center_y, 1)
				array_push(efectos, add_efecto(spr_shokwave, 0, edificio.center_x, edificio.center_y, 5, 1))
				edificio.proceso -= edificio_proceso[index]
				edificio.start = false
			}
		}
	}
}