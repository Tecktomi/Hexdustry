function load_edificio(buffer, edificio = control.null_edificio){
	with control{
		var mask = buffer_read(buffer, buffer_u64), c = 0, temp_target_dron = U16_1, a = 0
		var _vida = 0, len = 0, _len = 0
		if mask & (1 << c++)
			edificio.select = real(buffer_read(buffer, buffer_f64))
		if mask & (1 << c++)
			edificio.mode = true
		if tag_edificio_seteable[edificio.index]
			set_edificio(edificio.mode, edificio.select, edificio,, true)
		if mask & (1 << c++) edificio.input_index = real(buffer_read(buffer, buffer_u8))
		if mask & (1 << c++) edificio.output_index = real(buffer_read(buffer, buffer_u8))
		edificio.proceso = (mask & (1 << c++)) ? real(buffer_read(buffer, buffer_f64)) : 0
		if mask & (1 << c++) edificio.start = true
		for(a = 0; a < rss_max; a++)
			if mask & (1 << c++){
				edificio.carga[a] = real(buffer_read(buffer, buffer_f64))
				edificio.carga_total += edificio.carga[a]
			}
		if mask & (1 << c++) edificio.carga_id = real(buffer_read(buffer, buffer_u8))
		edificio.fuel = (mask & (1 << c++)) ? real(buffer_read(buffer, buffer_f64)) : 0
		if mask & (1 << c++) edificio.waiting = true
		if mask & (1 << c++) edificio.idle = true
		if mask & (1 << c++) edificio.link = edificios_totales[real(buffer_read(buffer, buffer_u16))]
		if mask & (1 << c++){
			_vida = real(buffer_read(buffer, buffer_f64))
			herir_edificio(edificio_vida[edificio.index] - _vida, edificio, false)
			edificio.vida = _vida
		}
		if mask & (1 << c++) temp_target_dron = real(buffer_read(buffer, buffer_u16))
		if mask & (1 << c++) edificio.target_edificio = edificios_totales[real(buffer_read(buffer, buffer_u16))]
		change_flujo((mask & (1 << c++)) ? real(buffer_read(buffer, buffer_f64)) : 0, edificio)
		if mask & (1 << c++) edificio.flujo_consumo_max = real(buffer_read(buffer, buffer_f64))
		change_energia((mask & (1 << c++)) ? real(buffer_read(buffer, buffer_f64)) : 0, edificio)
		if mask & (1 << c++) edificio.energia_consumo_max = real(buffer_read(buffer, buffer_f64))
		if mask & (1 << c++) edificio.edificio_index = real(buffer_read(buffer, buffer_u16))
		if mask & (1 << c++) encender_luz(true, edificio)
		if mask & (1 << c++){
			len = real(buffer_read(buffer, buffer_u16))
			array_resize(edificio.procesador_link, 0)
			for(a = 0; a < len; a++)
				array_push(edificio.procesador_link, edificios_totales[real(buffer_read(buffer, buffer_u16))])
		}
		if mask & (1 << c++) edificio.eliminar = true
		if mask & (1 << c++) edificio.agregar = true
		if edificio.eliminar or edificio.agregar
			array_push(edificios_pendientes, edificio)
		if mask & (1 << c++) add_modulo(edificio,, true)
		if mask & (1 << c++) edificio.outputs_carga_index = real(buffer_read(buffer, buffer_u8))
		if mask & (1 << c++){
			array_disorder_push(edificios_fuego, edificio, ptre_fuego)
			edificio.fuego = real(buffer_read(buffer, buffer_u16))
		}
		if mask & (1 << c++) edificio.waiting_dron = true
		if mask & (1 << c++) change_flujo(real(buffer_read(buffer, buffer_f64)), edificio, edificio.flujo_2)
		//Datos específicos
		_len = real(buffer_read(buffer, buffer_u8))
		for(a = 0; a < _len; a++)
			edificio.variables[a] = buffer_read(buffer, buffer_bool) ? real(buffer_read(buffer, buffer_f64)) : string(buffer_read(buffer, buffer_string))
		if edificio.index = id_puerto_de_carga{
			_len = real(buffer_read(buffer, buffer_u8))
			for(a = 0; a < _len; a++){
				edificio.instruccion[a] = array_create(5, 0)
				for(c = 0; c < 5; c++)
					array_set(edificio.instruccion[a], c, real(buffer_read(buffer, buffer_u16)))
			}
		}
		if edificio.index = id_silo_de_misiles or tag_edificio_fabrica_drones[edificio.index]
			for(a = 0; a < 4; a++)
				edificio.array_real[a] = real(buffer_read(buffer, buffer_f64))
		if edificio.index = id_silo_de_misiles
			edificio.mode = (mask & 2) != 0
		return temp_target_dron
	}
}