function handle_welcome(buffer){
	with control{
		var slot = 0, a = 0, b = 0
		online = true
		server_pvp = bool(buffer_read(buffer, buffer_bool))
		cheat = bool(buffer_read(buffer, buffer_bool))
		slot = real(buffer_read(buffer, buffer_u8))
		jugador = server_pvp ? slot + 2 : 2
		GRABANDO = false
		if not load_game_buffer(buffer){
			online = false
			server_pvp = false
			jugador = 2
			network_destroy(socket)
			show_message(L.archivo_obsoleto)
			exit
		}
		pvp_rivales = server_pvp
		drones_propios = drones_jugador[jugador]
		//Asignar núcleo y recursos
		if server_pvp{
			a = real(buffer_read(buffer, buffer_u16))
			b = real(buffer_read(buffer, buffer_u16))
			nucleos[jugador] = edificio_id[# a, b]
			for(a = 0; a < rss_max; a++)
				array_set(jugador_recursos[jugador], a, carga_inicial[a])
			centrar_camara()
		}
		for(a = 0; a < MAX_JUGADORES; a++)
			server_jugadores_nombre[a] = string(buffer_read(buffer, buffer_string))
		server_jugadores_nombre[slot] = online_nombre
		server_timer = timer
		acumulator = 0
		server_sync_counter = 0
		server_jugadores_timeout = array_create(MAX_JUGADORES, 0)
	}
}