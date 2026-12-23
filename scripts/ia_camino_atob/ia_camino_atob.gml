function ia_camino_atob(origen_a, origen_b, destino_a, destino_b, _distances, _tiles_usados, _puentes = false, _rss = -1){
	with control{
		var temp_complex = abtoxy(destino_a, destino_b), a = origen_a, b = origen_b, dis = _distances[# a, b]
		var temp_complex_2, angle, pasos = xsize + ysize, flag, bmod, i, j, aa, bb, c, _cruces, _ca, _cb, fin = (dis = 0), _puente, _lados = []
		ia_atob_puentes = 0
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
					if _ca < 0 or _cb < 0 or _ca >= xsize or _cb >= ysize or ((ia_eje_plan[# _ca, _cb] < 0 or ia_eje_plan[# _ca, _cb] = j mod 3) and (not ia_cruzable(_ca, _cb, j) or _tiles_usados[# _ca, _cb]))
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
			for(i = 0; i < 6 and flag and _puentes; i++){
				j = preset_dir[angle, i]
				_puente = ia_puente(a, b, j)
				if is_undefined(_puente) or not ia_puente_libre(_puente, _tiles_usados, _rss)
					continue
				c = _distances[# _puente.a, _puente.b]
				if c >= dis or (not edificio_bool[# _puente.a, _puente.b] and _tiles_usados[# _puente.a, _puente.b])
					continue
				if not edificio_bool[# a, b]{
					array_push(ia_build_queue, [id_cinta_transportadora, j, a, b])
					_tiles_usados[# a, b] = true
					_distances[# a, b] = infinity
				}
				array_push(ia_build_queue, [id_tunel, j, _puente.ea, _puente.eb], [id_tunel_salida, (j + 3) mod 6, _puente.sa, _puente.sb])
				_tiles_usados[# _puente.ea, _puente.eb] = true
				_tiles_usados[# _puente.sa, _puente.sb] = true
				array_push(_lados, _puente.ea, _puente.eb, _puente.sa, _puente.sb)
				ia_atob_puentes++
				a = _puente.a
				b = _puente.b
				dis = c
				fin = (c = 0 or edificio_bool[# a, b])
				flag = false
			}
			if flag
				return false
		}
		for(i = 0; i < array_length(_lados); i += 2)
			for(j = 0; j < 6; j++){
				aa = _lados[i] + DESFACE_A[_lados[i + 1] & 1, j]
				bb = _lados[i + 1] + DESFACE_B[_lados[i + 1] & 1, j]
				if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize
					_tiles_usados[# aa, bb] = true
			}
		ia_atob_fin_a = a
		ia_atob_fin_b = b
		return true
	}
}