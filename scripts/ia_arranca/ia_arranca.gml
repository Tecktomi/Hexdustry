function ia_arranca(_taladro, _producto){
	with control{
		var _res = array_create(0, 0), q = get_size(_taladro[2], _taladro[3], _taladro[1], edificio_size[_taladro[0]] + 2), i = 0, k = 0
		for(i = array_length(q) - 2; i >= 0; i -= 2){
			if q[i] < 0 or q[i + 1] < 0 or q[i] >= xsize or q[i + 1] >= ysize
				continue
			if ore[# q[i], q[i + 1]] >= 0
				k = ore_recurso[ore[# q[i], q[i + 1]]]
			else if terreno_recurso_bool[terreno[# q[i], q[i + 1]]]
				k = terreno_recurso_id[terreno[# q[i], q[i + 1]]]
			else
				continue
			if k != _producto and not array_contains(_res, k)
				array_push(_res, k)
		}
		return _res
	}
}