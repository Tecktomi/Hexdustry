function ia_medir_acido(_lista){
	with control{
		var i = 0, j = 0, k = 0, v = array_create(0, 0), _tubos = array_create(0, null_edificio), _cola = array_create(0, 0)
		ds_grid_clear(ia_grid_acido, infinity)
		for(i = array_length(_lista) - 1; i >= 0; i--){
			_tubos = _lista[i].flujo.edificios
			for(j = array_length(_tubos) - 1; j >= 0; j--){
				v = get_size(_tubos[j].a, _tubos[j].b, _tubos[j].dir, edificio_size[_tubos[j].index])
				for(k = array_length(v) - 2; k >= 0; k -= 2)
					if ia_grid_acido[# v[k], v[k + 1]] != 0{
						ia_grid_acido[# v[k], v[k + 1]] = 0
						array_push(_cola, v[k], v[k + 1])
					}
			}
		}
		ia_distancia_liquido(ia_grid_acido, _cola)
	}
}
