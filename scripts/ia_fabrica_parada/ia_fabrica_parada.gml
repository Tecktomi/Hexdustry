function ia_fabrica_parada(f, r){
	with control{
		var c = null_edificio, i = 0, j = 0, k = 0, l = null_linea, m = 0, _tiene = 0, _linea = array_create(0, 0), _cola = array_create(0, null_edificio), _visitado = {}, _clave = "", _seca = false, _trae = 0, _llega = 0, _dron = (r.rss < 0), _propia = _dron or (array_length(ia_nodos[f.index].procesos) = 1), _res = {fabrica : f, faltan : array_create(0, 0), lineas : array_create(0, array_create(0, 0))}
		var len = 0, len_2 = 0, _filtro = 0, _previo = 0, _filtros = array_create(0, 0), _procesos = array_create(0, null_proceso)
		var _cambios = array_create(0, array_create(0, 0)), _entradas = array_create(0, 0)
		for(i = array_length(f.outputs) - 1; i >= 0 and not _propia; i--)
			_propia = tag_edificio_cinta[f.outputs[i].index] and (ia_grid_camino[# f.outputs[i].a, f.outputs[i].b] & (1 << r.rss)) != 0
		#region Descartar la que está haciendo otro producto
			_cambios = _dron ? undefined : ia_transformaciones[f.index]
			for(i = is_undefined(_cambios) ? -1 : array_length(_cambios) - 1; i >= 0 and _propia; i--)
				_propia = (_cambios[i][1] = r.rss or (f.carga[_cambios[i][0]] = 0 and f.carga[_cambios[i][1]] = 0))
		#endregion
		_propia = _propia or ia_con_mula(1, f.a, f.b, [r.rss])
		if not _propia or ia_fallo_horno(f.a, f.b, IA_FABRICA + f.index)
			return undefined
		len = array_length(r.entradas)
		for(i = 0; i < len; i++){
			_tiene = 0
			len_2 = array_length(r.entradas[i])
			for(j = 0; j < len_2; j++)
				_tiene += f.carga[r.entradas[i][j]]
			if _tiene < (_dron ? equipo_dron_precio_num[JUGADOR_IA][f.select, i] : 2) and not ia_con_mula(3, f.a, f.b, r.entradas[i])
				array_push(_res.faltan, i)
		}
		if array_length(_res.faltan) = 0
			return undefined
		len = array_length(f.inputs)
		for(i = 0; i < len; i++){
			#region Celdas de la línea si está seca
				_linea = array_create(0, 0)
				_cola = [f.inputs[i]]
				_filtros = [-1]
				_visitado = {}
				_seca = true
				_trae = 0
				while array_length(_cola) > 0{
					c = array_pop(_cola)
					_filtro = array_pop(_filtros)
					_clave = string(c.a + c.b * xsize)
					_previo = _visitado[$ _clave] ?? 0
					if (_filtro & ~_previo) = 0
						continue
					_visitado[$ _clave] = _previo | _filtro
					if tag_edificio_taladro_continuo[c.index] or c.index = id_triturador{
						k = ia_sale(c)
						if k >= 0
							_trae |= (1 << k) & _filtro
						continue
					}
					if tag_edificio_cinta[c.index]{
						if _previo = 0
							array_push(_linea, c.a, c.b)
						if c.carga_total > 0
							_trae |= (1 << c.carga_id) & _filtro
						if ia_grid_camino[# c.a, c.b] != 0
							_seca = false
					}
					else if ia_es_industria[c.index]{
						_procesos = ia_nodos[c.index].procesos
						for(j = array_length(_procesos) - 1; j >= 0; j--)
							for(k = array_length(_procesos[j].da) - 1; k >= 0; k--)
								_trae |= (1 << _procesos[j].da[k]) & _filtro
						continue
					}
					else if c.index = id_enrutador or tag_edificio_desvio[c.index]{
						_seca = false
						k = ia_grid_camino[# c.a, c.b]
						if c.index = id_enrutador and k != 0 and (k & (k - 1)) = 0
							_filtro &= k
					}
					else if not tag_edificio_tunel[c.index]
						continue
					for(j = array_length(c.inputs) - 1; j >= 0; j--){
						array_push(_cola, c.inputs[j])
						array_push(_filtros, _filtro)
					}
				}
			#endregion
			if _seca and _trae = 0 and array_length(_linea) > 0
				array_push(_res.lineas, _linea)
			_llega |= _trae
		}
		len = array_length(_res.faltan)
		if array_length(_res.lineas) >= len
			return _res
		#region Dar por muerta la que ya no puede recibir algo
			for(i = 0; i < len; i++){
				m = 0
				_entradas = r.entradas[_res.faltan[i]]
				for(j = array_length(_entradas) - 1; j >= 0; j--)
					m |= 1 << _entradas[j]
				if (_llega & m) != 0
					continue
				for(j = _dron ? -1 : array_length(ia_lineas) - 1; j >= 0; j--){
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