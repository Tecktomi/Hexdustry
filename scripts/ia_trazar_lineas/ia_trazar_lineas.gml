function ia_trazar_lineas(d, _tiles_usados, _max = IA_YACIMIENTO_LINEAS, _destino = undefined, _hacia = undefined){
	with control{
		var _res = array_create(0, null_linea), _rss = ore_recurso[d.ore], _cola = ia_build_queue, e = ia_contorno(d, _tiles_usados, _hacia), n = is_undefined(e) ? 0 : array_length(e.taladros), a = 0, b = 0, c = array_create(0, 0), dir = 0, i = 0, j = 0, k = 0, l = null_linea, m = 0, p = {}, q = 0, v = 0
		var len = 0, len_2 = 0, _inicio = 0, _min = 0, _ok = false, _hay = false, _partes = array_create(0, {}), _orden = array_create(0, 0)
		var _destinos = array_create(0, 0), _en = array_create(0, array_create(0, array_create(0, 0))), _nucleo = null_edificio, _struct = null_ruta
		if n < (d.trazado ? 1 : IA_YACIMIENTO_TALADROS)
			return _res
		ia_marcar_celdas(e.cadena, _tiles_usados, true)
		for(i = 0; i < n; i++)
			ia_marcar_celdas(get_size(e.taladros[i][1], e.taladros[i][2], e.taladros[i][0], edificio_size[id_taladro]), _tiles_usados, IA_USADO_EMISOR + _rss)
		#region Repartir el contorno
			m = clamp(ceil(n / IA_LINEA_TALADROS), 1, _max)
			_partes = array_create(0, {desde : 0, hasta : 0, salida : -1, tramo : array_create(0, array_create(0, 0)), fa : 0, fb : 0})
			for(i = 0; i < n; i++)
				array_push(_orden, e.taladros[i][3])
			array_sort(_orden, true)
			for(i = 0; i < m; i++){
				p = {desde : (i = 0) ? 0 : _orden[i * n div m], hasta : (i = m - 1) ? array_length(e.cadena) div 2 : _orden[(i + 1) * n div m], salida : -1, tramo : array_create(0, array_create(0, 0)), fa : 0, fb : 0}
				if e.cero >= p.desde and e.cero < p.hasta
					array_insert(_partes, 0, p)
				else
					array_push(_partes, p)
			}
		#endregion
		n = min(IA_LINEA_TALADROS, ceil(n / array_length(_partes)))
		ia_build_queue = array_create(0, array_create(0, 0))
		ia_cruces_plan(0, _tiles_usados)
		#region Medir taladros previstos por línea
			ia_red_destinos()
			ia_medir_lineas()
			ia_linea_extra = array_create(array_length(ia_linea_carga), 0)
			len = array_length(ia_lineas)
			for(i = 0; i < len; i++){
				l = ia_lineas[i]
				if l.suministro
					continue
				v = ia_grid_linea[# l.sa, l.sb]
				if v = 0
					v = ia_grid_linea[# l.fa, l.fb]
				if v = 0
					continue
				k = array_length(l.activos)
				ia_linea_extra[v] += max(0, min(l.limite, k + ia_taladros_quedan(l)) - k)
			}
		#endregion
		c = e.cadena
		len = array_length(_partes)
		for(i = 0; i < len; i++){
			p = _partes[i]
			_destinos = _destino
			if is_undefined(_destino){
				#region Buscar destinos
					_destinos = array_create(0, 0)
					array_copy(_destinos, 0, ia_tiles_nucleo, 0, array_length(ia_tiles_nucleo))
					len_2 = array_length(ia_red_salidas)
					for(j = 0; j < len_2; j += 2){
						a = ia_red_salidas[j]
						b = ia_red_salidas[j + 1]
						v = ia_grid_linea[# a, b]
						if v > 0 and ia_grid_camino[# a, b] & (1 << _rss) and ia_mezclable[# a, b] != IA_LINEA_MUERTA and ia_linea_carga[v] + ia_linea_extra[v] + n <= ia_linea_tope
							array_push(_destinos, a, b)
					}
				#endregion
			}
			#region Trazar el tronco
				q = p.desde
				_nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
				_inicio = array_length(ia_build_queue)
				_min = infinity
				ds_grid_clear(ia_grid_contorno, 0)
				for(j = p.desde; j < p.hasta; j++){
					ia_grid_contorno[# c[2 * j], c[2 * j + 1]] = j + 1
					_tiles_usados[# c[2 * j], c[2 * j + 1]] = false
					v = is_undefined(_hacia) ? ia_grid_real[# c[2 * j], c[2 * j + 1]] : ia_distancia_celdas(c[2 * j], c[2 * j + 1], _hacia[0], _hacia[1])
					if v < _min{
						_min = v
						q = j
					}
				}
				_struct = ia_bfs(c[2 * q], c[2 * q + 1], _destinos, _tiles_usados, ia_personalidad.alcance * min(IA_BFS_MAX + IA_BFS_LEJOS * max(0, _min - IA_BFS_CERCA), IA_BFS_TOPE), _rss,,, true)
				_ok = _struct.done
				for(j = p.desde; j < p.hasta; j++)
					_tiles_usados[# c[2 * j], c[2 * j + 1]] = true
				if _ok{
					p.salida = ia_grid_contorno[# _struct.a, _struct.b] - 1
					_tiles_usados[# _struct.a, _struct.b] = false
					_ok = ia_camino_atob(_struct.a, _struct.b, _nucleo.a, _nucleo.b, _struct.bfs, _tiles_usados, _rss,, true) and (_inicio = 0 or array_length(ia_build_queue) - _inicio <= IA_TRONCO_RODEO * _min + IA_TRONCO_MARGEN)
					_tiles_usados[# _struct.a, _struct.b] = true
				}
				ds_grid_destroy(_struct.bfs)
				if _ok{
					p.fa = ia_atob_fin_a
					p.fb = ia_atob_fin_b
					array_copy(p.tramo, 0, ia_build_queue, _inicio, array_length(ia_build_queue) - _inicio)
					ia_linea_extra[ia_grid_linea[# p.fa, p.fb]] += n
					ia_cruces_plan(0, _tiles_usados)
				}
				else{
					p.salida = -1
					array_resize(ia_build_queue, _inicio)
				}
			#endregion
		}
		ia_build_queue = _cola
		ds_grid_clear(ia_eje_plan, -1)
		for(i = array_length(_partes) - 1; i >= 0; i--)
			if _partes[i].salida < 0
				array_delete(_partes, i, 1)
		if array_length(_partes) = 1{
			_partes[0].desde = 0
			_partes[0].hasta = array_length(c) div 2
		}
		len = array_length(_partes)
		for(i = 0; i < len; i++){
			p = _partes[i]
			#region Ordenar la cola de construcción
				n = array_length(c) div 2
				_cola = array_concat(p.tramo, array_create(0, array_create(0, 0)))
				_en = array_create(n)
				_hay = false
				for(m = 0; m < n; m++)
					_en[m] = array_create(0, array_create(4, 0))
				len_2 = array_length(e.taladros)
				for(m = 0; m < len_2; m++)
					array_push(_en[e.taladros[m][3]], e.taladros[m])
				for(k = 0; k < n; k++)
					for(q = 1; q >= -1; q -= 2){
						j = p.salida + k * q
						if j < p.desde or j >= p.hasta or (k = 0 and q < 0)
							continue
						if k > 0{
							a = c[2 * j]
							b = c[2 * j + 1]
							#region Dirección hacia la celda anterior
								for(dir = 5; dir >= 0; dir--)
									if a + DESFACE_A[b & 1, dir] = c[2 * (j - q)] and b + DESFACE_B[b & 1, dir] = c[2 * (j - q) + 1]
										break
							#endregion
							array_push(_cola, [id_cinta_transportadora, dir, a, b])
						}
						len_2 = array_length(_en[j])
						for(m = 0; m < len_2; m++){
							array_push(_cola, [id_taladro, _en[j][m][0], _en[j][m][1], _en[j][m][2]])
							_hay = true
						}
					}
			#endregion
			if _hay
				array_push(_res, ia_crear_linea(d, _rss, _cola, array_length(p.tramo), IA_LINEA_TALADROS, c[2 * p.salida], c[2 * p.salida + 1], p.fa, p.fb))
		}
		return _res
	}
}
