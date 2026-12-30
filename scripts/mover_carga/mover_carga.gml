function mover_carga(edificio = control.null_edificio){
	with control{
		var a = 0, _jugador = 0, _al_mando = 0, len = 0, flag = false, _drones = array_create(0, null_dron), _punto = array_create(0, 0)
		var temp_edificio = null_edificio, dron = null_dron
		if edificio.select = -1
			return false
		_jugador = edificio.jugador
		_drones = drones_jugador_index[_jugador, edificio.select]
		//Liberar Dron
		if array_length(edificio.outputs_carga) = 0{
			for(a = array_length(_drones) - 1; a >= 0; a--)
				_al_mando += not _drones[a].oleada
			if _al_mando < DRONES_TIPO + DRONES_MODULO * nucleos[_jugador].modulo and (not tag_dron_marino[edificio.select] or edificio.array_real[2] = 1){
				if tag_dron_marino[edificio.select]
					dron = add_dron(edificio.array_real[3], edificio.array_real[4], edificio.select, _jugador)
				else
					dron = add_dron(edificio.a, edificio.b, edificio.select, _jugador)
				dron.x += random(0.1)
				dron.y += random(0.1)
				flag = true
				if edificio.array_real[0] != -1
					mover_dron(dron, edificio.array_real[0], edificio.array_real[1])
				else if _jugador = JUGADOR_IA and edificio.select != idd_mula and not tag_dron_marino[edificio.select]{
					_punto = abtoxy(spawn_x, spawn_y)
					mover_dron(dron, _punto[0], _punto[1])
				}
			}
		}
		//Entregar a outputs
		else{
			len = array_length(edificio.outputs_carga)
			for(a = 0; a < len; a++){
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
			len = array_length(edificio.inputs_carga)
			for(a = 0; a < len; a++){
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