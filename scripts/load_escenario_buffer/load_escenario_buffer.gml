function load_escenario_buffer(filename, _misiones = true, _edificios = true){
	with control{
		clear_edificios()
		var buffer = buffer_load(filename)
		if buffer = -1
			return ""
		var _version = buffer_read(buffer, buffer_u32)
		if _version != ESCENARIO_VERSION{
			show_message($"ERROR AL ABRIR {filename}\nVersión del archivo: {_version}\nVersión del juego: {ESCENARIO_VERSION}")
			buffer_delete(buffer)
			return ""
		}
		//Variables globales
		var prev_xsize = xsize, prev_ysize = ysize
		xsize = real(buffer_read(buffer, buffer_u16))
		ysize = real(buffer_read(buffer, buffer_u16))
		if prev_xsize != xsize or prev_ysize != ysize
			set_grid_size()
		spawn_x = real(buffer_read(buffer, buffer_u16))
		spawn_y = real(buffer_read(buffer, buffer_u16))
		bioma = real(buffer_read(buffer, buffer_u8))
		//Config
		var seek_config = real(buffer_read(buffer, buffer_u32)), a, b, c, d
		if _misiones{
			carga_inicial = array_create(rss_max, 0)
			var _len = real(buffer_read(buffer, buffer_u8))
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
			var len_edi = real(buffer_read(buffer, buffer_u16))
			repeat(len_edi){
				var index = real(buffer_read(buffer, buffer_u8))
				var dir = real(buffer_read(buffer, buffer_u8))
				a = real(buffer_read(buffer, buffer_u16))
				b = real(buffer_read(buffer, buffer_u16))
				var _jugador = real(buffer_read(buffer, buffer_u8))
				if tag_edificio_tuberia[index]{
					var _liquido = real(buffer_read(buffer, buffer_s8))
					liquido_choose_array = array_create(2, _liquido)
					liquido_choose = 0
				}
				var edificio = add_edificio(index, dir, a, b, _jugador)
				if tag_edificio_seteable[index]{
					var mode = bool(buffer_read(buffer, buffer_bool))
					var select = real(buffer_read(buffer, buffer_f64))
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
		var _lang = string_copy(filename, 1, string_last_pos(".", filename) - 1) + ".lang"
		if file_exists(_lang){
			ini_open(_lang)
			for(c = 0; c < IDIOMAS; c++){
				if ini_key_exists(IDIOMA_NAME[c], "Victoria")
					mision_texto_victoria_idioma[c] = ini_read_string(IDIOMA_NAME[c], "Victoria", "")
				var len_misiones = array_length(misiones)
				for(a = 0; a < len_misiones; a++){
					var mision = misiones[a]
					if ini_key_exists(IDIOMA_NAME[c], $"M{a} nombre")
						mision.nombre_idioma[c] = ini_read_string(IDIOMA_NAME[c], $"M{a} nombre", "")
					var len_texto = array_length(mision.texto)
					for(b = 0; b < len_texto; b++)
						if ini_key_exists(IDIOMA_NAME[c], $"M{a} T{b}")
							array_set(mision.texto[b], c, ini_read_string(IDIOMA_NAME[c], $"M{a} T{b}", ""))
				}
			}
			ini_close()
		}
		return filename
	}
}