function ia_camino_atob(origen_a, origen_b, destino_a, destino_b, _distances, _tiles_usados){
	with control{
		var temp_complex = abtoxy(destino_a, destino_b), a = origen_a, b = origen_b, dis = _distances[# a, b]
		var temp_complex_2, angle, pasos = xsize + ysize, flag, bmod, i, j, aa, bb, c, _cruces, _ca, _cb, fin = (dis = 0)
		while not fin and --pasos > 0{
			temp_complex_2 = abtoxy(a, b)
			angle = floor(point_direction(temp_complex_2[0], temp_complex_2[1], temp_complex[0], temp_complex[1]) / 30)
			flag = true
			bmod = b & 1
			for(i = 0; i < 6; i++){
				j = preset_dir[angle, i]
				aa = a + DESFACE_A[bmod, j]
				bb = b + DESFACE_B[bmod, j]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
					continue
				c = _distances[# aa, bb]
				if (aa = destino_a and bb = destino_b) or c = 0 or (c < dis and (edificio_bool[# aa, bb] or not _tiles_usados[# aa, bb])){
					if not edificio_bool[# a, b]{
						array_push(ia_build_queue, [id_cinta_transportadora, j, a, b])
						_tiles_usados[# a, b] = true
						_distances[# a, b] = infinity
					}
					a = aa
					b = bb
					dis = c
					fin = (c = 0 or edificio_bool[# a, b])
					flag = false
					break
				}
			}
			for(i = 0; i < 6 and flag; i++){
				j = preset_dir[angle, i]
				aa = a
				bb = b
				_cruces = 0
				repeat(IA_CRUCE_MAX){
					_ca = aa + DESFACE_A[bb & 1, j]
					_cb = bb + DESFACE_B[bb & 1, j]
					if not ia_cruzable(_ca, _cb, j) or _tiles_usados[# _ca, _cb]
						break
					aa = _ca
					bb = _cb
					_cruces++
				}
				if _cruces = 0
					continue
				_ca = aa + DESFACE_A[bb & 1, j]
				_cb = bb + DESFACE_B[bb & 1, j]
				if _ca < 0 or _cb < 0 or _ca >= xsize or _cb >= ysize
					continue
				c = _distances[# _ca, _cb]
				if (_ca = destino_a and _cb = destino_b) or c = 0 or (c < dis and (edificio_bool[# _ca, _cb] or not _tiles_usados[# _ca, _cb])){
					aa = a
					bb = b
					repeat(_cruces){
						_ca = aa + DESFACE_A[bb & 1, j]
						bb = bb + DESFACE_B[bb & 1, j]
						aa = _ca
						array_push(ia_build_queue, [id_cruce, 0, aa, bb])
						_tiles_usados[# aa, bb] = true
					}
					if not edificio_bool[# a, b]{
						array_push(ia_build_queue, [id_cinta_transportadora, j, a, b])
						_tiles_usados[# a, b] = true
						_distances[# a, b] = infinity
					}
					a = aa + DESFACE_A[bb & 1, j]
					b = bb + DESFACE_B[bb & 1, j]
					dis = c
					fin = (c = 0 or edificio_bool[# a, b])
					flag = false
				}
			}
			if flag
				return false
		}
		ia_atob_fin_a = a
		ia_atob_fin_b = b
		return true
	}
}