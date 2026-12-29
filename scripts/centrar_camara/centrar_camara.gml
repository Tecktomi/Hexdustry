function centrar_camara(){
	with control{
		var e = null_edificio
		if array_length(edificios_jugador_index[jugador, id_nucleo]) = 0
			exit
		e = edificios_jugador_index[jugador, id_nucleo][0]
		zoom = 1
		zooming = 1
		camx = clamp(e.a * 48 - room_width / 2, 0, xsize * 48 - room_width)
		camy = clamp(e.b * 14 - room_height / 2, 0, ysize * 14 - room_height)
	}
}
