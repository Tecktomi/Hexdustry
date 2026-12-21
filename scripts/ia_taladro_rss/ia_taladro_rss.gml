function ia_taladro_rss(a, b, dir){
	with control{
		var _celdas = get_size(a, b, dir, edificio_size[id_taladro]), i, o, _rss = -1
		for(i = 0; i < array_length(_celdas); i += 2){
			if _celdas[i] < 0 or _celdas[i + 1] < 0 or _celdas[i] >= xsize or _celdas[i + 1] >= ysize
				continue
			o = ore[# _celdas[i], _celdas[i + 1]]
			if not in(o, ido_cobre, ido_hierro, ido_carbon)
				continue
			if _rss >= 0 and _rss != ore_recurso[o]
				return -2
			_rss = ore_recurso[o]
		}
		return _rss
	}
}
