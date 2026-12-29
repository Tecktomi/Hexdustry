function ia_plan_central(_pide, a, b, _tiles_usados, _plan = undefined){
	with control{
		var _seguido = is_undefined(_plan), e = _seguido ? undefined : _plan.central, _carbon = null_fuente, _ok = false, _fin = false, _centro = array_create(0, 0), i = 0, q = array_create(0, 0), c = null_central
		var len = 0, _inicio = 0
		if is_undefined(e){
			if not ia_desbloqueado(id_turbina) or not ia_desbloqueado(id_bomba_hidraulica) or not ia_desbloqueado(id_enrutador)
				return false
			if _pide < IA_ENERGIA_CENTRAL{
				#region Comprobar que sobra para otra turbina
					len = array_length(edificio_precio_id[id_turbina])
					for(i = 0; i < len; i++)
						if jugador_recursos[JUGADOR_IA, edificio_precio_id[id_turbina, i]] < IA_CENTRAL_RESERVA * equipo_precio_num[JUGADOR_IA][id_turbina, i]
							return false
				#endregion
			}
			_inicio = array_length(ia_build_queue)
			ds_grid_copy(ia_tiles_central, _tiles_usados)
			#region Buscar combustible
				_ok = false
				if ia_en_linea([idr_compuesto_incendiario]){
					ds_grid_clear(usable_grid_real, infinity)
					_carbon = ia_camino_recurso(a, b, [idr_compuesto_incendiario], usable_grid_real, IA_HORNO_DISTANCIA, _tiles_usados, [a, b])
					_ok = _carbon.done
				}
				if not _ok{
					_carbon = ia_find_rss(ido_carbon, _tiles_usados, false, [a, b])
					_carbon.rss = idr_carbon
					_ok = _carbon.flag
				}
			#endregion
			if not _ok
				return false
			e = {inicio : _inicio, obra : ia_crear_obra(ia_plantillas_energia, [_carbon], -1, array_create(0, 0), [a, b]), cands : undefined, pos : 0, sitio : false, prueba : {paso : -1, activa : false}}
			if not _seguido{
				_plan.central = e
				return undefined
			}
		}
		#region Probar los sitios
			do{
				_ok = false
				_fin = false
				_carbon = e.obra.fuentes[0]
				if is_undefined(e.cands){
					e.cands = e.sitio ? ia_buscar_sitio(e.obra, _carbon.a, _carbon.b, _tiles_usados) : ia_industria(e.obra, _carbon.a, _carbon.b, _tiles_usados)
					e.pos = 0
				}
				else{
					_ok = ia_probar_candidato(e.cands[e.pos], e.obra, _tiles_usados, _seguido ? undefined : e.prueba)
					e.pos += (not _ok and e.prueba.paso < 0)
				}
				if not _ok and e.pos >= array_length(e.cands){
					_fin = e.sitio
					e.sitio = true
					e.cands = undefined
				}
				if not _seguido and not _ok and not _fin
					return undefined
			}
			until _ok or _fin
			if not _seguido
				_plan.central = undefined
		#endregion
		if _ok{
			c = {fuentes : array_create(0, 0), sobra : 0}
			len = array_length(ia_build_queue)
			for(i = e.inicio; i < len; i++){
				q = ia_build_queue[i]
				if q[0] != id_turbina
					continue
				_centro = edificio_centro(id_turbina, q[1], q[2], q[3])
				array_push(c.fuentes, q[2], q[3], _centro[0], _centro[1], false)
				c.sobra -= ia_consumo[id_turbina]
			}
			array_push(ia_centrales, c)
		}
		else{
			array_resize(ia_build_queue, e.inicio)
			ds_grid_copy(_tiles_usados, ia_tiles_central)
		}
		return _ok
	}
}
