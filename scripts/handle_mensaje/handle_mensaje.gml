function handle_mensaje(buffer){
	with control{
		var _jugador = string(buffer_read(buffer, buffer_string))
		var mensaje = string(buffer_read(buffer, buffer_string))
		if servidor
			server_mensaje(_jugador, mensaje)
		if _jugador != online_nombre
			chat_mensaje($"{_jugador}: {mensaje}")
	}
}