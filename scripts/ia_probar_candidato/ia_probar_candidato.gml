function ia_probar_candidato(c, _obra, _tiles_usados){
	with control{
		var _inicio = array_length(ia_build_queue), _centrales = variable_clone(ia_centrales), _pl = c[1], _pa = c[2], _pb = c[3], _inv = c[4], _fuentes = _obra.fuentes, n = array_length(_fuentes), _bloqueados = [], _ok = true, e, i, j, k, p, q, r, v
		ds_grid_copy(ia_tiles_copia, _tiles_usados)
		#region Colocar el edificio y reservar sus cintas
			for(i = 0; i < array_length(_pl.edificios); i++){
				e = _pl.edificios[i]
				p = ia_plantilla_celda(e[2], e[3], _pa, _pb)
				ia_marcar_celdas(get_size(p[0], p[1], e[1], edificio_size[e[0]]), _tiles_usados, true)
			}
			for(i = 0; i < n; i++){
				p = ia_plantilla_celda(_pl.entradas[i].qa, _pl.entradas[i].qb, _pa, _pb)
				_tiles_usados[# p[0], p[1]] = true
			}
			for(i = 0; i < array_length(_pl.extra); i++){
				e = _pl.extra[i]
				p = ia_plantilla_celda(e[2], e[3], _pa, _pb)
				array_push(ia_build_queue, (e[0] = id_enrutador) ? [e[0], e[1], p[0], p[1], _fuentes[0].rss] : [e[0], e[1], p[0], p[1]])
			}
			p = ia_plantilla_celda(_pl.horno[2], _pl.horno[3], _pa, _pb)
			array_push(ia_build_queue, [_pl.horno[0], _pl.horno[1], p[0], p[1]])
			v = get_arround(p[0], p[1], _pl.horno[1], edificio_size[_pl.horno[0]])
			for(i = 0; i < array_length(v); i += 2)
				if v[i] >= 0 and v[i + 1] >= 0 and v[i] < xsize and v[i + 1] < ysize and not _tiles_usados[# v[i], v[i + 1]]{
					_tiles_usados[# v[i], v[i + 1]] = true
					array_push(_bloqueados, v[i], v[i + 1])
				}
			for(i = n - 1; i >= 0; i--)
				_tiles_usados[# _fuentes[i].a, _fuentes[i].b] = true
		#endregion
		#region Conectar la salida con el núcleo
			if not is_undefined(_pl.salida){
				array_push(ia_build_queue, [-1, _obra.producto])
				for(i = 0; i < array_length(_pl.salida.cadena); i++){
					e = _pl.salida.cadena[i]
					p = ia_plantilla_celda(e[1], e[2], _pa, _pb)
					array_push(ia_build_queue, [id_cinta_transportadora, e[0], p[0], p[1]])
				}
				p = ia_plantilla_celda(_pl.salida.xa, _pl.salida.xb, _pa, _pb)
				_ok = ia_camino_nucleo(p[0], p[1], _obra.producto, _tiles_usados)
				p = ia_plantilla_celda(_pl.salida.cadena[0][1], _pl.salida.cadena[0][2], _pa, _pb)
				for(i = 0; i < array_length(_obra.extras); i++)
					array_push(ia_build_queue, [-3, _obra.extras[i], p[0], p[1]])
			}
			array_push(ia_build_queue, [-1, -1])
		#endregion
		#region Conectar cada fuente con su entrada
			for(i = n - 1; i >= 0 and _ok; i--){
				ia_cruces_plan(_inicio)
				_tiles_usados[# _fuentes[i].a, _fuentes[i].b] = false
				e = _pl.entradas[_inv ? n - 1 - i : i]
				p = ia_plantilla_celda(e.qa, e.qb, _pa, _pb)
				_tiles_usados[# p[0], p[1]] = false
				r = ia_bfs(_fuentes[i].a, _fuentes[i].b, p, _tiles_usados, IA_BFS_MAX, _fuentes[i].rss)
				_ok = r.done and ia_camino_atob(_fuentes[i].a, _fuentes[i].b, p[0], p[1], r.bfs, _tiles_usados)
				ds_grid_destroy(r.bfs)
				if not _ok{
					ia_plan_culpa = i
					break
				}
				array_push(ia_build_queue, [id_cinta_transportadora, e.qd, p[0], p[1]])
				_tiles_usados[# p[0], p[1]] = true
				for(j = 0; j < array_length(e.cadena); j++){
					p = ia_plantilla_celda(e.cadena[j][1], e.cadena[j][2], _pa, _pb)
					array_push(ia_build_queue, [id_cinta_transportadora, e.cadena[j][0], p[0], p[1]])
				}
			}
			ia_marcar_celdas(_bloqueados, _tiles_usados, false)
			ds_grid_clear(ia_eje_plan, -1)
		#endregion
		#region Llevar el líquido
			if _ok and _pl.liquido >= 0{
				var _index = _pl.toma[0], _dir = _pl.toma[1], _puestas = 0
				p = ia_plantilla_celda(_pl.toma[2], _pl.toma[3], _pa, _pb)
				if ia_desbloqueado(id_bomba_hidraulica)
					repeat(_pl.bombas){
						k = array_length(ia_build_queue)
						r = ia_buscar_liquido(_index, _dir, p[0], p[1], _pl.liquido, true, _tiles_usados)
						if is_undefined(r)
							break
						ia_colocar_tuberia(r.ruta, _pl.liquido, _tiles_usados)
						array_push(ia_build_queue, [id_bomba_hidraulica, r.bombas[2], r.bombas[0], r.bombas[1]])
						ia_marcar_celdas(get_size(r.bombas[0], r.bombas[1], r.bombas[2], edificio_size[id_bomba_hidraulica]), _tiles_usados, true)
						if not ia_plan_energia(id_bomba_hidraulica, r.bombas[2], r.bombas[0], r.bombas[1], _tiles_usados, true){
							for(i = k; i < array_length(ia_build_queue); i++){
								q = ia_build_queue[i]
								if q[0] >= 0
									ia_marcar_celdas(get_size(q[2], q[3], q[1], edificio_size[q[0]]), _tiles_usados, false)
							}
							array_resize(ia_build_queue, k)
							break
						}
						_puestas++
						_index = id_tuberia
						_dir = 0
						k = array_length(r.ruta) - 3
						p = [r.ruta[k], r.ruta[k + 1]]
					}
				_ok = (_puestas > 0)
				if not _ok and _pl.evaporar and ia_desbloqueado(id_bomba_de_evaporacion){
					r = ia_buscar_liquido(_index, _dir, p[0], p[1], _pl.liquido, false, _tiles_usados)
					if not is_undefined(r){
						ia_colocar_tuberia(r.ruta, _pl.liquido, _tiles_usados)
						for(i = 0; i < array_length(r.bombas); i += 2)
							array_push(ia_build_queue, [id_bomba_de_evaporacion, 0, r.bombas[i], r.bombas[i + 1]])
						ia_marcar_celdas(r.bombas, _tiles_usados, true)
						_ok = true
					}
				}
				if not _ok
					ia_plan_culpa = -1
			}
		#endregion
		#region Limitar el largo de las cintas
			if _ok{
				k = 0
				for(i = array_length(ia_build_queue) - 1; i >= _inicio; i--)
					k += (ia_build_queue[i][0] = id_cinta_transportadora)
				if k > IA_PLAN_CINTAS{
					ia_plan_culpa = -1
					_ok = false
				}
			}
		#endregion
		if _ok
			return true
		array_resize(ia_build_queue, _inicio)
		ds_grid_copy(_tiles_usados, ia_tiles_copia)
		ia_centrales = _centrales
		return false
	}
}