function ia_espacio(_a, _b, _limite, _comp){
	with control{
		var _lista = [_a, _b], _k, _j, _bmod, _pa, _pb
		_comp[# _a, _b] = 2
		for(_k = 0; _k < array_length(_lista) and array_length(_lista) < 2 * _limite; _k += 2){
			_bmod = _lista[_k + 1] & 1
			for(_j = 0; _j < 6; _j++){
				_pa = _lista[_k] + DESFACE_A[_bmod, _j]
				_pb = _lista[_k + 1] + DESFACE_B[_bmod, _j]
				if _pa < 0 or _pb < 0 or _pa >= xsize or _pb >= ysize or _comp[# _pa, _pb] != 0 or not terreno_cinta[terreno[# _pa, _pb]]
					continue
				_comp[# _pa, _pb] = 2
				array_push(_lista, _pa, _pb)
			}
		}
		if array_length(_lista) >= 2 * _limite
			return true
		for(_k = 0; _k < array_length(_lista); _k += 2)
			_comp[# _lista[_k], _lista[_k + 1]] = -1
		return false
	}
}