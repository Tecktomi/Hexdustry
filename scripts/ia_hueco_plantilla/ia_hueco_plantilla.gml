function ia_hueco_plantilla(_lado, _celdas, _huella, _toca, _index){
	with control{
		var v = get_size(_lado[0], _lado[1], 0, 7), _pie = array_create(0, 0), k = 0
		for(k = array_length(v) - 1; k >= 0; k--){
			_pie = get_size(v[k & ~1], v[k | 1], k & 1, edificio_size[_index])
			if not check_tile_usado(_lado[0], _lado[1], _pie) or ia_celdas_comunes(_pie, _huella) or ia_celdas_comunes(_pie, _celdas)
				continue
			if _index = id_silo_de_misiles ? not ia_celdas_comunes(_pie, _toca) : check_tile_usado(_toca[0], _toca[1], get_arround(v[k & ~1], v[k | 1], k & 1, edificio_size[_index]))
				return [k & 1, v[k & ~1], v[k | 1]]
		}
		return undefined
	}
}
