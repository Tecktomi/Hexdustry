function add_modulo(edificio = control.null_edificio, manual = false, _cheat = control.cheat){
	with control{
		var a = 0, b = 0, _jugador = edificio.jugador
		if edificio.modulo
			exit
		b = edificio_modulo_tier[edificio.index]
		if b = -1
			exit
		if (GRABANDO or online) and manual{
			server_set_instrucciones(edificio, cambio_edificio_modulo, {cheat : _cheat})
			if online and not servidor
				exit
		}
		if not _cheat
			for(a = array_length(modulo_precio_id[b]) - 1; a >= 0; a--)
				jugador_recursos[_jugador, modulo_precio_id[b, a]] -= modulo_precio_num[b, a]
		edificio.modulo = true
	}
}