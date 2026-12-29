function ia_ordenar_vetas(_rss, _cerca, _ventaja){
	with control{
		var _lista = array_create(0, array_create(4, 0)), i = 0, v = array_create(0, 0), d = 0, e = 0, ka = 0, kb = 0
		for(i = array_length(ia_vetas[_rss]) - 1; i >= 0; i--){
			v = ia_vetas[_rss][i]
			#region Valor de extracción del chunk
				ka = floor(v[1] / CHUNK_WIDTH)
				kb = floor(v[2] / CHUNK_HEIGHT)
				e = ia_chunk_extrae[# ka, kb]
				if e = _rss + 1
					e = -ia_puntos_extraccion[# ka, kb] - IA_EXTRACCION_BONO
				else if e > 0
					continue
				else
					e = IA_EXTRAE_VECINO * ia_chunk_vecinos[# ka, kb] - ia_puntos_extraccion[# ka, kb]
			#endregion
			d = is_undefined(_cerca) ? v[0] : max(0, ia_distancia_celdas(min(xsize - 1, v[1] + CHUNK_WIDTH div 2), min(ysize - 1, v[2] + CHUNK_HEIGHT div 2), _cerca[0], _cerca[1]) - IA_VETA_RADIO)
			array_push(_lista, [d + e - _ventaja, v[1], v[2], e])
		}
		array_sort(_lista, ia_comparar)
		return _lista
	}
}