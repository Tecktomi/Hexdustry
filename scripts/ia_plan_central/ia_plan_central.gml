function ia_plan_central(_pide, _a, _b, _tiles_usados, _plan = undefined){
	with control{
		var _seguido = is_undefined(_plan), _e = _seguido ? undefined : _plan.central, _carbon, _ok, _fin, _centro, i, q, c
		if is_undefined(_e){
			if not ia_desbloqueado(id_turbina) or not ia_desbloqueado(id_bomba_hidraulica) or not ia_desbloqueado(id_enrutador)
				return false
			if _pide < IA_ENERGIA_CENTRAL{
				#region Comprobar que sobra para otra turbina
					for(i = 0; i < array_length(edificio_precio_id[id_turbina]); i++)
						if jugador_recursos[JUGADOR_IA, edificio_precio_id[id_turbina, i]] < IA_CENTRAL_RESERVA * edificio_precio_num[id_turbina, i]
							return false
				#endregion
			}
			var _inicio = array_length(ia_build_queue)
			ds_grid_copy(ia_tiles_central, _tiles_usados)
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
			if not _ok
				return false
			_e = {inicio : _inicio, obra : ia_crear_obra(ia_plantillas_energia, [_carbon], -1, [], [_a, _b]), cands : undefined, pos : 0, sitio : false, prueba : {paso : -1, activa : false}}
			if not _seguido{
				_plan.central = _e
				return undefined
			}
		}
		#region Probar los sitios
			do{
				_ok = false
				_fin = false
				_carbon = _e.obra.fuentes[0]
				if is_undefined(_e.cands){
					_e.cands = _e.sitio ? ia_buscar_sitio(_e.obra, _carbon.a, _carbon.b, _tiles_usados) : ia_industria(_e.obra, _carbon.a, _carbon.b, _tiles_usados)
					_e.pos = 0
				}
				else{
					_ok = ia_probar_candidato(_e.cands[_e.pos], _e.obra, _tiles_usados, _seguido ? undefined : _e.prueba)
					_e.pos += (not _ok and _e.prueba.paso < 0)
				}
				if not _ok and _e.pos >= array_length(_e.cands){
					_fin = _e.sitio
					_e.sitio = true
					_e.cands = undefined
				}
				if not _seguido and not _ok and not _fin
					return undefined
			}
			until _ok or _fin
			if not _seguido
				_plan.central = undefined
		#endregion
		if _ok{
			c = {fuentes : [], sobra : 0}
			for(i = _e.inicio; i < array_length(ia_build_queue); i++){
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
			array_resize(ia_build_queue, _e.inicio)
			ds_grid_copy(_tiles_usados, ia_tiles_central)
		}
		return _ok
	}
}
