function ia_fuente_posible(_rss, _agua){
	with control{
		var len = 0, i = 0
		if _rss = idr_explosivo or _rss = idr_compuesto_incendiario or _rss = idr_plastico or (_rss = idr_azufre and ia_hay_deposito)
			return ia_hay_deposito
		if _agua ? ia_veta_agua[_rss] : array_length(ia_vetas[_rss]) > 0
			return true
		len = array_length(ia_procesos[_rss])
		for(i = 0; i < len; i++)
			if ia_fuente_posible(ia_procesos[_rss][i][0], _agua)
				return true
		return false
	}
}
