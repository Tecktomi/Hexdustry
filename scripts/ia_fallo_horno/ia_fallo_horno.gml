function ia_fallo_horno(a, b, _rss){
	with control{
		var len = array_length(ia_fallos_horno)
		var i = 0
		for(i = 0; i < len; i += 3)
			if ia_fallos_horno[i] = _rss and ia_distancia_celdas(a, b, ia_fallos_horno[i + 1], ia_fallos_horno[i + 2]) <= IA_FALLO_HORNO_RADIO
				return true
		return false
	}
}
