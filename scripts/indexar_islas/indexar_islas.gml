function indexar_islas(_etiqueta, _terrenos_validos = control.terreno_caminable){
	with control{
		var _islas = [], _cuenta, _lista, _isla, _a, _b, _k, _j, _sa, _sb, _bmod, _pa, _pb
		ds_grid_clear(_etiqueta, -1)
		for(_b = 0; _b < ysize; _b++)
			for(_a = 0; _a < xsize; _a++){
				if _etiqueta[# _a, _b] >= 0 or not _terrenos_validos[terreno[# _a, _b]]
					continue
				_isla = array_length(_islas)
				_cuenta = array_create(ore_max, 0)
				_etiqueta[# _a, _b] = _isla
				_lista = [_a, _b]
				for(_k = 0; _k < array_length(_lista); _k += 2){
					_sa = _lista[_k]
					_sb = _lista[_k + 1]
					if ore[# _sa, _sb] >= 0
						_cuenta[ore[# _sa, _sb]]++
					_bmod = _sb & 1
					for(_j = 0; _j < 6; _j++){
						_pa = _sa + DESFACE_A[_bmod, _j]
						_pb = _sb + DESFACE_B[_bmod, _j]
						if _pa < 0 or _pb < 0 or _pa >= xsize or _pb >= ysize or _etiqueta[# _pa, _pb] >= 0 or not _terrenos_validos[terreno[# _pa, _pb]]
							continue
						_etiqueta[# _pa, _pb] = _isla
						array_push(_lista, _pa, _pb)
					}
				}
				array_push(_islas, _cuenta)
			}
		return _islas
	}
}
