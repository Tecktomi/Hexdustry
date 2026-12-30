var type = async_load[? "type"]
var buffer = -1, msg = 0, temp_socket = -1, reply = -1, slot = 0, _error = 0, player_name = ""
if type = network_type_data{
	buffer = async_load[? "buffer"]
    buffer_seek(buffer, buffer_seek_start, 0)
    msg = buffer_read(buffer, buffer_u8)
	if msg = net_hello{
		temp_socket = async_load[? "id"]
		player_name = string(buffer_read(buffer, buffer_string))
		//Detectar nombre utilizado
		if array_contains(server_jugadores_nombre, player_name){
			reply = buffer_create(2, buffer_grow, 1)
			buffer_write(reply, buffer_u8, net_error)
			buffer_write(reply, buffer_u8, net_error_nombre_usado)
			network_send_packet(temp_socket, reply, buffer_tell(reply))
			buffer_delete(reply)
		}
		else{
			slot = find_server_slot()
			if slot = -1{
				reply = buffer_create(2, buffer_grow, 1)
				buffer_write(reply, buffer_u8, net_error)
				buffer_write(reply, buffer_u8, net_error_server_lleno)
				network_send_packet(temp_socket, reply, buffer_tell(reply))
				buffer_delete(reply)
			}
			else if handle_hello(temp_socket, buffer, slot, player_name)
				server_jugadores[slot] = temp_socket
		}
	}
	else if msg = net_welcome
		handle_welcome(buffer)
	else if msg = net_construir
		handle_construir(buffer)
    else if msg = net_buscar_server{
		if servidor{
			reply = buffer_create(1, buffer_grow, 1)
			buffer_write(reply, buffer_u8, net_respuesta_buscar)
			network_send_udp(udp_socket, async_load[? "ip"], async_load[? "port"], reply, buffer_tell(reply))
			buffer_delete(reply)
		}
	}
	else if msg = net_respuesta_buscar{
		server_ip = async_load[? "ip"]
		server_buscando_lan = false
	}
	else if msg = net_timer
		handle_sync_timer(buffer)
	else if msg = net_mover_dron
		handle_mover_dron(buffer)
	else if msg = net_investigar
		handle_investigar(buffer)
	else if msg = net_jugador_unido
		handle_jugador_nuevo(buffer)
	else if msg = net_jugador_ido
		handle_jugador_ido(buffer)
	else if msg = net_jugador_eliminado
		handle_jugador_eliminado(buffer, L.server_jugador_ido)
	else if msg = net_server_break
		handle_server_break()
	else if msg = net_error{
		_error = buffer_read(buffer, buffer_u8)
		if _error = net_error_nombre_usado
			show_message(string(L.server_error_nombre, online_nombre))
		else if _error = net_error_server_lleno
			show_message(L.server_error_lleno)
	}
	else if msg = net_expulsado
		handle_jugador_eliminado(buffer, L.server_jugador_expulsado, L.server_expulsado)
	else if msg = net_timeout
		handle_jugador_eliminado(buffer, L.server_jugador_desconectado, L.server_desconectado)
	else if msg = net_heartbeat{
		handle_timeout(buffer)
		//Timeout jugadores
		if not servidor
			server_jugadores_timeout = [0]
	}
	else if msg = net_mensaje
		handle_mensaje(buffer)
	else if msg = net_set_instrucciones
		handle_set_instrucciones(buffer)
	else if msg = net_mision_movimiento or msg = net_mision_continuar
		handle_mision_evento(buffer, msg, async_load[? "id"])
}
