function save_edificio(buffer, edificio = control.null_edificio){
	with control{
		var mask = 0, c = 0, a = 0
		var len = 0
		mask |= distinto_exacto(edificio.select, -1) << c++
		mask |= (edificio.mode) << c++
		mask |= (edificio.input_index != 0) << c++
		mask |= (edificio.output_index != 0) << c++
		mask |= distinto_exacto(edificio.proceso) << c++
		mask |= edificio.start << c++
		for(a = 0; a < rss_max; a++)
			mask |= distinto_exacto(edificio.carga[a]) << c++
		mask |= (edificio.carga_id != 0) << c++
		mask |= distinto_exacto(edificio.fuel) << c++
		mask |= edificio.waiting << c++
		mask |= edificio.idle << c++
		mask |= (edificio.link != null_edificio and edificio.link.punteros[ptre_total] != -1) << c++
		mask |= distinto_exacto(edificio.vida, edificio_vida[edificio.index]) << c++
		mask |= (edificio.target != null_dron and edificio.target.punteros[ptrd_total] != -1) << c++
		mask |= (edificio.target_edificio != null_edificio and edificio.target_edificio.punteros[ptre_total] != -1) << c++
		mask |= distinto_exacto(edificio.flujo_consumo) << c++
		mask |= distinto_exacto(edificio.flujo_consumo_max) << c++
		mask |= distinto_exacto(edificio.energia_consumo) << c++
		mask |= distinto_exacto(edificio.energia_consumo_max) << c++
		mask |= (edificio.edificio_index != 0) << c++
		mask |= edificio.luz << c++
		mask |= (array_length(edificio.procesador_link) > 0) << c++
		mask |= edificio.eliminar << c++
		mask |= edificio.agregar << c++
		mask |= edificio.modulo << c++
		mask |= (edificio.outputs_carga_index != 0) << c++
		mask |= (edificio.fuego != 0) << c++
		mask |= edificio.waiting_dron << c++
		mask |= distinto_exacto(edificio.flujo_2_consumo) << c++
		buffer_write(buffer, buffer_u64, mask)
		c = 0
		//DEMASK
		if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.select))
		c++
		if mask & (1 << c++) buffer_write(buffer, buffer_u8, real(edificio.input_index))
		if mask & (1 << c++) buffer_write(buffer, buffer_u8, real(edificio.output_index))
		if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.proceso))
		c++
		for(a = 0; a < rss_max; a++)
			if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.carga[a]))
		if mask & (1 << c++) buffer_write(buffer, buffer_u8, real(edificio.carga_id))
		if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.fuel))
		c++
		c++
		if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(edificio.link.punteros[ptre_total]))
		if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.vida))
		if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(edificio.target.punteros[ptrd_total]))
		if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(edificio.target_edificio.punteros[ptre_total]))
		if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.flujo_consumo))
		if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.flujo_consumo_max))
		if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.energia_consumo))
		if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.energia_consumo_max))
		if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(edificio.edificio_index))
		c++
		if mask & (1 << c++){
			for(a = array_length(edificio.procesador_link) - 1; a >= 0; a--)
				if edificio.procesador_link[a] = null_edificio or edificio.procesador_link[a].punteros[ptre_total] = -1
					array_delete(edificio.procesador_link, a, 1)
			len = array_length(edificio.procesador_link)
			buffer_write(buffer, buffer_u16, real(len))
			for(a = 0; a < len; a++)
				buffer_write(buffer, buffer_u16, real(edificio.procesador_link[a].punteros[ptre_total]))
		}
		c++
		c++
		c++
		if mask & (1 << c++) buffer_write(buffer, buffer_u8, real(edificio.outputs_carga_index))
		if mask & (1 << c++) buffer_write(buffer, buffer_u16, real(edificio.fuego))
		c++
		if mask & (1 << c++) buffer_write(buffer, buffer_f64, real(edificio.flujo_2_consumo))
		//Datos específicos
		len = array_length(edificio.variables)
		buffer_write(buffer, buffer_u8, len)
		for(a = 0; a < len; a++){
			buffer_write(buffer, buffer_bool, is_numeric(edificio.variables[a]))
			if is_numeric(edificio.variables[a])
				buffer_write(buffer, buffer_f64, real(edificio.variables[a]))
			else
				buffer_write(buffer, buffer_string, string(edificio.variables[a]))
		}
		if edificio.index = id_puerto_de_carga{
			len = array_length(edificio.instruccion)
			buffer_write(buffer, buffer_u8, len)
			for(a = 0; a < len; a++)
				for(c = 0; c < 5; c++)
					buffer_write(buffer, buffer_u16, real(edificio.instruccion[a, c]))
		}
		if edificio.index = id_silo_de_misiles or tag_edificio_fabrica_drones[edificio.index]
			for(a = 0; a < 4; a++)
				buffer_write(buffer, buffer_f64, a < array_length(edificio.array_real) ? real(edificio.array_real[a]) : 0)
	}
}
