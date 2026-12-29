function server_mision_evento(msg, equipo){
	with control{
		var buffer = -1
		mision_evento(msg, equipo)
		if online or GRABANDO{
			buffer = buffer_create(6, buffer_grow, 1)
			buffer_write(buffer, buffer_u8, msg)
			buffer_write(buffer, buffer_u32, real(timer))
			buffer_write(buffer, buffer_u8, equipo)
			server_send(buffer)
		}
	}
}