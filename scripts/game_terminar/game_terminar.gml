function game_terminar(motivo, destino = MENU_PRINCIPAL){
	with control{
		var a = 0
		if menu != MENU_JUEGO and menu != MENU_EDITOR_JUEGO
			return false
		if menu = MENU_EDITOR_JUEGO{
			array_pop(categoria_index_disponible)
			array_pop(categoria_nombre_disponible)
		}
		if motivo != fin_desconexion and win = 0 and not mapa_editado and not online
			save()
		if (win mod 10) = 2 and territorio_actual != -1{
			if territorio_actual = campanna_en_curso
				terminar_ataque()
			else if territorio_actual = campanna_defensa
				perder_territorio(territorio_actual)
		}
		if GRABANDO
			grabacion_end($"Grabaciones/grabacion_{day_format()}.rec")
		if motivo = fin_desconexion{
			online = false
			network_destroy(socket)
			server = -1
			servidor = false
			server_jugadores_nombre = array_create(MAX_JUGADORES, "")
		}
		else if online and not servidor{
			online = false
			server_jugador_irse()
			server_jugadores_nombre = array_create(MAX_JUGADORES, "")
		}
		if servidor
			server_cerrar()
		if motivo != fin_cerrar_juego{
			if destino != MENU_EDITOR
				clear_edificios()
			jugador = 2
			drones_propios = drones_jugador[jugador]
			win = 0
			clear_edit()
			build_index = -1
			pausa = 0
			menu = destino
			GRABANDO = false
			REPRODUCIENDO = false
			if destino = MENU_PRINCIPAL or destino = MENU_CAMPANNA
				reset_sesion()
		}
		audio_stop_sound(snd_rain)
		audio_stop_sound(snd_wind)
		clima_volumen = 0
		for(a = 0; a < SONIDOS_MAX; a++){
			volumen[a] = 0
			audio_pause_sound(sonido_id[a])
		}
		return true
	}
}