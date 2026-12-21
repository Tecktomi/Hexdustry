function ia_camino_recurso(a = 0, b = 0, rss = array_create(0, 0), _distances, _max = infinity, _tiles_usados = usable_grid_bool, _evitar = undefined){
	with control{
		var i, _mascara = 0
		for(i = array_length(rss) - 1; i >= 0; i--)
			_mascara |= 1 << rss[i]
		var aa = 0, bb = 0, j, k, dis, desj, bmod, edificio, _marca, _junto, _pos, _desvio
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
							_desvio = ia_buscar_desvio(edificio, (j + 3) mod 6, k, rss)
							if is_undefined(_desvio)
								continue
							array_push(ia_build_queue, [id_enrutador, edificio.dir, a, b, _desvio.rss], [id_selector, edificio.dir, aa, bb, _desvio.rss])
							ia_mezclable[# aa, bb] = IA_LINEA_MUERTA
							ia_junto_emisor[# a, b] = IA_JUNTO_TODO
							_tiles_usados[# a, b] = true
							_pos = _desvio.libre
							if _pos[0] >= 0 and _pos[1] >= 0 and _pos[0] < xsize and _pos[1] < ysize
								_tiles_usados[# _pos[0], _pos[1]] = true
							_pos = _desvio.opuesto
							if _pos[0] >= 0 and _pos[1] >= 0 and _pos[0] < xsize and _pos[1] < ysize
								_tiles_usados[# _pos[0], _pos[1]] = true
							_pos = next_to(a, b, k)
							return {a : _pos[0], b : _pos[1], done : true}
						}
						if j = edificio.dir or ia_vecinos_receptores([aa, bb], round(log2(_marca))) < 0
							continue
						if j = (edificio.dir + 5) mod 6
							j = (edificio.dir + 1) mod 6
						else if j = (edificio.dir + 1) mod 6
							j = (edificio.dir + 5) mod 6
						else
							j = edificio.dir
						array_push(ia_build_queue, [id_enrutador, j, aa, bb])
						for(k = 5; k < 8; k++){
							_pos = next_to(aa, bb, j + k)
							if _pos[0] >= 0 and _pos[1] >= 0 and _pos[0] < xsize and _pos[1] < ysize and not (_pos[0] = a and _pos[1] = b)
								_tiles_usados[# _pos[0], _pos[1]] = true
						}
						return {a : a, b : b, done : true}
					}
					_junto = ia_junto_emisor[# aa, bb]
					if (_junto != 0 and (_junto = IA_JUNTO_TODO or not (_mascara & (1 << (_junto - 1))))) or _tiles_usados[# aa, bb]
						continue
					_distances[# aa, bb] = dis
					array_push(temp_queue, aa, bb, dis, j)
				}
			}
		}
		return {a : 0, b : 0, done : false}
	}
}
