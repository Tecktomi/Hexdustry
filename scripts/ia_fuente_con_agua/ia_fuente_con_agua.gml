function ia_fuente_con_agua(_rss){
	with control{
		if ia_veta_agua[_rss]
			return true
		var len_ia_procesos = array_length(ia_procesos[_rss])
		for(var i = 0; i < len_ia_procesos; i++)
			if ia_fuente_con_agua(ia_procesos[_rss][i][0])
				return true
		return false
	}
}
