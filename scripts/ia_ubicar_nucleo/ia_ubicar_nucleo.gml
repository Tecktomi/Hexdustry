function ia_ubicar_nucleo(){
	with control{
		var _orden = usable_grid_bool, _comp = usable_grid_real, _cola = [spawn_x, spawn_y], _limite = max(IA_ESPACIO_MIN, floor(xsize * ysize / IA_ESPACIO_DIVISOR)), _k, _i, _j, _a, _b, _aa, _bb, _bmod, _area, _dentro
		ds_grid_clear(_orden, false)
		ds_grid_clear(_comp, 0)
		_orden[# spawn_x, spawn_y] = true
		for(_k = 0; _k < array_length(_cola); _k += 2){
			_a = _cola[_k]
			_b = _cola[_k + 1]
			if _comp[# _a, _b] = 0 and terreno_cinta[terreno[# _a, _b]]{
				_area = get_size(_a, _b, 0, 7)
				_dentro = true
				for(_i = 0; _i < array_length(_area) and _dentro; _i += 2)
					if _area[_i] < 0 or _area[_i + 1] < 0 or _area[_i] >= xsize or _area[_i + 1] >= ysize or ia_reservado[# _area[_i], _area[_i + 1]]
						_dentro = false
				_area = get_size(_a, _b, 0, edificio_size[id_nucleo])
				for(_i = 0; _i < array_length(_area) and _dentro; _i += 2)
					if terreno[# _area[_i], _area[_i + 1]] = idt_hielo
						_dentro = false
				if _dentro and ia_espacio(_a, _b, _limite, _comp)
					return [_a, _b]
			}
			_bmod = _b & 1
			for(_j = 0; _j < 6; _j++){
				_aa = _a + DESFACE_A[_bmod, _j]
				_bb = _b + DESFACE_B[_bmod, _j]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or _orden[# _aa, _bb]
					continue
				_orden[# _aa, _bb] = true
				array_push(_cola, _aa, _bb)
			}
		}
		return [spawn_x, spawn_y]
	}
}