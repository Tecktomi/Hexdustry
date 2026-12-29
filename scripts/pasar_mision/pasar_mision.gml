function pasar_mision(equipo = -1){
	with control{
		var _medalla = 0
		if modo_misiones and mision_actual >= 0{
			add_mision()
			mision_actual--
			misiones_pasadas++
		}
		if ++mision_actual >= array_length(misiones){
			mision_actual = -1
			if win = 0
				win = (online and server_pvp and equipo >= 2 and equipo != jugador) ? 2 : 1
			if mapa >= 0 and dificultad >= 0{
				_medalla = irandom_range(99, 999) * (12092000 + (mapa + 1) * (dificultad + 10)) + 1
				if win = 1{
					ini_open("settings.ini")
					ini_write_real("Medallas", $"{mapa},{dificultad}", _medalla)
					array_set(medallas[mapa], dificultad, true)
					ini_close()
				}
			}
		}
		else{
			mision_counter = array_create(EQUIPOS, 0)
			mision = misiones[mision_actual]
			mision_text = 0
			if mision.tiempo > 0
				mision_current_tiempo = 60 * mision.tiempo + (mision.camera_move ? 60 : 0)
			if mision.switch_oleadas
				oleadas = not oleadas
			if mision.camera_move{
				mision_camara_step = 60
				mision_camera_x_start = camx
				mision_camera_y_start = camy
			}
		}
	}
}