function mover(edificio = control.null_edificio){
	with control{
		var index = 0, out = 0, a = 0, dir = 0, len = 0, i = 0, flag = false, temp_edificio = null_edificio
		if not edificio.emisor
			exit
		index = edificio.index
		if tag_edificio_cinta[index]
			return mover_light(edificio)
		temp_edificio = null_edificio
		dir = edificio.dir
		//Selección de recursos
		for(i = array_length(edificio_output_id[index]) - 1; i >= 0; i--){
			out = edificio_output_id[index, i]
			if edificio.carga_output[out] and edificio.carga[out] > 0{
				//Output selector
				if index = id_selector{
					if (edificio.carga_id = edificio.select xor edificio.mode)
						temp_edificio = mover_vecino(edificio, out, dir)
					else
						temp_edificio = mover_lateral(edificio, out)
					flag = (temp_edificio != null_edificio)
				}
				//Output overflow
				else if index = id_overflow{
					temp_edificio = edificio.mode ? mover_lateral(edificio, out) : mover_vecino(edificio, out, dir)
					if temp_edificio = null_edificio
						temp_edificio = edificio.mode ? mover_vecino(edificio, out, dir) : mover_lateral(edificio, out)
					flag = (temp_edificio != null_edificio)
				}
				//Output general
				else{
					len = array_length(edificio.outputs)
					for(a = 0; a < len; a++){
						temp_edificio = edificio.outputs[(edificio.output_index + a) mod len]
						if mover_check_light(out, temp_edificio){
							flag = true
							edificio.output_index = (edificio.output_index + a + 1) mod len
							break
						}
					}
				}
				if flag
					break
			}
		}
		//Movimiento de recursos
		if flag{
			mover_entregar(edificio, temp_edificio, out)
			if edificio.receptor or edificio.index = id_tunel_salida
				mover_in(edificio)
		}
		return flag
	}
}
