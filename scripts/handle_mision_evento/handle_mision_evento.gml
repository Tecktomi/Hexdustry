function handle_mision_evento(buffer, msg, socket_origen = -1){
	with control{
		var slot = 0, _timer = 0, equipo = 0
		if servidor{
			slot = array_get_index(server_jugadores, socket_origen)
			if slot <= 0
				exit
			server_mision_evento(msg, server_pvp ? slot + 2 : 2)
		}
		else{
			_timer = real(buffer_read(buffer, buffer_u32))
			equipo = real(buffer_read(buffer, buffer_u8))
			array_push(cambios, {step : _timer, tipo : cambio_mision, data : {msg : msg, equipo : equipo}})
		}
	}
}