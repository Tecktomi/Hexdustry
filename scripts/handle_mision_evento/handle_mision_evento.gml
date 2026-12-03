function handle_mision_evento(buffer, msg, socket_origen = -1){
	with control{
		if servidor{
			var slot = array_get_index(server_jugadores, socket_origen)
			if slot <= 0
				exit
			server_mision_evento(msg, server_pvp ? slot + 2 : 2)
		}
		else{
			var _timer = real(buffer_read(buffer, buffer_u32))
			var equipo = real(buffer_read(buffer, buffer_u8))
			array_push(cambios, {step : _timer, tipo : cambio_mision, data : {msg : msg, equipo : equipo}})
		}
	}
}