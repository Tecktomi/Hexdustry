function load_escenario_buffer(filename, _misiones = true, _edificios = true){
	with control{
		var buffer = -1, _version = 0, prev_xsize = 0, prev_ysize = 0, seek_config = 0, a = 0, b = 0, c = 0, _len = 0, len = 0, index = 0, dir = 0, _jugador = 0
		var _liquido = 0, select = 0, len_2 = 0, mode = false, _lang = "", edificio = null_edificio, mision = null_mision
		clear_edificios()
		buffer = buffer_load(filename)
		if buffer = -1
			return ""
		_version = buffer_read(buffer, buffer_u32)
		if _version != ESCENARIO_VERSION{
			show_message($"ERROR AL ABRIR {filename}\nVersión del archivo: {_version}\nVersión del juego: {ESCENARIO_VERSION}")
			buffer_delete(buffer)
			return ""
		}
		//Variables globales
		prev_xsize = xsize
		prev_ysize = ysize
		xsize = real(buffer_read(buffer, buffer_u16))
		ysize = real(buffer_read(buffer, buffer_u16))
		if prev_xsize != xsize or prev_ysize != ysize
			set_grid_size()
		spawn_x = real(buffer_read(buffer, buffer_u16))
		spawn_y = real(buffer_read(buffer, buffer_u16))
		bioma = real(buffer_read(buffer, buffer_u8))
		//Config
		seek_config = real(buffer_read(buffer, buffer_u32))
		if _misiones{
			carga_inicial = array_create(rss_max, 0)
			_len = real(buffer_read(buffer, buffer_u8))
			for(a = 0; a < _len; a++)
				carga_inicial[a] = real(buffer_read(buffer, buffer_u16))
			cargar_bits(buffer, mision_edificios, edificio_tecnologia[0])
			for(a = 1; a < EQUIPOS; a++)
				array_copy(edificio_tecnologia[a], 0, edificio_tecnologia[0], 0, edificio_max)
			categorias_disponibles()
			oleadas = bool(buffer_read(buffer, buffer_bool))
			oleadas_tiempo = real(buffer_read(buffer, buffer_u16))
			oleadas_tiempo_primera = real(buffer_read(buffer, buffer_u16))
			multiplicador_vida_enemigos = real(buffer_read(buffer, buffer_u16))
			load_mision(buffer)
		}
		else
			buffer_seek(buffer, buffer_seek_start, seek_config)
		//Terreno
		for(a = 0; a < xsize; a++)
			for(b = 0; b < ysize; b++){
				terreno[# a, b] = real(buffer_read(buffer, buffer_u8))
				ore[# a, b] = real(buffer_read(buffer, buffer_s8))
				if ore[# a, b] >= 0
					ore_amount[# a, b] = real(buffer_read(buffer, buffer_u16))
			}
		//Edificios
		if _edificios{
			len = real(buffer_read(buffer, buffer_u16))
			repeat(len){
				index = real(buffer_read(buffer, buffer_u8))
				dir = real(buffer_read(buffer, buffer_u8))
				a = real(buffer_read(buffer, buffer_u16))
				b = real(buffer_read(buffer, buffer_u16))
				_jugador = real(buffer_read(buffer, buffer_u8))
				if tag_edificio_tuberia[index]{
					_liquido = real(buffer_read(buffer, buffer_s8))
					liquido_choose_array = array_create(2, _liquido)
					liquido_choose = 0
				}
				edificio = add_edificio(index, dir, a, b, _jugador)
				if tag_edificio_seteable[index]{
					mode = bool(buffer_read(buffer, buffer_bool))
					select = real(buffer_read(buffer, buffer_f64))
					set_edificio(mode, select, edificio)
				}
			}
		}
		buffer_delete(buffer)
		clear_olas()
		for(a = 0; a < chunk_xsize; a++)
			for(b = 0; b < chunk_ysize; b++)
				update_background(CHUNK_WIDTH * a, CHUNK_HEIGHT * b)
		centrar_camara()
		_lang = string_copy(filename, 1, string_last_pos(".", filename) - 1) + ".lang"
		if file_exists(_lang){
			ini_open(_lang)
			for(c = 0; c < IDIOMAS; c++){
				if ini_key_exists(IDIOMA_NAME[c], "Victoria")
					mision_texto_victoria_idioma[c] = ini_read_string(IDIOMA_NAME[c], "Victoria", "")
				len = array_length(misiones)
				for(a = 0; a < len; a++){
					mision = misiones[a]
					if ini_key_exists(IDIOMA_NAME[c], $"M{a} nombre")
						mision.nombre_idioma[c] = ini_read_string(IDIOMA_NAME[c], $"M{a} nombre", "")
					len_2 = array_length(mision.texto)
					for(b = 0; b < len_2; b++)
						if ini_key_exists(IDIOMA_NAME[c], $"M{a} T{b}")
							array_set(mision.texto[b], c, ini_read_string(IDIOMA_NAME[c], $"M{a} T{b}", ""))
				}
			}
			ini_close()
		}
		return filename
	}
}