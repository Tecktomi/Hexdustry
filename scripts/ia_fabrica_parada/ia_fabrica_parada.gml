function ia_fabrica_parada(f, r){
	with control{
		var c, i, j, _tiene, _linea, _cola, _visitado, _clave, _taladro, _propia = (array_length(ia_nodos[f.index].procesos) = 1), _res = {fabrica : f, faltan : array_create(0, 0), lineas : array_create(0, array_create(0, 0))}
		for(i = array_length(f.outputs) - 1; i >= 0 and not _propia; i--)
			_propia = tag_edificio_cinta[f.outputs[i].index] and (ia_grid_camino[# f.outputs[i].a, f.outputs[i].b] & (1 << r.rss)) != 0
		if not _propia or ia_fallo_horno(f.a, f.b, IA_FABRICA + f.index)
			return undefined
		var len_entradas_2 = array_length(r.entradas)
		for(i = 0; i < len_entradas_2; i++){
			_tiene = 0
			var len_entradas = array_length(r.entradas[i])
			for(j = 0; j < len_entradas; j++)
				_tiene += f.carga[r.entradas[i][j]]
			if _tiene < 2
				array_push(_res.faltan, i)
		}
		if array_length(_res.faltan) = 0
			return undefined
		var len_inputs = array_length(f.inputs)
		for(i = 0; i < len_inputs; i++){
			if not tag_edificio_cinta[f.inputs[i].index]
				continue
			#region Celdas de la línea si está seca
				_linea = array_create(0, 0)
				_cola = [f.inputs[i]]
				_visitado = {}
				while array_length(_cola) > 0{
					c = array_pop(_cola)
					_clave = string(c.a + c.b * xsize)
					if not is_undefined(_visitado[$ _clave])
						continue
					_visitado[$ _clave] = true
					_taladro = tag_edificio_taladro_continuo[c.index]
					if c.jugador != JUGADOR_IA or (_taladro ? ia_taladro_rss(c.a, c.b, c.dir, c.index) >= 0 : c.carga_total > 0) or (tag_edificio_cinta[c.index] and ia_grid_camino[# c.a, c.b] != 0){
						_linea = array_create(0, 0)
						break
					}
					if tag_edificio_cinta[c.index]
						array_push(_linea, c.a, c.b)
					else if not tag_edificio_tunel[c.index]
						continue
					for(j = array_length(c.inputs) - 1; j >= 0; j--)
						array_push(_cola, c.inputs[j])
				}
			#endregion
			if array_length(_linea) > 0
				array_push(_res.lineas, _linea)
		}
		return array_length(_res.lineas) >= array_length(_res.faltan) ? _res : undefined
	}
}