function ia_camino_recurso(a = 0, b = 0, rss = array_create(0, 0), _distances, _max = infinity, _tiles_usados = usable_grid_bool, _evitar = undefined){
	with control{
		var i, _mascara = 0
		for(i = array_length(rss) - 1; i >= 0; i--)
			_mascara |= 1 << rss[i]
		var aa = 0, bb = 0, _ca, _cb, e, j, k, n, dir, dis, desj, bmod, edificio, _marca, _pos
		var temp_queue = array_create(0, 0)
		array_push(temp_queue, a, b, 0, 0)//a, b, dis, dir
		_distances[# a, b] = 0
		for(var counter = 0; array_length(temp_queue) > counter;){
			a = temp_queue[counter++]
			b = temp_queue[counter++]
			dis = temp_queue[counter++] + 1
			if dis > _max
				break
			desj = temp_queue[counter++] + 5
			bmod = b & 1
			for(i = 0; i < 6; i++){
				j = (i + desj) mod 6
				aa = a + DESFACE_A[bmod, j]
				bb = b + DESFACE_B[bmod, j]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
					continue
				if _distances[# aa, bb] = infinity and terreno_cinta[terreno[# aa, bb]]{
					if edificio_bool[# aa, bb]{
						edificio = edificio_id[# aa, bb]
						_marca = ia_grid_camino[# aa, bb]
						if edificio.jugador != JUGADOR_IA or not tag_edificio_cinta[edificio.index] or (_marca & _mascara) = 0
							continue
						if not is_undefined(_evitar) or (_marca & (_marca - 1)) != 0{
							if dis < (is_undefined(_evitar) ? 2 : 3) or (not is_undefined(_evitar) and check_tile_usado(a, b, _evitar))
								continue
							k = (desj + 4) mod 6
							#region Buscar desvío
								dir = edificio.dir
								var _lateral = (j + 3) mod 6, _giro = (_lateral - dir + 6) mod 6, _lado, _libre
								if _giro != 1 and _giro != 5
									continue
								_lado = (_giro = 1) ? 1 : -1
								_pos = next_to(edificio.a, edificio.b, dir)
								if _pos[0] < 0 or _pos[1] < 0 or _pos[0] >= xsize or _pos[1] >= ysize or not edificio_bool[# _pos[0], _pos[1]]
									continue
								e = edificio_id[# _pos[0], _pos[1]]
								if e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index] or not ia_acepta(e, dir) or e.dir = (dir + 2 * _lado + 6) mod 6 or e.dir = (dir + 3) mod 6
									continue
								_libre = ia_desvio_posible(edificio.a, edificio.b, dir, _lado, k)
								if is_undefined(_libre)
									continue
								var len_rss = array_length(rss)
								for(n = 0; n < len_rss; n++)
									if _marca & (1 << rss[n]) and not ia_contacto_ajeno(a, b, rss[n], _tiles_usados)
										break
								if n = array_length(rss)
									continue
							#endregion
							array_push(ia_build_queue, [id_enrutador, dir, a, b, rss[n]], [id_selector, dir, aa, bb, rss[n]])
							ia_mezclable[# aa, bb] = IA_LINEA_MUERTA
							ia_marcar_celdas([a, b], _tiles_usados, IA_USADO_EMISOR + rss[n])
							ia_marcar_celdas(_libre, _tiles_usados, true)
							ia_marcar_celdas(next_to(edificio.a, edificio.b, dir - _lado), _tiles_usados, true)
							_pos = next_to(a, b, k)
							return {a : _pos[0], b : _pos[1], done : true, rss : rss[n]}
						}
						if j = edificio.dir or ia_vecinos_receptores([aa, bb], round(log2(_marca))) < 0 or not ia_sigue_aceptando(edificio)
							continue
						if j = (edificio.dir + 5) mod 6
							j = (edificio.dir + 1) mod 6
						else if j = (edificio.dir + 1) mod 6
							j = (edificio.dir + 5) mod 6
						else
							j = edificio.dir
						#region Comprobar que ninguna entrada se queda fuera
							for(k = 5; k < 8; k++)
								if array_contains(edificio.inputs, edificio_tras_cruces(aa, bb, (j + k) mod 6, JUGADOR_IA))
									break
							if k < 8
								continue
						#endregion
						ia_marcar_celdas([aa, bb], _tiles_usados, IA_USADO_EMISOR + round(log2(_marca)))
						array_push(ia_build_queue, [id_enrutador, j, aa, bb])
						for(k = 5; k < 8; k++){
							_pos = next_to(aa, bb, j + k)
							if _pos[0] >= 0 and _pos[1] >= 0 and _pos[0] < xsize and _pos[1] < ysize and not (_pos[0] = a and _pos[1] = b)
								_tiles_usados[# _pos[0], _pos[1]] = true
						}
						return {a : a, b : b, done : true, rss : round(log2(_marca))}
					}
					if _tiles_usados[# aa, bb]
						continue
					_ca = aa + DESFACE_A[bb & 1, j]
					_cb = bb + DESFACE_B[bb & 1, j]
					if _ca >= 0 and _cb >= 0 and _ca < xsize and _cb < ysize and (edificio_bool[# _ca, _cb] or _tiles_usados[# _ca, _cb] >= IA_USADO_EMISOR){
						k = ia_emisor(aa, bb, j, _tiles_usados)
						if k >= 0 and (k >= rss_max or not (_mascara & (1 << k)))
							continue
					}
					_distances[# aa, bb] = dis
					array_push(temp_queue, aa, bb, dis, j)
				}
			}
		}
		return {a : 0, b : 0, done : false}
	}
}
