function ia_plan_central(_pide, _a, _b, _tiles_usados){
	with control{
		var _inicio = array_length(ia_build_queue), _copia, _carbon, _obra, _cands, _ok, _centro, i, q, c
		if not ia_desbloqueado(id_turbina) or not ia_desbloqueado(id_bomba_hidraulica) or not ia_desbloqueado(id_enrutador)
			return false
		if _pide < IA_ENERGIA_CENTRAL{
			#region Comprobar que sobra para otra turbina
				for(i = 0; i < array_length(edificio_precio_id[id_turbina]); i++)
					if jugador_recursos[JUGADOR_IA, edificio_precio_id[id_turbina, i]] < IA_CENTRAL_RESERVA * edificio_precio_num[id_turbina, i]
						return false
			#endregion
		}
		_copia = ds_grid_create(xsize, ysize)
		ds_grid_copy(_copia, _tiles_usados)
		#region Buscar combustible
			_ok = false
			if ia_en_linea([idr_compuesto_incendiario]){
				ds_grid_clear(usable_grid_real, infinity)
				_carbon = ia_camino_recurso(_a, _b, [idr_compuesto_incendiario], usable_grid_real, IA_HORNO_DISTANCIA, _tiles_usados, [_a, _b])
				_ok = _carbon.done
			}
			if not _ok{
				_carbon = ia_find_rss(ido_carbon, _tiles_usados, false, [_a, _b])
				_carbon.rss = idr_carbon
				_ok = _carbon.flag
			}
		#endregion
		if _ok{
			_obra = ia_crear_obra(ia_plantillas_energia, [_carbon], -1, [], [_a, _b])
			_cands = ia_industria(_obra, _carbon.a, _carbon.b, _tiles_usados)
			_ok = array_length(_cands) > 0 and ia_probar_candidatos(_cands, _obra, _tiles_usados)
			if not _ok
				_ok = ia_probar_candidatos(ia_buscar_sitio(_obra, _carbon.a, _carbon.b, _tiles_usados), _obra, _tiles_usados)
		}
		if _ok{
			c = {fuentes : [], sobra : 0}
			for(i = _inicio; i < array_length(ia_build_queue); i++){
				q = ia_build_queue[i]
				if q[0] != id_turbina
					continue
				_centro = edificio_centro(id_turbina, q[1], q[2], q[3])
				array_push(c.fuentes, q[2], q[3], _centro[0], _centro[1], false)
				c.sobra -= edificio_energia_consumo[id_turbina]
			}
			array_push(ia_centrales, c)
		}
		else{
			array_resize(ia_build_queue, _inicio)
			ds_grid_copy(_tiles_usados, _copia)
		}
		ds_grid_destroy(_copia)
		return _ok
	}
}
