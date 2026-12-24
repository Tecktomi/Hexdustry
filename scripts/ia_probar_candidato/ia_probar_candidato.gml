function ia_probar_candidato(c, _obra, _tiles_usados){
	with control{
		var _inicio = array_length(ia_build_queue), _centrales = variable_clone(ia_centrales), _pl = c[1], _fuentes = _obra.fuentes, _ok = true, _boca, _toma, e, f, i, k, p, q, r
		ds_grid_copy(ia_tiles_copia, _tiles_usados)
		#region Colocar el edificio
			for(i = 0; i < array_length(_pl.piezas); i++){
				e = _pl.piezas[i]
				p = ia_plantilla_celda(e[2], e[3], c[2], c[3])
				e = [e[0], e[1], p[0], p[1]]
				if i = _pl.boca
					_boca = e
				if i = _pl.toma
					_toma = e
				k = (_obra.producto < 0) ? _fuentes[0].rss : _obra.producto
				if e[0] = id_enrutador
					e[4] = k
				array_push(ia_build_queue, e)
				ia_marcar_celdas(get_size(p[0], p[1], e[1], edificio_size[e[0]]), _tiles_usados, ia_emite[e[0]] ? IA_USADO_EMISOR + k : 1)
			}
			for(i = array_length(_fuentes) - 1; i >= 0 and is_undefined(_obra.tomas); i--)
				_tiles_usados[# _fuentes[i].a, _fuentes[i].b] = true
		#endregion
		#region Conectar la salida con el núcleo
			if _obra.producto >= 0{
				r = ia_salida_libre(_boca[2], _boca[3], _boca[1], _boca[0], _obra.producto, false, _tiles_usados)
				array_push(ia_build_queue, [-1, _obra.producto])
				_ok = r.a >= 0 and ia_camino_nucleo(r.a, r.b, _obra.producto, _tiles_usados)
				for(i = 0; i < array_length(_obra.extras); i++)
					array_push(ia_build_queue, [-3, _obra.extras[i], r.a, r.b])
			}
			array_push(ia_build_queue, [-1, -1])
		#endregion
		#region Conectar cada fuente
			for(i = array_length(_fuentes) - 1; i >= 0 and _ok; i--){
				f = _fuentes[i]
				ia_cruces_plan(_inicio, _tiles_usados)
				if is_undefined(_obra.tomas){
					_tiles_usados[# f.a, f.b] = false
					r = ia_bfs(f.a, f.b, get_size(_boca[2], _boca[3], _boca[1], edificio_size[_boca[0]]), _tiles_usados, IA_BFS_MAX, f.rss)
					_ok = r.done and ia_camino_atob(f.a, f.b, _boca[2], _boca[3], r.bfs, _tiles_usados, f.rss)
					ds_grid_destroy(r.bfs)
				}
				else{
					#region Abrir la toma más accesible
						var _copia = ds_grid_create(xsize, ysize), _largo = array_length(ia_build_queue), _tomas = _obra.tomas[i], _celdas = get_size(_boca[2], _boca[3], _boca[1], edificio_size[_boca[0]]), d, j, m, t
						ds_grid_copy(_copia, _tiles_usados)
						ds_grid_clear(ia_grid_contorno, 0)
						ia_version_destinos = -1
						_ok = false
						for(j = array_length(_tomas) - 1; j >= 0 and not _ok; j--){
							t = _tomas[j]
							if check_tile_usado(t.a, t.b, _celdas){
								_ok = ia_abrir_toma(t, f.rss, _celdas, _tiles_usados)
								if not _ok{
									array_resize(ia_build_queue, _largo)
									ds_grid_copy(_tiles_usados, _copia)
								}
							}
							else if not _tiles_usados[# t.a, t.b] and ia_distancia_celdas(_boca[2], _boca[3], t.a, t.b) <= IA_TOMA_DISTANCIA
								ia_grid_contorno[# t.a, t.b] = j + 1
						}
						for(m = 0; m < IA_TOMA_INTENTOS and not _ok; m++){
							d = infinity
							for(j = array_length(_tomas) - 1; j >= 0; j--){
								t = _tomas[j]
								if ia_grid_contorno[# t.a, t.b] > 0 and ia_distancia_celdas(_boca[2], _boca[3], t.a, t.b) < d{
									d = ia_distancia_celdas(_boca[2], _boca[3], t.a, t.b)
									p = t
								}
							}
							if is_infinity(d)
								break
							ia_version_cruzables = -1
							r = ia_bfs(p.a, p.b, _celdas, _tiles_usados, IA_TOMA_CELDAS, f.rss,, IA_PUENTE_EDIFICIOS, true)
							if r.done{
								t = _tomas[ia_grid_contorno[# r.a, r.b] - 1]
								_ok = ia_abrir_toma(t, f.rss, _celdas, _tiles_usados)
								if _ok{
									ds_grid_destroy(r.bfs)
									ia_version_cruzables = -1
									r = ia_bfs(t.a, t.b, _celdas, _tiles_usados, IA_TOMA_CELDAS, f.rss,, IA_PUENTE_EDIFICIOS)
									_ok = r.done and ia_camino_atob(t.a, t.b, _boca[2], _boca[3], r.bfs, _tiles_usados, f.rss, IA_PUENTE_EDIFICIOS)
								}
								if not _ok{
									array_resize(ia_build_queue, _largo)
									ds_grid_copy(_tiles_usados, _copia)
									ia_grid_contorno[# t.a, t.b] = 0
								}
							}
							else
								m = IA_TOMA_INTENTOS
							ds_grid_destroy(r.bfs)
						}
						ia_version_cruzables = -1
						ds_grid_destroy(_copia)
					#endregion
				}
				if not _ok
					ia_plan_culpa = i
			}
			ds_grid_clear(ia_eje_plan, -1)
		#endregion
		#region Llevar el líquido
			if _ok and _pl.liquido >= 0{
				var _index = _toma[0], _dir = _toma[1], _puestas = 0
				p = [_toma[2], _toma[3]]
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
					k += (ia_build_queue[i][0] >= 0 and tag_edificio_cinta[ia_build_queue[i][0]])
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