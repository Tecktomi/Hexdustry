function accion_local(accion){
	with control{
		var buffer = -1
		if online
			exit
		if GRABANDO{
			buffer = buffer_create(6, buffer_grow, 1)
			buffer_write(buffer, buffer_u8, net_accion)
			buffer_write(buffer, buffer_u32, real(timer))
			buffer_write(buffer, buffer_u8, accion)
			server_send(buffer)
		}
		accion_activa[accion] = true
	}
}