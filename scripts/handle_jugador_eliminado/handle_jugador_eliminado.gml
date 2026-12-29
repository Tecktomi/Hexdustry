function handle_jugador_eliminado(buffer){
	with control{
		var _timer = 0, pos = 0, limite = 0, player_name = ""
		if server_yendose{
			server_yendose = false
			network_destroy(socket)
			server = -1
			servidor = false
			server_jugadores_nombre = array_create(MAX_JUGADORES, "")
			jugador = 2
			drones_propios = drones_jugador[jugador]
		}
		else{
			_timer = real(buffer_read(buffer, buffer_u32))
			player_name = string(buffer_read(buffer, buffer_string))
			pos = real(buffer_read(buffer, buffer_u8))
			limite = real(buffer_read(buffer, buffer_u8))
			array_push(chat, string(L.server_jugador_ido, player_name))
			array_push(chat_time, image_index)
			array_push(cambios, {step : _timer, tipo : cambio_eliminar_jugador, data : {pos : pos, limite : limite}})
		}
	}
}