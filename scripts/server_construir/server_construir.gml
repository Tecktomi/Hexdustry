function server_construir(index, dir, a, b, _cheat = control.cheat, _jugador = jugador){
	with control{
		var buffer = buffer_create(13, buffer_grow, 1)
		buffer_write(buffer, buffer_u8, net_construir)
		buffer_write(buffer, buffer_u32, real(timer))
		buffer_write(buffer, buffer_u8, real(index))
		if tag_edificio_tunel[index]{
			buffer_write(buffer, buffer_bool, build_able)
			buffer_write(buffer, buffer_u16, build_target.a)
			buffer_write(buffer, buffer_u16, build_target.b)
		}
		else if tag_edificio_tuberia[index]
			buffer_write(buffer, buffer_s8, array_length(liquido_choose_array) > 1 ? liquido_choose_array[liquido_choose] : -1)
		buffer_write(buffer, buffer_u8, real(dir mod 6))
		buffer_write(buffer, buffer_u16, real(a))
		buffer_write(buffer, buffer_u16, real(b))
		buffer_write(buffer, buffer_bool, bool(_cheat))
		buffer_write(buffer, buffer_u8, _jugador)
		server_send(buffer)
	}
}