function save_escenario_buffer(filename){
	with control{
		var len_edi = array_length(edificios_totales), len_mis = array_length(misiones)
		var buffer = buffer_create(1024, buffer_grow, 1)
		buffer_write(buffer, buffer_u32, ESCENARIO_VERSION)
		//Variables globales
		buffer_write(buffer, buffer_u16, xsize)
		buffer_write(buffer, buffer_u16, ysize)
		buffer_write(buffer, buffer_u16, spawn_x)
		buffer_write(buffer, buffer_u16, spawn_y)
		buffer_write(buffer, buffer_u8, bioma)
		//Config
		var seek_config = buffer_tell(buffer), a, b, c
		buffer_write(buffer, buffer_u32, 0) //Placeholder
		for(a = 0; a < rss_max; a++)
			buffer_write(buffer, buffer_u16, carga_inicial[a])
		b = 0
		c = 0
		for(a = 0; a < 64; a++){
			b += mision_edificios[a] * (1 << a)
			c += edificio_tecnologia[jugador, a]  * (1 << a)
		}
		buffer_write(buffer, buffer_u64, b)
		buffer_write(buffer, buffer_u64, c)
		b = 0
		c = 0
		for(a = 0; a < edificio_max - 64; a++){
			b += mision_edificios[a + 64] * (1 << a)
			c += edificio_tecnologia[jugador, a + 64]  * (1 << a)
		}
		buffer_write(buffer, buffer_u64, b)
		buffer_write(buffer, buffer_u64, c)
		buffer_write(buffer, buffer_bool, oleadas)
		buffer_write(buffer, buffer_u16, oleadas_tiempo)
		buffer_write(buffer, buffer_u16, oleadas_tiempo_primera)
		buffer_write(buffer, buffer_u16, multiplicador_vida_enemigos)
		//Misiones
		save_mision(buffer)
		var seek_config_end = buffer_tell(buffer)
		buffer_seek(buffer, buffer_seek_start, seek_config)
		buffer_write(buffer, buffer_u32, seek_config_end)
		buffer_seek(buffer, buffer_seek_start, seek_config_end)
		//Terreno
		for(a = 0; a < xsize; a++)
			for(b = 0; b < ysize; b++){
				buffer_write(buffer, buffer_u8, terreno[# a, b])
				buffer_write(buffer, buffer_s8, ore[# a, b])
				if ore[# a, b] >= 0
					buffer_write(buffer, buffer_u16, ore_amount[# a, b])
			}
		//Edificios
		buffer_write(buffer, buffer_u16, len_edi)
		for(a = 0; a < len_edi; a++){
			var edificio = edificios_totales[a]
			buffer_write(buffer, buffer_u8, edificio.index)
			buffer_write(buffer, buffer_u8, edificio.dir)
			buffer_write(buffer, buffer_u16, edificio.a)
			buffer_write(buffer, buffer_u16, edificio.b)
			buffer_write(buffer, buffer_u8, edificio.jugador)
			if tag_edificio_tuberia[edificio.index]
				buffer_write(buffer, buffer_s8, real(edificio.flujo.liquido))
			if tag_edificio_seteable[edificio.index]{
				buffer_write(buffer, buffer_bool, edificio.mode)
				buffer_write(buffer, buffer_f64, edificio.select)
			}
		}
		buffer_save(buffer, filename)
		buffer_delete(buffer)
		//Minimapa
		filename = file_format(filename)
		b = array_get_index(save_files, $"{filename}.txt")
		var temp_sprite = minimapa()
		sprite_save(temp_sprite, 0, $"Scenarios/{filename}.png")
		if b = -1{
			array_push(save_files, $"{filename}.txt")
			array_push(save_files_png, temp_sprite)
		}
		else{
			if save_files_png[b] != spr_null_image
				sprite_delete(save_files_png[b])
			save_files_png[b] = temp_sprite
		}
		file_delete($"Scenarios/{filename}.lang")
		ini_open($"Scenarios/{filename}.lang")
		for(c = 0; c < IDIOMAS; c++){
			ini_write_string(IDIOMA_NAME[c], "Victoria", mision_texto_victoria_idioma[c])
			for(a = 0; a < len_mis; a++){
				var mision = misiones[a]
				ini_write_string(IDIOMA_NAME[c], $"M{a} nombre", mision.nombre_idioma[c])
				for(b = 0; b < array_length(mision.texto); b++)
					ini_write_string(IDIOMA_NAME[c], $"M{a} T{b}", mision.texto[b, c])
			}
		}
		ini_close()
	}
}