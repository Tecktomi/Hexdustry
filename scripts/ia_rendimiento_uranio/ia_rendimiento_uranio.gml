function ia_rendimiento_uranio(a, b, dir){
	with control{
		var v = get_size(a, b, dir, edificio_size[id_taladro_de_explosion] + 2), i = 0, _uranio = 0, _otros = 0
		for(i = array_length(v) - 2; i >= 0; i -= 2){
			if v[i] < 0 or v[i + 1] < 0 or v[i] >= xsize or v[i + 1] >= ysize
				continue
			if ore[# v[i], v[i + 1]] = ido_uranio
				_uranio++
			else if ore[# v[i], v[i + 1]] >= 0 or terreno_recurso_bool[terreno[# v[i], v[i + 1]]]
				_otros++
		}
		return _uranio < IA_URANIO_CELDAS ? 0 : min(_uranio, IA_URANIO_RENDIMIENTO * _uranio / (_uranio + _otros))
	}
}
