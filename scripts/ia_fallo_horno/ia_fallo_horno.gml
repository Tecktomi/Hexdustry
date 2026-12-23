function ia_fallo_horno(a, b, _rss){
	with control{
		for(var i = 0; i < array_length(ia_fallos_horno); i += 3)
			if ia_fallos_horno[i] = _rss and ia_distancia_celdas(a, b, ia_fallos_horno[i + 1], ia_fallos_horno[i + 2]) <= IA_FALLO_HORNO_RADIO
				return true
		return false
	}
}
