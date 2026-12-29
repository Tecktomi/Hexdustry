function handle_hello(socket, buffer, slot, player_name){
	with control{
		var new_nucleo_x = 0, new_nucleo_y = 0, tries = 0, reply = -1, limite = 0, buffer_2 = -1, i = 0
		online = true
		#region Crear núcleo PvP
			if server_pvp{
				do{
					new_nucleo_x = irandom_range(10, xsize - 11)
					new_nucleo_y = irandom_range(10, ysize - 11)
				}
				until (far_from_nucleus(new_nucleo_x, new_nucleo_y) and check_colision(new_nucleo_x, new_nucleo_y, id_nucleo, 0)) or tries++ = 100
				if tries >= 100{
					reply = buffer_create(1, buffer_grow, 1)
					buffer_write(reply, buffer_u8, net_error)
					buffer_write(reply, buffer_u8, net_error_server_lleno)
					network_send_packet(socket, reply, buffer_tell(reply))
					buffer_delete(reply)
					return false
				}
				construir(id_nucleo, 0, new_nucleo_x, new_nucleo_y, true, true, slot + 2)
			}
		#endregion
		array_push(chat, string(L.server_jugador_unido, player_name))
		array_push(chat_time, image_index)
		server_jugadores_nombre[slot] = player_name
		server_jugadores_timeout[slot] = -TIMEOUT_GRACIA_UNION
		limite = calcular_equipo_limite(slot)
		jugador_unido(slot, limite)
		buffer_2 = buffer_create(2, buffer_grow, 1)
		buffer_write(buffer_2, buffer_u8, net_jugador_unido)
		buffer_write(buffer_2, buffer_u32, real(timer))
		buffer_write(buffer_2, buffer_string, player_name)
		buffer_write(buffer_2, buffer_u8, slot)
		buffer_write(buffer_2, buffer_u8, limite)
		server_broadcast_buffer(buffer_2)
		buffer_delete(buffer_2)
		#region Reply
			reply = buffer_create(1024, buffer_grow, 1)
			buffer_write(reply, buffer_u8, net_welcome)
			buffer_write(reply, buffer_bool, server_pvp)
			buffer_write(reply, buffer_bool, cheat)
			buffer_write(reply, buffer_u8, slot)
			save_game_buffer(reply)
			if server_pvp{
				buffer_write(reply, buffer_u16, new_nucleo_x)
				buffer_write(reply, buffer_u16, new_nucleo_y)
			}
			for(i = 0; i < MAX_JUGADORES; i++)
				buffer_write(reply, buffer_string, server_jugadores_nombre[i])
			network_send_packet(socket, reply, buffer_tell(reply))
			buffer_delete(reply)
		#endregion
		return true
	}
}