function load_escenario_buffer(filename, _misiones = true, _edificios = true){
	with control{
		clear_edificios()
		var buffer = buffer_load(filename)
		if buffer = -1
			return ""
		var _version = buffer_read(buffer, buffer_u32)
		if _version != ESCENARIO_VERSION{
			show_debug_message($"ERROR AL ABRIR {filename}\nVersión del archivo: {_version}\nVersión del juego: {ESCENARIO_VERSION}")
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
			for(a = 0; a < rss_max; a++)
				carga_inicial[a] = real(buffer_read(buffer, buffer_u16))
			b = real(buffer_read(buffer, buffer_u64))
			c = real(buffer_read(buffer, buffer_u64))
			for(a = 0; a < 64; a++){
				array_set(mision_edificios, a, bool(b & (1 << a)))
				for(d = 0; d < EQUIPOS; d++)
					array_set(edificio_tecnologia[d], a, bool(c & (1 << a)))
			}
			b = real(buffer_read(buffer, buffer_u64))
			c = real(buffer_read(buffer, buffer_u64))
			for(a = 0; a < edificio_max - 64; a++){
				array_set(mision_edificios, a + 64, bool(b & (1 << a)))
				for(d = 0; d < EQUIPOS; d++)
					array_set(edificio_tecnologia[d], a + 64, bool(c & (1 << a)))
			}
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
				for(a = 0; a < array_length(misiones); a++){
					var mision = misiones[a]
					if ini_key_exists(IDIOMA_NAME[c], $"M{a} nombre")
						mision.nombre_idioma[c] = ini_read_string(IDIOMA_NAME[c], $"M{a} nombre", "")
					for(b = 0; b < array_length(mision.texto); b++)
						if ini_key_exists(IDIOMA_NAME[c], $"M{a} T{b}")
							array_set(mision.texto[b], c, ini_read_string(IDIOMA_NAME[c], $"M{a} T{b}", ""))
				}
			}
			ini_close()
		}
		return filename
	}
}