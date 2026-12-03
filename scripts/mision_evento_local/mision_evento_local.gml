function mision_evento_local(msg){
	with control{
		if online and not servidor{
			var buffer = buffer_create(1, buffer_grow, 1)
			buffer_write(buffer, buffer_u8, msg)
			network_send_packet(socket, buffer, buffer_tell(buffer))
			buffer_delete(buffer)
		}
		else
			server_mision_evento(msg, jugador)
	}
}