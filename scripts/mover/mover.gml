function mover(edificio = control.null_edificio){
	with control{
		if not edificio.emisor
			exit
		var index = edificio.index
		if tag_edificio_cinta[index]
			return mover_light(edificio)
		var flag = false, out = 0, temp_edificio = null_edificio, b = 0, bmod = edificio.b & 1, aaa, bbb, a, dir = edificio.dir, len
		//Selección de recursos
		for(var i = array_length(edificio_output_id[index]) - 1; i >= 0; i--){
			out = edificio_output_id[index, i]
			if edificio.carga_output[out] and edificio.carga[out] > 0{
				//Output selector
				if index = id_selector{
					//Output selector frontal
					if (edificio.carga_id = edificio.select xor edificio.mode){
						aaa = edificio.a + DESFACE_A[bmod, dir]
						bbb = edificio.b + DESFACE_B[bmod, dir]
						if edificio_bool[# aaa, bbb]{
							temp_edificio = edificio_id[# aaa, bbb]
							if mover_check(out, edificio, temp_edificio){
								flag = true
								break
							}
						}
					}
					//Output selector lateral
					else for(a = 0; a < 2; a++){
						if edificio.output_index = 0
							b = a
						else
							b = 1 - a
						aaa = edificio.a + DESFACE_A[bmod, (dir + 1 + b * 4) mod 6]
						bbb = edificio.b + DESFACE_B[bmod, (dir + 1 + b * 4) mod 6]
						if edificio_bool[# aaa, bbb]{
							temp_edificio = edificio_id[# aaa, bbb]
							if mover_check(out, edificio, temp_edificio){
								flag = true
								edificio.output_index = 1 - b
								break
							}
						}
					}
				}
				//Output overflow
				else if index = id_overflow{
					//Output frontal
					if not edificio.mode{
						aaa = edificio.a + DESFACE_A[bmod, dir]
						bbb = edificio.b + DESFACE_B[bmod, dir]
						if edificio_bool[# aaa, bbb]{
							temp_edificio = edificio_id[# aaa, bbb]
							if mover_check(out, edificio, temp_edificio){
								flag = true
								break
							}
						}
					}
					//Output lateral
					for(a = 0; a < 2; a++){
						if edificio.output_index = 0
							b = a
						else
							b = 1 - a
						aaa = edificio.a + DESFACE_A[bmod, (dir + 1 + b * 4) mod 6]
						bbb = edificio.b + DESFACE_B[bmod, (dir + 1 + b * 4) mod 6]
						if edificio_bool[# aaa, bbb]{
							temp_edificio = edificio_id[# aaa, bbb]
							if mover_check(out, edificio, temp_edificio){
								flag = true
								edificio.output_index = 1 - b
								break
							}
						}
					}
					//Output frontal
					if edificio.mode and not flag{
						aaa = edificio.a + DESFACE_A[bmod, dir]
						bbb = edificio.b + DESFACE_B[bmod, dir]
						if edificio_bool[# aaa, bbb]{
							temp_edificio = edificio_id[# aaa, bbb]
							if mover_check(out, edificio, temp_edificio){
								flag = true
								break
							}
						}
					}
				}
				//Output general
				else{
					len = array_length(edificio.outputs)
					for(a = 0; a < len; a++){
						temp_edificio = edificio.outputs[(edificio.output_index + a) mod len]
						if mover_check_light(out, temp_edificio){
							flag = true
							edificio.output_index = (edificio.output_index + a + 1) mod len
							break
						}
					}
				}
				if flag
					break
			}
		}
		//Movimiento de recursos
		if flag{
			index = temp_edificio.index
			edificio.carga[out]--
			edificio.carga_total--
			if temp_edificio.jugador >= 2 and mision_actual >= 0 and mision.objetivo = idm_cargar_edificio and mision.target_id = index
				pasar_mision(temp_edificio.jugador)
			if tag_recurso_piedra[out] and tag_edificio_piedra[index]
				out = idr_piedra
			else if tag_recurso_uranio[out] and tag_edificio_uranio[index]
				out = idr_uranio_bruto
			if index = id_nucleo{
				jugador_recursos[edificio.jugador, out]++
				if temp_edificio.jugador = jugador
					recursos_obtenidos_time_temp[out]++
				if temp_edificio.jugador >= 2 and mision_actual >= 0 and mision.objetivo = idm_conseguir and mision.target_id = out and ++mision_counter[temp_edificio.jugador] >= mision.target_num
					pasar_mision(temp_edificio.jugador)
			}
			temp_edificio.carga[out]++
			temp_edificio.carga_total++
			temp_edificio.carga_id = out
			camino_despertar(temp_edificio)
			if edificio_camino[index] and edificio_camino[edificio.index]{
				var temp_dir = temp_edificio.dir
				if temp_dir != dir{
					if (temp_dir = ((dir + 1) mod 6)) or (temp_dir = ((dir + 5) mod 6))
						temp_edificio.proceso = edificio_proceso[temp_edificio.index] / 3
					else if (temp_dir = ((dir + 2) mod 6)) or (temp_dir = ((dir + 4) mod 6))
						temp_edificio.proceso = edificio_proceso[temp_edificio.index] / 2
				}
			}
			if edificio.carga_total = 0
				edificio.waiting = false
			if edificio.receptor or edificio.index = id_tunel_salida
				mover_in(edificio)
		}
		return flag
	}
}