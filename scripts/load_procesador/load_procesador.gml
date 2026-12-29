function load_procesador(buffer, edificio = control.null_edificio){
	with control{
		var _version = buffer_read(buffer, buffer_u32)
		var size = 0, a = 0, size_2 = 0, b = 0, temp_array = array_create(0, 0)
		if _version < PROCESADOR_VERSION{
			show_debug_message(L.archivo_obsoleto)
			return false
		}
		size = real(buffer_read(buffer, buffer_u16))
		edificio.instruccion = array_create(size)
		for(a = 0; a < size; a++){
			size_2 = real(buffer_read(buffer, buffer_u8))
			temp_array = array_create(size_2)
			for(b = 0; b < size_2; b++){
				if buffer_read(buffer, buffer_bool)
					temp_array[b] = real(buffer_read(buffer, buffer_f64))
				else
					temp_array[b] = string(buffer_read(buffer, buffer_string))
			}
			edificio.instruccion[a] = temp_array
		}
		return true
	}
}