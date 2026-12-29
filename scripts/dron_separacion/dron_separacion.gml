function dron_separacion(){
	with control{
		var a = 0, b = 0, i = 0, u = 0, v = 0, dron = null_dron, temp_dron = null_dron, temp_array = array_create(0, null_dron), size = 0, aereo = false, dis = 0, aa = 0, bb = 0, _x = 0, _y = 0, _nx = 0, _ny = 0, _terrenos_validos = array_create(0, false), _freno = SEPARACION_FRENO_MAX * SEPARACION_PERIODO, len = array_length(drones)
		for(a = 0; a < len; a++){
			dron = drones[a]
			if (dron.celda_u + dron.celda_v + timer) mod SEPARACION_PERIODO != 0
				continue
			size = dron_size[dron.index]
			aereo = dron_aereo[dron.index]
			_x = dron.x
			_y = dron.y
			for(i = 0; i < 5; i++){
				u = dron.celda_u + CELDA_VECINA_U[i]
				v = dron.celda_v + CELDA_VECINA_V[i]
				if u < 0 or u >= xsize or v > ysize div 2
					continue
				temp_array = celda_dron[# u, v]
				for(b = ((i = 0) ? dron.punteros[ptrd_celda] : array_length(temp_array)) - 1; b >= 0; b--){
					temp_dron = temp_array[b]
					if aereo = dron_aereo[temp_dron.index]{
						dis = point_distance(_x, _y, temp_dron.x, temp_dron.y)
						if dis < max(size, dron_size[temp_dron.index]){
							aa = SEPARACION_PERIODO * sign(_x - temp_dron.x)
							bb = SEPARACION_PERIODO * sign(_y - temp_dron.y)
							dron.emp_x += aa
							dron.emp_y += bb
							temp_dron.emp_x -= aa
							temp_dron.emp_y -= bb
						}
					}
				}
			}
		}
		for(a = 0; a < len; a++){
			dron = drones[a]
			if dron.emp_x = 0 and dron.emp_y = 0
				continue
			dis = point_distance(0, 0, dron.mov_x, dron.mov_y)
			if dis > 0{
				_x = (dron.emp_x * dron.mov_x + dron.emp_y * dron.mov_y) / dis
				if _x < -_freno * dis{
					_y = (-_freno * dis - _x) / dis
					dron.emp_x += _y * dron.mov_x
					dron.emp_y += _y * dron.mov_y
				}
			}
			_nx = dron.x + dron.emp_x
			_ny = dron.y + dron.emp_y
			_terrenos_validos = tag_dron_marino[dron.index] ? tag_agua : terreno_caminable
			if not (tag_drones_terrestres[dron.index] or tag_dron_marino[dron.index]) or pos_libre(_nx, _ny, _terrenos_validos){
				dron.x = _nx
				dron.y = _ny
			}
			else if pos_libre(_nx, dron.y, _terrenos_validos)
				dron.x = _nx
			else if pos_libre(dron.x, _ny, _terrenos_validos)
				dron.y = _ny
			dron.emp_x = 0
			dron.emp_y = 0
		}
	}
}