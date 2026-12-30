function ia_cuello_cintas(){
	with control{
		var i = 0, j = 0, k = 0, n = 0, e = null_edificio, o = null_edificio, _cola = array_concat(edificios_jugador_index[JUGADOR_IA, id_refineria_de_metales], [edificios_jugador_index[JUGADOR_IA, id_nucleo][0]]), _sigue = array_create(0, 0), _raiz = array_create(0, 0), _caudal = array_create(0, 0), _celdas = array_create(0, 0)
		var _marca = ia_nueva_marca(), _lenta = 1 / edificio_proceso[id_cinta_transportadora], _veloz = 1 / edificio_proceso[id_cinta_rapida], _valor = 0, _falta = 0, r = null_receta, _res = {puntos : 0, camino : array_create(0, 0)}
		var len = 0, len_2 = 0
		n = array_length(_cola)
		_sigue = array_create(n, 0)
		_raiz = array_create(n, 0)
		_caudal = array_create(n, 0)
		_celdas = array_create(n, 0)
		#region Recorrer la red desde el núcleo y las refinerías de metales
			for(i = 0; i < array_length(_cola); i++){
				e = _cola[i]
				len = array_length(e.inputs)
				for(j = 0; j < len; j++){
					o = e.inputs[j]
					if o.jugador != JUGADOR_IA
						continue
					if tag_camino_o_tunel[o.index]{
						if ia_visitas[# o.a, o.b] >= _marca
							continue
						ia_visitas[# o.a, o.b] = _marca
						array_push(_cola, o)
						array_push(_sigue, i)
						array_push(_raiz, (i < n) ? array_length(_cola) - 1 : _raiz[i])
						array_push(_caudal, 0)
						array_push(_celdas, 0)
					}
					else if edificio_proceso[o.index] > 0
						_caudal[i] += (tag_edificio_taladro_continuo[o.index] ? o.select : (o.index = id_taladro_de_explosion ? ia_rendimiento_uranio(o.a, o.b, o.dir) : (o.index = id_refineria_de_metales ? o.carga_max[idr_uranio_bruto] : 1))) / (edificio_proceso[o.index] * array_length(o.outputs))
				}
			}
		#endregion
		#region Sumar el caudal de cada celda y contar las cintas lentas desbordadas
			len = array_length(_cola)
			for(i = len - 1; i >= n; i--){
				e = _cola[i]
				_caudal[_sigue[i]] += min(_caudal[i], _veloz)
				if _caudal[i] > _lenta * IA_CAUDAL_MARGEN and tag_edificio_cinta[e.index] and not tag_edificio_cinta_veloz[e.index]
					_celdas[_raiz[i]] += (tag_edificio_cinta_reforzada[e.index] and not ia_desbloqueado(id_cinta_rapida_reforzada)) ? -infinity : 1
			}
		#endregion
		#region Elegir la línea que más gana
			k = 0
			len_2 = array_length(ia_recetas)
			for(i = n; i < len and _raiz[i] = i; i++){
				if _celdas[i] <= 0
					continue
				_falta = (ia_nuclear and (_sigue[i] < n - 1 or ia_grid_camino[# _cola[i].a, _cola[i].b] & (1 << idr_uranio_enriquecido)))
				for(j = 0; j < len_2; j++){
					r = ia_recetas[j]
					if ia_grid_camino[# _cola[i].a, _cola[i].b] & (1 << r.rss)
						_falta = max(_falta, ia_falta(r))
				}
				_valor = IA_PUNTOS_CINTAS * min(1, _falta) * min(1, (min(_caudal[i], _veloz) - _lenta) / (_lenta * IA_CAUDAL_GANANCIA))
				if _valor > _res.puntos{
					_res.puntos = _valor
					k = i
				}
			}
			for(i = k; i < len and k > 0; i++){
				e = _cola[i]
				if _raiz[i] = k and _caudal[i] > _lenta * IA_CAUDAL_MARGEN and tag_edificio_cinta[e.index] and not tag_edificio_cinta_veloz[e.index]
					array_push(_res.camino, e.a, e.b)
			}
		#endregion
		return _res
	}
}
