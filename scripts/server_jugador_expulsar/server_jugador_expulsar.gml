function server_jugador_expulsar(index, timeout = false){
	with control{
		var limite = calcular_equipo_limite(, index)
		var buffer = buffer_create(8, buffer_grow, 1)
		buffer_write(buffer, buffer_u8, timeout ? net_timeout : net_expulsado)
		buffer_write(buffer, buffer_u32, real(timer))
		buffer_write(buffer, buffer_string, server_jugadores_nombre[index])
		buffer_write(buffer, buffer_u8, index)
		buffer_write(buffer, buffer_u8, limite)
		server_broadcast_buffer(buffer)
		buffer_delete(buffer)
		chat_mensaje(string(timeout ? L.server_jugador_desconectado : L.server_jugador_expulsado, server_jugadores_nombre[index]))
		server_jugadores[index] = -1
		server_jugadores_timeout[index] = -1
		eliminar_jugador(index, limite)
	}
}