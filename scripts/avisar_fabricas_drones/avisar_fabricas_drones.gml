function avisar_fabricas_drones(_jugador){
	with control{
		var a = 0, edificio = null_edificio
		for(a = array_length(edificios_salida_drones) - 1; a >= 0; a--){
			edificio = edificios_salida_drones[a]
			if edificio.jugador = _jugador and edificio.select != -1 and edificio.waiting_dron
				mover_carga(edificio)
		}
	}
}
