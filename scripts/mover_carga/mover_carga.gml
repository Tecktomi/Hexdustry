function mover_carga(edificio = control.null_edificio){
	with control{
		if edificio.select = -1
			return false
		var flag = false, a, temp_edificio, _jugador = edificio.jugador, _al_mando = 0
		//Liberar Dron
		if array_length(edificio.outputs_carga) = 0{
			for(a = array_length(drones_jugador[_jugador]) - 1; a >= 0; a--)
				_al_mando += not drones_jugador[_jugador][a].oleada
			if _al_mando < 8 + 2 * nucleos[_jugador].modulo and (not tag_dron_marino[edificio.select] or edificio.array_real[2] = 1){
				if tag_dron_marino[edificio.select]
					var dron = add_dron(edificio.array_real[3], edificio.array_real[4], edificio.select, _jugador)
				else
					dron = add_dron(edificio.a, edificio.b, edificio.select, _jugador)
				dron.x += random(0.1)
				dron.y += random(0.1)
				flag = true
				if edificio.array_real[0] != -1
					mover_dron(dron, edificio.array_real[0], edificio.array_real[1])
				else if _jugador = JUGADOR_IA{
					a = abtoxy(spawn_x, spawn_y)
					mover_dron(dron, a[0], a[1])
				}
			}
		}
		//Entregar a outputs
		else{
			var len_outputs_carga = array_length(edificio.outputs_carga)
			for(a = 0; a < len_outputs_carga; a++){
				temp_edificio = edificio.outputs_carga[(a + edificio.outputs_carga_index) mod array_length(edificio.outputs_carga)]
				if temp_edificio.select = -1{
					temp_edificio.select = edificio.select
					edificio.outputs_carga_index = (edificio.outputs_carga_index + a + 1) mod array_length(edificio.outputs_carga)
					flag = true
					break
				}
			}
		}
		//Avisar a inputs
		if flag{
			edificio.waiting_dron = false
			var len_inputs_carga = array_length(edificio.inputs_carga)
			for(a = 0; a < len_inputs_carga; a++){
				temp_edificio = edificio.inputs_carga[a]
				if temp_edificio.waiting_dron and mover_carga(temp_edificio)
					break
			}
			if tag_edificio_fabrica_drones[edificio.index]
				edificio.waiting = not mover_in(edificio)
		}
		return flag
	}
}