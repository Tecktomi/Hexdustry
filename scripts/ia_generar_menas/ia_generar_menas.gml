function ia_generar_menas(){
	with control{
		var _cubetas = array_create(IA_MENAS_DIS_MAX - IA_MENAS_DIS_MIN + 1), _i, _j, _k, _d, _o, _n, _a, _b, _aa, _bb, _area, _ok, _agregadas = false
		for(_i = 0; _i < array_length(_cubetas); _i++)
			_cubetas[_i] = []
		for(_b = 0; _b < ysize; _b++)
			for(_a = 0; _a < xsize; _a++){
				_d = ia_grid_real[# _a, _b]
				if _d >= IA_MENAS_DIS_MIN and _d <= IA_MENAS_DIS_MAX
					array_push(_cubetas[_d - IA_MENAS_DIS_MIN], _a, _b)
			}
		for(_i = 0; _i < array_length(nucleo_ores); _i++){
			_o = nucleo_ores[_i]
			_n = 0
			for(_k = 0; _k < array_length(ia_ores[_o]); _k++)
				if ia_grid_real[# ia_ores[_o][_k][0], ia_ores[_o][_k][1]] <= IA_MENAS_DISTANCIA
					_n++
			if _n >= IA_MENAS_MIN
				continue
			_ok = false
			for(_d = 0; _d < array_length(_cubetas) and not _ok; _d++)
				for(_k = 0; _k < array_length(_cubetas[_d]) and not _ok; _k += 2){
					_a = _cubetas[_d][_k]
					_b = _cubetas[_d][_k + 1]
					_ok = true
					_area = get_size(_a, _b, 0, 7)
					for(_j = 0; _j < array_length(_area) and _ok; _j += 2){
						_aa = _area[_j]
						_bb = _area[_j + 1]
						if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or ore[# _aa, _bb] >= 0
							_ok = false
					}
					_area = get_size(_a, _b, 0, 5)
					for(_j = 0; _j < array_length(_area) and _ok; _j += 2){
						_aa = _area[_j]
						_bb = _area[_j + 1]
						if edificio_bool[# _aa, _bb] or not terreno_cinta[terreno[# _aa, _bb]] or terreno[# _aa, _bb] = idt_hielo or ia_reservado[# _aa, _bb] or is_infinity(ia_grid_real[# _aa, _bb])
							_ok = false
					}
				}
			if not _ok
				continue
			for(_j = 0; _j < array_length(_area); _j += 2){
				_aa = _area[_j]
				_bb = _area[_j + 1]
				ore[# _aa, _bb] = _o
				ore_amount[# _aa, _bb] = ore_size[_o]
				update_background(_aa, _bb)
			}
			_agregadas = true
		}
		return _agregadas
	}
}