function ia_camino_recurso(a = 0, b = 0, rss = array_create(0, 0), _distances, _max = infinity, _tiles_usados = undefined){
	with control{
		var i, _tag_rss = array_create(rss_max + 1, false)
		for(i = array_length(rss) - 1; i >= 0; i--)
			_tag_rss[rss[i] + 1] = true
		var aa = 0, bb = 0, j, dis, desj, bmod, edificio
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
						if ia_grid_camino[# aa, bb] >= rss_max or not _tag_rss[ia_grid_camino[# aa, bb] + 1] or edificio.jugador != JUGADOR_IA or not tag_edificio_cinta[edificio.index] or j = edificio.dir or not ia_permitido(id_enrutador, 0, aa, bb) or ia_vecinos_receptores([aa, bb], ia_grid_camino[# aa, bb]) < 0
							continue
						_distances[# aa, bb] = dis
						if j = (edificio.dir + 5) mod 6
							j = (edificio.dir + 1) mod 6
						else if j = (edificio.dir + 1) mod 6
							j = (edificio.dir + 5) mod 6
						else
							j = edificio.dir
						array_push(ia_build_queue, [id_enrutador, j, aa, bb])
						return{a : aa, b : bb, done : true, salida_a : a, salida_b : b}
					}
					if (ia_junto_emisor[# aa, bb] != 0 and (ia_junto_emisor[# aa, bb] = IA_JUNTO_TODO or not _tag_rss[ia_junto_emisor[# aa, bb]])) or (_tiles_usados != undefined and _tiles_usados[# aa, bb])
						continue
					_distances[# aa, bb] = dis
					array_push(temp_queue, aa, bb, dis, j)
				}
			}
		}
		return {a : 0, b : 0, done : false, salida_a : 0, salida_b : 0}
	}
}
