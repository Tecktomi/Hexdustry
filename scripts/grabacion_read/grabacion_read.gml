function grabacion_read(){
	with control{
		var _xsize = 0, _ysize = 0, a = 0, len = 0
		grabacion_size = buffer_get_size(buffer_grabacion)
		buffer_seek(buffer_grabacion, buffer_seek_start, 0)
		if grabacion_size < 4 or buffer_read(buffer_grabacion, buffer_u32) != GRABACION_VERSION{
			show_message(L.archivo_obsoleto)
			return false
		}
		REPRODUCIENDO = true
		GRABANDO = false
		servidor = false
		online = false
		sim_seed[0] = buffer_read(buffer_grabacion, buffer_u32)
		mapa = buffer_read(buffer_grabacion, buffer_s8)
		if mapa < 0{
			seed = buffer_read(buffer_grabacion, buffer_u32)
			biome_seed = buffer_read(buffer_grabacion, buffer_s8)
			mapa_recursos = buffer_read(buffer_grabacion, buffer_u16)
			_xsize = buffer_read(buffer_grabacion, buffer_u16)
			_ysize = buffer_read(buffer_grabacion, buffer_u16)
			if _xsize != xsize or _ysize != ysize{
				xsize = _xsize
				ysize = _ysize
				set_grid_size()
			}
		}
		tutorial = buffer_read(buffer_grabacion, buffer_u8)
		oleadas = buffer_read(buffer_grabacion, buffer_u8)
		oleadas_tiempo = buffer_read(buffer_grabacion, buffer_u32)
		oleadas_tiempo_primera = buffer_read(buffer_grabacion, buffer_u32)
		multiplicador_vida_enemigos = buffer_read(buffer_grabacion, buffer_f64)
		dificultad = buffer_read(buffer_grabacion, buffer_s8)
		ia_dificultad = ia_dificultades[buffer_read(buffer_grabacion, buffer_u8)]
		permitir_nuclear = buffer_read(buffer_grabacion, buffer_bool)
		tecnologia = buffer_read(buffer_grabacion, buffer_bool)
		tecnologia_precio_multiplicador = buffer_read(buffer_grabacion, buffer_f64)
		game_mode = buffer_read(buffer_grabacion, buffer_u8)
		modo_misiones = (game_mode = GAMEMODE_MISIONES)
		len = buffer_read(buffer_grabacion, buffer_u8)
		misiones = array_create(0, null_mision)
		for(a = 0; a < len; a++){
			array_push(misiones, def_mision())
			misiones[a].objetivo = buffer_read(buffer_grabacion, buffer_u8)
			misiones[a].target_id = buffer_read(buffer_grabacion, buffer_u16)
			misiones[a].target_num = buffer_read(buffer_grabacion, buffer_u32)
			misiones[a].tiempo = buffer_read(buffer_grabacion, buffer_u16)
			misiones[a].tiempo_victoria = buffer_read(buffer_grabacion, buffer_bool)
			misiones[a].tiempo_show = buffer_read(buffer_grabacion, buffer_bool)
		}
		clima_change = buffer_read(buffer_grabacion, buffer_u64)
		ia_personalidad = ia_personalidades[buffer_read(buffer_grabacion, buffer_u8)]
		grabacion_pos = buffer_tell(buffer_grabacion)
		return true
	}
}