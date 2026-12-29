function indexar_islas(_etiqueta, _terrenos_validos = control.terreno_caminable){
	with control{
		var _islas = array_create(0, array_create(0, 0)), _cuenta = array_create(0, 0), _lista = array_create(0, 0), _isla = 0, a = 0, b = 0, k = 0, j = 0, _sa = 0, _sb = 0, _bmod = 0, _pa = 0, _pb = 0
		ds_grid_clear(_etiqueta, -1)
		for(b = 0; b < ysize; b++)
			for(a = 0; a < xsize; a++){
				if _etiqueta[# a, b] >= 0 or not _terrenos_validos[terreno[# a, b]]
					continue
				_isla = array_length(_islas)
				_cuenta = array_create(ore_max, 0)
				_etiqueta[# a, b] = _isla
				_lista = [a, b]
				for(k = 0; k < array_length(_lista); k += 2){
					_sa = _lista[k]
					_sb = _lista[k + 1]
					if ore[# _sa, _sb] >= 0
						_cuenta[ore[# _sa, _sb]]++
					_bmod = _sb & 1
					for(j = 0; j < 6; j++){
						_pa = _sa + DESFACE_A[_bmod, j]
						_pb = _sb + DESFACE_B[_bmod, j]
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
