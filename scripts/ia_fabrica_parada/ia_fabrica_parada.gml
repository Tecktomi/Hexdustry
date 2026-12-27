function ia_fabrica_parada(f, r){
	with control{
		var c, i, j, k, l, m, _tiene, _linea, _cola, _visitado, _clave, _seca, _trae, _llega = 0, _propia = (array_length(ia_nodos[f.index].procesos) = 1), _res = {fabrica : f, faltan : array_create(0, 0), lineas : array_create(0, array_create(0, 0))}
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
				_seca = true
				_trae = 0
				while array_length(_cola) > 0{
					c = array_pop(_cola)
					_clave = string(c.a + c.b * xsize)
					if not is_undefined(_visitado[$ _clave])
						continue
					_visitado[$ _clave] = true
					if tag_edificio_taladro_continuo[c.index]{
						k = ia_taladro_rss(c.a, c.b, c.dir, c.index)
						if k >= 0
							_trae |= 1 << k
						continue
					}
					if tag_edificio_cinta[c.index]{
						array_push(_linea, c.a, c.b)
						if c.carga_total > 0
							_trae |= 1 << c.carga_id
						if ia_grid_camino[# c.a, c.b] != 0
							_seca = false
					}
					else if ia_es_industria[c.index]{
						_trae |= (ia_edificio_sale[c.index] >= 0) ? 1 << ia_edificio_sale[c.index] : -1
						continue
					}
					else if c.index = id_enrutador or c.index = id_selector
						_seca = false
					else if not tag_edificio_tunel[c.index]
						continue
					for(j = array_length(c.inputs) - 1; j >= 0; j--)
						array_push(_cola, c.inputs[j])
				}
			#endregion
			if _seca and _trae = 0
				array_push(_res.lineas, _linea)
			_llega |= _trae
		}
		var len_faltan = array_length(_res.faltan)
		if array_length(_res.lineas) >= len_faltan
			return _res
		#region Dar por muerta la que ya no puede recibir algo
			for(i = 0; i < len_faltan; i++){
				m = 0
				c = r.entradas[_res.faltan[i]]
				for(j = array_length(c) - 1; j >= 0; j--)
					m |= 1 << c[j]
				if (_llega & m) != 0
					continue
				for(j = array_length(ia_lineas) - 1; j >= 0; j--){
					l = ia_lineas[j]
					if (m & (1 << l.rss)) != 0 and not l.suministro and (array_length(l.activos) > 0 or (l.abierta and ia_taladros_quedan(l) > 0))
						break
				}
				if j >= 0
					continue
				array_resize(_res.lineas, 0)
				return _res
			}
		#endregion
		return undefined
	}
}